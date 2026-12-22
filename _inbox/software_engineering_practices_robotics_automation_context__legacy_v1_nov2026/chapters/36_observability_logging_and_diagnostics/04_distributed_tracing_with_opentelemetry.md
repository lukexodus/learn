## Distributed Tracing with OpenTelemetry


### Purpose and Scope

A robot is a distributed system even when it is one machine. Camera drivers, perception, planners, controllers, motor drivers, fleet services, and cloud APIs run as separate processes, often on separate hosts, and exchange asynchronous messages. When a pick takes 400 ms longer than expected, metrics show that something is slow and logs show what each component said. Neither shows **which hop in which causal chain** consumed the time.

**Distributed tracing** records the causal path of a unit of work (a sensor frame, a command, a mission task) as a tree of timed operations called **spans** that share a **trace ID**. **OpenTelemetry (OTel)** is a vendor-neutral, open-source observability framework. It defines the data model, APIs, SDKs, the OTLP wire protocol, context propagation, and the Collector for generating and shipping traces, metrics, and logs.

This reference covers:

- Trace data model and OTel architecture
- Context propagation across ROS 2 topics, services, actions, MQTT, and HTTP
- Modeling robotic workflows as traces
- Instrumentation in Python (`rclpy`) and C++ (`rclcpp`), including real-time-safe patterns
- Sampling, Collector deployment, backends, and log and metric correlation
- Clock behavior, overhead, testing, security, and troubleshooting

**Key Points**

- A trace is a causal tree of spans. Unlike metrics, it explains *where* time or failure occurred for one specific piece of work.
- ROS 2 messages have no built-in slot for trace context. Propagation must be designed into message schemas or an envelope.
- Pub/sub is asynchronous. Model it with `PRODUCER` and `CONSUMER` spans and use span links for fan-in.
- Sampling is mandatory at robot data rates. Trace per task or per Nth frame, never per message at kHz rates.
- Never instrument a hard real-time thread directly. Record raw timestamps in a lock-free buffer and emit spans from a non-real-time thread.
- Tracing is diagnostic, not a safety mechanism. Protective stops must not depend on trace data.
- API names, defaults, and semantic-convention attribute names evolve between OpenTelemetry releases. Verify against the documentation for the versions you deploy.

### Tracing in the Robotics Observability Landscape

| Signal | Answers | Robotics example |
| --- | --- | --- |
| Metrics | How much, how often, trending which way? | p99 control-loop duration across the fleet |
| Logs | What happened at this instant? | "Lidar timeout on /scan" |
| Traces | Where did time or failure occur along one causal path? | Frame 8812 spent 32 ms in inference, then waited 5 ms before planning |
| Raw telemetry (bags) | What was the full sensor and actuator state? | MCAP recording of joint states and point clouds |

A typical diagnostic flow is: a metric alert fires, then a trace exemplar or search shows the slow path, then the trace's `trace_id` finds the matching logs, and finally a bag recording gives the raw data for that time window.

**Robotics-specific tracing challenges**

- **Asynchronous pub/sub**: There is no request/response pair to wrap in one call stack. Causality must be carried inside messages.
- **High rates**: A 30 Hz camera or 1 kHz control loop makes per-message spans infeasible without sampling.
- **Multiple languages and hosts**: Python and C++ nodes, microcontrollers, and cloud services must join one trace.
- **Intermittent connectivity**: Robots lose links, so span export must buffer and tolerate outages.
- **Resource limits**: Edge CPUs, memory, and bandwidth are constrained.
- **Time**: Cross-host ordering depends on clock synchronization.
- **Long-running work**: A mission can last minutes or hours, but spans are exported only when they end.

### Core Concepts

#### Trace and Span Data Model

| Field | Meaning |
| --- | --- |
| `trace_id` | 128-bit identifier (32 hex characters) shared by every span in the trace |
| `span_id` | 64-bit identifier (16 hex characters) unique within the trace |
| `parent_span_id` | The span that caused this one. Empty for the root span |
| Name | Low-cardinality operation name, such as `plan_path` |
| Kind | `INTERNAL`, `SERVER`, `CLIENT`, `PRODUCER`, or `CONSUMER` |
| Start and end time | Wall-clock timestamps in nanoseconds |
| Attributes | Key-value metadata describing this operation |
| Events | Timestamped annotations within a span, such as `obstacle_detected` |
| Links | References to spans in the same or other traces (fan-in, batching, retries) |
| Status | `Unset`, `Ok`, or `Error` with an optional description |
| Trace state | Vendor-specific key-values carried with the context (W3C `tracestate`) |
| Resource | Attributes describing the producing entity (service, host, robot) |
| Instrumentation scope | Name and version of the library or module that created the span |

#### Span Kinds in a Robotics Context

| Kind | Use | Robotics examples |
| --- | --- | --- |
| `INTERNAL` | In-process work | Inference, costmap update, trajectory smoothing |
| `SERVER` | Handling a synchronous inbound request | ROS 2 service server, REST handler, action server goal handler |
| `CLIENT` | Making a synchronous outbound request | ROS 2 service client call, HTTP or gRPC call to a cloud planner |
| `PRODUCER` | Publishing a message or scheduling async work | Publishing a frame, sending an MQTT command |
| `CONSUMER` | Processing a received asynchronous message | Subscriber callback processing a detection message |

#### Status

Set `Error` when the operation failed. Leave `Unset` on success. `Ok` is reserved for cases where the application explicitly confirms success and wants that to override other interpretations. Use `span.record_exception(exc)` to attach exception details as a span event.

#### Resource

A **resource** identifies who produced the telemetry. Typical attributes: `service.name`, `service.version`, `service.instance.id`, `host.name`, plus project-defined attributes such as `robot.id` and `robot.fleet`. The resource is set once at SDK initialization and attached to every span, so keep it free of per-request data.

#### Context and Baggage

- **Context** is the in-process carrier of the current span (and other values). In Python it is based on `contextvars`. In C++ it is a runtime context stack.
- **Propagation** serializes the span context into a message and restores it on the receiver.
- **Baggage** is a set of key-value pairs propagated alongside trace context across process boundaries (for example, `mission.id`). Baggage is **not** automatically copied onto spans. A span processor must do that. Never propagate baggage to untrusted third parties, because it travels in the clear in headers or message fields.

### OpenTelemetry Architecture

#### Components

- **API**: Interfaces used by instrumented code (`Tracer`, `Span`, `Context`, propagators). Libraries depend only on the API, and without an SDK it is a no-op.
- **SDK**: The implementation. It contains the `TracerProvider`, `Sampler`, `SpanProcessor` (`Simple` or `Batch`), `SpanExporter`, `IdGenerator`, and `Resource`.
- **OTLP**: The OpenTelemetry Protocol, carried over gRPC (default port 4317) or HTTP/protobuf (default port 4318).
- **Collector**: A standalone binary with pluggable **receivers**, **processors**, **exporters**, **connectors**, and **extensions**. It decouples applications from backends.
- **Backend**: Storage and query for traces (Jaeger, Grafana Tempo, Zipkin, or commercial products).

#### Collector Deployment Patterns

| Pattern | Description | Robotics fit |
| --- | --- | --- |
| Direct export | SDK exports straight to a remote endpoint | Simplest. No disk buffering, so spans are lost during long outages |
| Agent (edge collector) | A Collector on each robot receives from local nodes and forwards | Recommended. Local batching, retry, persistent queue, resource tagging |
| Gateway | Central Collector tier that aggregates many agents | Tail sampling, redaction, routing, fan-out to backends |
| Agent plus gateway | Both tiers | Typical for fleets |

```mermaid
flowchart LR
    subgraph Robot["Robot (edge compute)"]
        A["ROS 2 nodes (Python and C++)<br/>OTel API and SDK"] -->|"OTLP gRPC :4317 (loopback)"| B["Edge Collector<br/>memory_limiter, resource, batch<br/>persistent sending queue"]
    end
    subgraph Site["Site or cloud gateway"]
        C["Gateway Collector<br/>load balancing, tail_sampling, redaction"]
        D["spanmetrics connector"]
    end
    B -->|"OTLP with mTLS, compressed"| C
    C --> E["Trace backend: Tempo or Jaeger"]
    C --> D
    D --> F["Prometheus-compatible metrics store"]
    E --> G["Grafana: trace view, TraceQL, log correlation"]
    F --> G
```

### Context Propagation

#### W3C Trace Context

The default OTel propagator uses the W3C `traceparent` format:



```
traceparent: 00-4bf92f3577b34da6a3ce929d0e0e4736-00f067aa0ba902b7-01
             │  │                                │                │
             │  trace-id (32 hex)                parent span-id   flags (bit 0 = sampled)
             version
```

The value is always 55 characters. An optional `tracestate` header carries vendor key-values (up to 32 list members). Receivers that continue a trace create their span as a child of `parent-id`, and the sampled flag tells downstream services whether to record.

#### Propagating Through ROS 2

ROS 2 message types do not include a trace context field, and DDS has no standard header for it. Options:

| Approach | Description | Trade-offs |
| --- | --- | --- |
| Typed trace fields in messages | Add a `TraceContext` sub-message (`traceparent`, `tracestate`) to messages that participate in traced flows | Explicit, language-neutral, about 55 bytes extra per message. Requires schema changes |
| Generic envelope message | Wrap payloads in a message with header, trace context, and serialized bytes | Works for any payload, but loses typed topics and introspection tools |
| Service and action fields | Add trace fields to request and goal definitions | Natural fit for request/response patterns |
| Correlation by attribute | Do not propagate. Record `frame.stamp` or `sequence` as attributes in each node and join in the backend | No schema change, but the backend does not assemble a single trace automatically, and the join is fragile |

Existing community integrations for OTel and ROS 2 may exist. Evaluate their maintenance status and message-schema assumptions before adopting any [Unverified].

**Reusable message definitions**



```
# robot_msgs/msg/TraceContext.msg
string traceparent
string tracestate
```



```
# robot_msgs/msg/Detections.msg
std_msgs/Header header
robot_msgs/TraceContext trace
robot_msgs/Detection[] detections
```



```
# robot_msgs/msg/TracedFrame.msg
std_msgs/Header header
sensor_msgs/Image image
robot_msgs/TraceContext trace
```

#### Propagation Sequence

```mermaid
sequenceDiagram
    participant Cam as camera_driver
    participant Per as perception
    participant Plan as planner
    participant Col as Edge Collector
    Cam->>Cam: start PRODUCER span, new trace, sampling decision made
    Cam->>Per: TracedFrame (traceparent field populated)
    Per->>Per: extract context, start CONSUMER span as child
    Per->>Plan: Detections (traceparent points to perception publish span)
    Plan->>Plan: extract context, start CONSUMER span as child
    Cam-->>Col: export spans (OTLP, async batch)
    Per-->>Col: export spans (OTLP, async batch)
    Plan-->>Col: export spans (OTLP, async batch)
    Note over Col: Spans from separate processes are joined by trace_id in the backend
```

#### Parent-Child vs Links

- Use **parent-child** when one consumer span is caused by exactly one producer span (single message in, single result out).
- Use **span links** when a span is caused by several upstream contexts (sensor fusion consuming lidar and camera frames) or when work is batched. Links keep the tree valid while preserving causality.
- For **retries and re-plans**, start a new span or trace and link back to the original rather than extending one span for minutes.

#### Other Transports

Any carrier that can hold string key-values works. Commonly used carriers:

| Transport | Carrier |
| --- | --- |
| HTTP and REST | Request headers |
| gRPC | Metadata |
| MQTT 5 | User properties |
| Kafka, AMQP | Message headers |
| MQTT 3.1.1, raw sockets | Payload envelope field |

**Example: MQTT 5 fleet command with trace context (Python, paho-mqtt)**

```python
from opentelemetry import trace
from opentelemetry.context import Context
from opentelemetry.propagate import extract, inject
from opentelemetry.trace import SpanKind
from paho.mqtt.packettypes import PacketTypes
from paho.mqtt.properties import Properties

tracer = trace.get_tracer("fleet.dispatcher")

def send_command(client, robot_id: str, payload: bytes) -> None:
    topic = f"fleet/{robot_id}/cmd"
    with tracer.start_as_current_span(
        "fleet/cmd publish", kind=SpanKind.PRODUCER,
        attributes={"messaging.system": "mqtt", "messaging.destination.name": "fleet/+/cmd"},
    ):
        carrier: dict[str, str] = {}
        inject(carrier)
        props = Properties(PacketTypes.PUBLISH)
        props.UserProperty = list(carrier.items())
        client.publish(topic, payload, qos=1, properties=props)

def on_message(client, userdata, message) -> None:
    carrier = dict(getattr(message.properties, "UserProperty", []) or [])
    ctx = extract(carrier, context=Context())
    with tracer.start_as_current_span("fleet/cmd process", context=ctx, kind=SpanKind.CONSUMER):
        handle_command(message.payload)
```

This lets a cloud-issued command and the robot's execution appear in one trace. The wildcard in the destination name keeps the attribute low-cardinality.

### Modeling Robotic Workflows as Traces

#### Sensor-to-Actuation Pipeline

The most valuable first trace is the reactive loop: capture a frame, perceive, plan, command, actuate. The waterfall below shows one sampled trace with illustrative timings.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" role="img" aria-labelledby="wf-title">
<title id="wf-title">Sensor-to-Actuation Trace Waterfall (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Sensor-to-Actuation Trace Waterfall (svg_diagram)</text>
<text x="450" y="42" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Illustrative timings for one sampled trace. Gaps between services are transport, queueing, and scheduling latency.</text>
<line x1="250" y1="68" x2="250" y2="372" stroke="#cfd8dc" stroke-width="1" />
<line x1="362" y1="68" x2="362" y2="372" stroke="#cfd8dc" stroke-width="1" />
<line x1="474" y1="68" x2="474" y2="372" stroke="#cfd8dc" stroke-width="1" />
<line x1="586" y1="68" x2="586" y2="372" stroke="#cfd8dc" stroke-width="1" />
<line x1="698" y1="68" x2="698" y2="372" stroke="#cfd8dc" stroke-width="1" />
<line x1="810" y1="68" x2="810" y2="372" stroke="#cfd8dc" stroke-width="1" />
<text x="250" y="62" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">0 ms</text>
<text x="362" y="62" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">20 ms</text>
<text x="474" y="62" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">40 ms</text>
<text x="586" y="62" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">60 ms</text>
<text x="698" y="62" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">80 ms</text>
<text x="810" y="62" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">100 ms</text>

<text x="16" y="89" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">camera_driver: publish frame</text>

<text x="16" y="119" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">perception: process frame</text>

<text x="32" y="149" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">preprocess</text>

<text x="32" y="179" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">inference</text>

<text x="32" y="209" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">postprocess</text>

<text x="16" y="239" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">planner: process detections</text>

<text x="32" y="269" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">update_costmap</text>

<text x="32" y="299" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">plan_path</text>

<text x="16" y="329" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">controller: process plan</text>

<text x="16" y="359" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="`#111111`">motor_driver: apply command</text>

<rect x="250" y="76" width="33.6" height="18" fill="#bbdefb" stroke="#1565c0" />
<rect x="294.8" y="106" width="252" height="18" fill="#ffe0b2" stroke="#e65100" />
<rect x="294.8" y="136" width="33.6" height="18" fill="#ffe0b2" stroke="#e65100" />
<rect x="328.4" y="166" width="179.2" height="18" fill="#ffe0b2" stroke="#e65100" />
<rect x="507.6" y="196" width="33.6" height="18" fill="#ffe0b2" stroke="#e65100" />
<rect x="563.6" y="226" width="168" height="18" fill="#c8e6c9" stroke="#2e7d32" />
<rect x="563.6" y="256" width="56" height="18" fill="#c8e6c9" stroke="#2e7d32" />
<rect x="619.6" y="286" width="100.8" height="18" fill="#c8e6c9" stroke="#2e7d32" />
<rect x="748.4" y="316" width="39.2" height="18" fill="#e1bee7" stroke="#6a1b9a" />
<rect x="798.8" y="346" width="28" height="18" fill="#ffcdd2" stroke="#c62828" />

<text x="290" y="89" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">6 ms</text>

<text x="553" y="119" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">45 ms</text>

<text x="335" y="149" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">6 ms</text>

<text x="514" y="179" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">32 ms</text>

<text x="547" y="209" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">6 ms</text>

<text x="738" y="239" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">30 ms</text>

<text x="626" y="269" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">10 ms</text>

<text x="727" y="299" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">18 ms</text>

<text x="794" y="329" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">7 ms</text>

<text x="833" y="359" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="`#111111`">5 ms</text>

<line x1="250" y1="382" x2="826.8" y2="382" stroke="#37474f" stroke-width="2" />
<line x1="250" y1="376" x2="250" y2="388" stroke="#37474f" stroke-width="2" />
<line x1="826.8" y1="376" x2="826.8" y2="388" stroke="#37474f" stroke-width="2" />
<text x="538" y="404" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">End-to-end latency: 103 ms (capture start to motor command applied)</text>
<rect x="40" y="422" width="12" height="12" fill="#bbdefb" stroke="#1565c0" />
<text x="58" y="432" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">camera_driver</text>
<rect x="190" y="422" width="12" height="12" fill="#ffe0b2" stroke="#e65100" />
<text x="208" y="432" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">perception</text>
<rect x="330" y="422" width="12" height="12" fill="#c8e6c9" stroke="#2e7d32" />
<text x="348" y="432" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">planner</text>
<rect x="460" y="422" width="12" height="12" fill="#e1bee7" stroke="#6a1b9a" />
<text x="478" y="432" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">controller</text>
<rect x="600" y="422" width="12" height="12" fill="#ffcdd2" stroke="#c62828" />
<text x="618" y="432" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">motor_driver</text>
</svg>

**Output** (the same trace as a text listing from a backend or a debug exporter)



```
Trace 4bf92f3577b34da6a3ce929d0e0e4736   total 103 ms
camera_driver  camera/frame publish        PRODUCER   0.0 -   6.0 ms
perception     camera/frame process        CONSUMER   8.0 -  53.0 ms
  perception   preprocess                  INTERNAL   8.0 -  14.0 ms
  perception   inference                   INTERNAL  14.0 -  46.0 ms   perception.detections.count=7
  perception   postprocess                 INTERNAL  46.0 -  52.0 ms
planner        perception/detections proc  CONSUMER  56.0 -  86.0 ms
  planner      update_costmap              INTERNAL  56.0 -  66.0 ms
  planner      plan_path                   INTERNAL  66.0 -  84.0 ms
controller     planner/path process        CONSUMER  89.0 -  96.0 ms
motor_driver   motor/command apply         CONSUMER  98.0 - 103.0 ms
```

#### Workflow Patterns

| Workflow | Trace modeling |
| --- | --- |
| Reactive pipeline (sensor to actuator) | One trace per sampled frame. Each node contributes a `CONSUMER` span, internal child spans, and a `PRODUCER` span |
| Mission or task | One **trace per task**, tied to the mission by a `mission.id` attribute and span links. Avoid one trace spanning hours |
| ROS 2 service call | `CLIENT` span in the caller, `SERVER` span in the callee, context carried in the request |
| ROS 2 action | A span for the goal's lifetime in the server, span events for feedback messages, final status set from the result code |
| Sensor fusion | A span with **links** to each contributing input's context |
| Fleet command (cloud to robot) | Propagate through the transport (HTTP headers or MQTT user properties) so cloud and robot spans share a trace |
| Behavior tree execution | Spans for sampled ticks or for node status transitions, not for every tick of every node |
| Fault investigation | Triggered or burst sampling around faults (see the sampling section) |

**Long-running spans**: Spans are exported only when they end. A span open for an hour is invisible until completion and is lost if the process crashes. Prefer short task-level traces with links, and use span events or metrics for long-running progress.

#### Instrumentation Placement Guidelines

- Create spans at **boundaries**: message in, message out, service call, external I/O.
- Create spans for **significant stages** (inference, planning, calibration). Skip spans for functions that take under about a millisecond unless the stage is the investigation target.
- Never create a span per iteration of a tight loop. Use a span event or a metric.
- Keep span names **low-cardinality** (`plan_path`, not `plan_path_goal_17`). Put identifiers in attributes.
- Strip dynamic ROS namespaces from span names. Use `robot.id` as a resource or attribute.
- Guard expensive attribute computation with `span.is_recording()`.

### Instrumenting Python ROS 2 Nodes

#### SDK Initialization

This initializer is driven by standard environment variables, so sampler ratio, endpoint, and extra resource attributes can change per deployment without code changes.

```python
# robot_telemetry/tracing.py
import os
import socket

from opentelemetry import trace
from opentelemetry.context import Context
from opentelemetry.exporter.otlp.proto.grpc.trace_exporter import OTLPSpanExporter
from opentelemetry.propagate import extract, inject
from opentelemetry.sdk.resources import Resource
from opentelemetry.sdk.trace import TracerProvider
from opentelemetry.sdk.trace.export import BatchSpanProcessor
from opentelemetry.trace import Link


def init_tracing(service_name: str, service_version: str = "0.0.0") -> TracerProvider:
    """Configure the global TracerProvider.

    Endpoint, sampler, and batch settings are read from OTEL_* environment
    variables when not set explicitly (for example OTEL_EXPORTER_OTLP_ENDPOINT,
    OTEL_TRACES_SAMPLER, OTEL_TRACES_SAMPLER_ARG).
    """
    resource = Resource.create({
        "service.name": service_name,
        "service.version": service_version,
        "host.name": socket.gethostname(),
        "robot.id": os.environ.get("ROBOT_ID", "unknown"),
    })
    provider = TracerProvider(resource=resource)
    provider.add_span_processor(BatchSpanProcessor(OTLPSpanExporter()))
    trace.set_tracer_provider(provider)
    return provider


def inject_trace(ctx_msg) -> None:
    """Write the current span context into a robot_msgs/TraceContext message."""
    carrier: dict[str, str] = {}
    inject(carrier)
    ctx_msg.traceparent = carrier.get("traceparent", "")
    ctx_msg.tracestate = carrier.get("tracestate", "")


def extract_trace(ctx_msg) -> Context:
    """Rebuild a Context from a TraceContext message (empty message gives a fresh root)."""
    carrier: dict[str, str] = {}
    if ctx_msg.traceparent:
        carrier["traceparent"] = ctx_msg.traceparent
    if ctx_msg.tracestate:
        carrier["tracestate"] = ctx_msg.tracestate
    return extract(carrier, context=Context())


def span_context_of(ctx_msg):
    """SpanContext for use in span links."""
    return trace.get_current_span(extract_trace(ctx_msg)).get_span_context()
```

#### Producer Node (Root Span)

The node that originates the work makes the sampling decision. Downstream nodes follow it through the sampled flag.

```python
# camera_driver.py
import rclpy
from opentelemetry import trace
from opentelemetry.trace import SpanKind
from rclpy.node import Node
from robot_msgs.msg import TracedFrame

from robot_telemetry.tracing import init_tracing, inject_trace


class CameraDriver(Node):
    def __init__(self):
        super().__init__("camera_driver")
        self.tracer = trace.get_tracer("robot.camera", "1.0.0")
        self.pub = self.create_publisher(TracedFrame, "camera/frame", 5)
        self.create_timer(1 / 30, self.tick)
        self.seq = 0

    def tick(self):
        msg = TracedFrame()
        msg.image = self.capture()
        self.seq += 1
        with self.tracer.start_as_current_span(
            "camera/frame publish",
            kind=SpanKind.PRODUCER,
            attributes={
                "messaging.system": "ros2",  # custom value, no registered ROS 2 value
                "messaging.destination.name": "camera/frame",
            },
        ) as span:
            if span.is_recording():
                span.set_attribute("camera.frame_seq", self.seq)
            inject_trace(msg.trace)      # writes the sampled flag too, so unsampled traces stay unsampled
            self.pub.publish(msg)

    def capture(self):
        ...  # driver-specific


def main():
    rclpy.init()
    provider = init_tracing("camera_driver")
    node = CameraDriver()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        provider.shutdown()             # flush queued spans before exit
        if rclpy.ok():
            rclpy.shutdown()
```

#### Consumer and Re-publisher Node

```python
# perception_node.py
from opentelemetry import trace
from opentelemetry.trace import SpanKind, Status, StatusCode
from rclpy.node import Node
from robot_msgs.msg import Detections, TracedFrame

from robot_telemetry.tracing import extract_trace, inject_trace


class Perception(Node):
    def __init__(self):
        super().__init__("perception")
        self.tracer = trace.get_tracer("robot.perception", "1.0.0")
        self.pub = self.create_publisher(Detections, "perception/detections", 5)
        self.create_subscription(TracedFrame, "camera/frame", self.on_frame, 5)

    def on_frame(self, msg: TracedFrame):
        parent = extract_trace(msg.trace)
        with self.tracer.start_as_current_span(
            "camera/frame process", context=parent, kind=SpanKind.CONSUMER,
            attributes={"messaging.system": "ros2", "messaging.destination.name": "camera/frame"},
        ) as span:
            try:
                with self.tracer.start_as_current_span("preprocess"):
                    tensor = self.preprocess(msg.image)
                with self.tracer.start_as_current_span("inference") as inf:
                    dets = self.model(tensor)
                    if inf.is_recording():
                        inf.set_attribute("perception.detections.count", len(dets))
                with self.tracer.start_as_current_span("postprocess"):
                    out = self.to_msg(dets)

                with self.tracer.start_as_current_span(
                    "perception/detections publish", kind=SpanKind.PRODUCER,
                    attributes={"messaging.system": "ros2",
                                "messaging.destination.name": "perception/detections"},
                ):
                    inject_trace(out.trace)
                    self.pub.publish(out)
            except Exception as exc:
                span.record_exception(exc)
                span.set_status(Status(StatusCode.ERROR, "perception failed"))
                raise
```

`start_as_current_span` already records exceptions and sets error status by default when an exception escapes the `with` block. The explicit handling above shows how to add a descriptive status message.

#### Fan-In With Span Links

```python
from opentelemetry.trace import Link

def fuse(self, lidar_msg, cam_msg):
    links = [
        Link(span_context_of(lidar_msg.trace)),
        Link(span_context_of(cam_msg.trace)),
    ]
    with self.tracer.start_as_current_span("fuse_sensors", links=links, kind=SpanKind.CONSUMER):
        return self.fusion(lidar_msg, cam_msg)
```

#### Threading and Executors

Python context is stored in `contextvars`. With `rclpy`'s `SingleThreadedExecutor`, each callback starts with no active span, which is why extraction from the message is required. When work is handed to a thread pool or another thread, capture the context and re-attach it explicitly:

```python
from opentelemetry import context as otel_context

ctx = otel_context.get_current()

def worker():
    token = otel_context.attach(ctx)
    try:
        with tracer.start_as_current_span("background_step"):
            ...
    finally:
        otel_context.detach(token)
```

### Instrumenting C++ ROS 2 Nodes

#### SDK Initialization (opentelemetry-cpp)

Header paths, factory signatures, and CMake target names differ between opentelemetry-cpp releases. The sketch below shows the standard structure, so verify it against the installed version.

```cpp
#include <chrono>
#include <memory>

#include "opentelemetry/context/propagation/global_propagator.h"
#include "opentelemetry/exporters/otlp/otlp_grpc_exporter_factory.h"
#include "opentelemetry/sdk/resource/resource.h"
#include "opentelemetry/sdk/trace/batch_span_processor_factory.h"
#include "opentelemetry/sdk/trace/batch_span_processor_options.h"
#include "opentelemetry/sdk/trace/tracer_provider_factory.h"
#include "opentelemetry/trace/propagation/http_trace_context.h"
#include "opentelemetry/trace/provider.h"

namespace trace_api = opentelemetry::trace;
namespace trace_sdk = opentelemetry::sdk::trace;
namespace otlp      = opentelemetry::exporter::otlp;
namespace resource  = opentelemetry::sdk::resource;
namespace prop      = opentelemetry::context::propagation;

void InitTracing(const std::string& service, const std::string& robot_id) {
  otlp::OtlpGrpcExporterOptions eopts;
  eopts.endpoint = "127.0.0.1:4317";        // edge collector on loopback
  eopts.use_ssl_credentials = false;
  auto exporter = otlp::OtlpGrpcExporterFactory::Create(eopts);

  trace_sdk::BatchSpanProcessorOptions bopts;
  bopts.max_queue_size = 2048;               // spans are dropped when the queue is full
  bopts.max_export_batch_size = 512;
  bopts.schedule_delay_millis = std::chrono::milliseconds(2000);
  auto processor = trace_sdk::BatchSpanProcessorFactory::Create(std::move(exporter), bopts);

  auto res = resource::Resource::Create({
      {"service.name", service},
      {"robot.id", robot_id},
  });

  std::shared_ptr<trace_api::TracerProvider> provider =
      trace_sdk::TracerProviderFactory::Create(std::move(processor), res);
  trace_api::Provider::SetTracerProvider(provider);

  prop::GlobalTextMapPropagator::SetGlobalPropagator(
      opentelemetry::nostd::shared_ptr<prop::TextMapPropagator>(
          new trace_api::propagation::HttpTraceContext()));
}

void ShutdownTracing() {
  std::shared_ptr<trace_api::TracerProvider> none;
  trace_api::Provider::SetTracerProvider(none);   // lets the SDK flush and tear down
}
```

```cmake
find_package(opentelemetry-cpp CONFIG REQUIRED)
# Imported target names depend on how opentelemetry-cpp was built and installed.
target_link_libraries(perception_cpp PRIVATE
  opentelemetry-cpp::trace
  opentelemetry-cpp::otlp_grpc_exporter)
```

#### Carrier for ROS Messages

```cpp
#include "opentelemetry/context/propagation/text_map_propagator.h"

class TraceContextCarrier : public prop::TextMapCarrier {
 public:
  TraceContextCarrier(std::string& traceparent, std::string& tracestate)
      : traceparent_(traceparent), tracestate_(tracestate) {}

  opentelemetry::nostd::string_view Get(
      opentelemetry::nostd::string_view key) const noexcept override {
    if (key == "traceparent") return traceparent_;
    if (key == "tracestate") return tracestate_;
    return "";
  }
  void Set(opentelemetry::nostd::string_view key,
           opentelemetry::nostd::string_view value) noexcept override {
    if (key == "traceparent") traceparent_ = std::string(value);
    else if (key == "tracestate") tracestate_ = std::string(value);
  }

 private:
  std::string& traceparent_;
  std::string& tracestate_;
};
```

#### Subscriber Callback

```cpp
void on_detections(const robot_msgs::msg::Detections::SharedPtr msg) {
  std::string tp = msg->trace.traceparent;
  std::string ts = msg->trace.tracestate;
  TraceContextCarrier carrier(tp, ts);

  auto propagator = prop::GlobalTextMapPropagator::GetGlobalPropagator();
  auto parent_ctx = propagator->Extract(
      carrier, opentelemetry::context::Context{});          // fresh context as the base

  trace_api::StartSpanOptions opts;
  opts.kind = trace_api::SpanKind::kConsumer;
  opts.parent = trace_api::GetSpan(parent_ctx)->GetContext();

  auto span = tracer_->StartSpan(
      "perception/detections process",
      {{"messaging.system", "ros2"},
       {"messaging.destination.name", "perception/detections"}},
      opts);
  auto scope = tracer_->WithActiveSpan(span);

  plan(*msg);                                               // child spans use the active span

  span->End();
}
```

#### Real-Time-Safe Instrumentation of Control Loops

A real-time control thread must not allocate, lock, or perform I/O, and span creation and export do all three, depending on the SDK implementation. The safe pattern is to **record raw timestamps only** in the real-time thread and **create backdated spans** on a normal-priority thread.

```cpp
#include <boost/lockfree/spsc_queue.hpp>
#include <chrono>
#include <cstdint>

using namespace std::chrono;

struct CycleRecord {
  std::uint64_t id;
  system_clock::time_point start_wall;
  steady_clock::time_point start_steady;
  steady_clock::time_point end_steady;
};

boost::lockfree::spsc_queue<CycleRecord, boost::lockfree::capacity<1024>> g_cycles;

// Real-time thread: fixed-size record, lock-free push, drop if full.
void control_loop(std::atomic<bool>& running) {
  std::uint64_t id = 0;
  while (running.load(std::memory_order_relaxed)) {
    CycleRecord r{++id, system_clock::now(), steady_clock::now(), {}};
    control_step();
    r.end_steady = steady_clock::now();
    g_cycles.push(r);                 // returns false when full: the record is dropped
    wait_for_next_period();
  }
}

// Non-real-time thread: decide what is worth a span, then emit it with original timestamps.
void emit_cycle_span(const CycleRecord& r, bool overrun) {
  trace_api::StartSpanOptions so;
  so.start_system_time = opentelemetry::common::SystemTimestamp(r.start_wall);
  so.start_steady_time = opentelemetry::common::SteadyTimestamp(r.start_steady);

  auto span = tracer_->StartSpan(
      "control_cycle",
      {{"control.cycle_id", static_cast<std::int64_t>(r.id)},
       {"control.overrun", overrun}},
      so);
  if (overrun) span->SetStatus(trace_api::StatusCode::kError, "deadline overrun");

  trace_api::EndSpanOptions eo;
  eo.end_steady_time = opentelemetry::common::SteadyTimestamp(r.end_steady);
  span->End(eo);
}

void emit_loop(std::atomic<bool>& running) {
  CycleRecord r;
  while (running.load()) {
    while (g_cycles.pop(r)) {
      const bool overrun = (r.end_steady - r.start_steady) > milliseconds(10);
      if (overrun || r.id % 1000 == 0) emit_cycle_span(r, overrun);   // all overruns, 1 in 1000 otherwise
    }
    std::this_thread::sleep_for(milliseconds(20));
  }
}
```

This is **application-level sampling**: every deadline overrun becomes a span, while routine cycles are sampled sparsely. To tie a control cycle to the command that triggered it, copy the 16-byte trace ID and 8-byte span ID of the most recent command into the record and attach them as a span link when emitting.

#### Relationship to ros2_tracing and LTTng

ROS 2 ships `ros2_tracing` (the `tracetools` package and the `ros2 trace` CLI), which records low-level ROS 2 events (publish, take, callback start and end, executor activity) through LTTng with very low overhead. It is complementary to OpenTelemetry:

| Aspect | `ros2_tracing` (LTTng) | OpenTelemetry |
| --- | --- | --- |
| Scope | Inside one machine, down to rcl and executor internals | Across processes, hosts, and cloud |
| Overhead | Very low, designed for always-on kernel and userspace tracing | Higher, so sampling is needed |
| Output | Binary traces analyzed offline (for example, Trace Compass and `tracetools_analysis`) | Live export to backends |
| Best for | Executor latency, callback scheduling, jitter analysis | End-to-end flows, fleet-wide analysis, cloud integration |

Use LTTng to explain why a callback ran late inside a process, and OTel to show which hop in a distributed flow was slow.

### Sampling

Tracing every operation is neither affordable nor useful at robot data rates. Sampling decides which traces are recorded.

#### Strategies

| Strategy | Where decided | Basis | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| `AlwaysOn` | SDK (head) | None | Complete data | Unsustainable at scale |
| `TraceIdRatioBased` | SDK (head) | Trace ID threshold | Cheap, consistent across services | Misses rare failures |
| `ParentBased` | SDK (head) | Parent's sampled flag | Whole trace is kept or dropped together | Root decision is final |
| Application-triggered | SDK or app code | Fault, overrun, mission phase | Captures what matters | Needs custom logic |
| Tail sampling | Collector gateway | Complete trace (errors, latency) | Keeps slow and failed traces | Memory cost, all spans of a trace must reach one instance |

`ParentBased(TraceIdRatioBased(p))` is the usual starting point. Because the ratio sampler derives its decision from the trace ID, any service that sees the same trace ID reaches the same decision. The exact bit extraction is SDK-dependent.

#### Rate Budgeting

$$R_{spans} = f_{trace} \cdot n_{spans} \cdot p$$

where $f_{trace}$ is the rate of trace roots (for example, camera frames per second), $n_{spans}$ is the average spans per trace, and $p$ is the head-sampling probability.

**Example**: A 30 Hz camera pipeline with 8 spans per trace sampled at $p = 1/30$:

$$R_{spans} = 30 \cdot 8 \cdot \tfrac{1}{30} = 8\ \text{spans/s per robot}$$

At a rough 400 bytes per span before compression [Inference], that is about 3.2 kB/s per robot, or about 320 kB/s for 100 robots. Measure real span sizes in your environment.

#### Robotics Sampling Patterns

- **Per-task sampling**: Trace every mission task (low rate), but sample frame-level traces sparsely.
- **Every Nth frame**: Start a root trace on a fixed stride so traces are evenly distributed in time.
- **Overrun-triggered**: Always create spans for deadline overruns and faults (see the C++ control-loop example).
- **Burst mode after a fault**: Temporarily raise sampling to 100 percent for a window after a fault, or on operator request, then return to baseline.
- **Remote control**: Collector configuration can be managed fleet-wide through OpAMP (Open Agent Management Protocol), where supported by your Collector distribution and management server.

**Example: sampler that follows a debug flag at the root only**

```python
import threading

from opentelemetry.sdk.trace.sampling import (
    Decision, ParentBased, Sampler, SamplingResult, TraceIdRatioBased,
)

class FlagSampler(Sampler):
    """Sample everything while the flag is set, otherwise defer to a base sampler."""

    def __init__(self, base: Sampler, flag: threading.Event):
        self._base, self._flag = base, flag

    def should_sample(self, parent_context, trace_id, name, kind=None,
                      attributes=None, links=None, trace_state=None):
        if self._flag.is_set():
            return SamplingResult(Decision.RECORD_AND_SAMPLE, attributes)
        return self._base.should_sample(
            parent_context, trace_id, name, kind, attributes, links, trace_state)

    def get_description(self) -> str:
        return "FlagSampler"

debug_flag = threading.Event()
sampler = ParentBased(root=FlagSampler(TraceIdRatioBased(0.02), debug_flag))
# provider = TracerProvider(resource=resource, sampler=sampler)
```

Wrapping the custom sampler as the `root` of `ParentBased` ensures the flag only affects where traces begin. Downstream spans still follow the parent's decision, so traces are never partially recorded.

#### Tail Sampling Memory

A tail-sampling Collector buffers spans until the decision window ends:

$$N_{buffered} = \lambda_{traces} \cdot t_{wait}$$

**Example**: 100 robots each producing 1 sampled trace per second gives $\lambda_{traces} = 100$ traces/s. With $t_{wait} = 30$ s, $N_{buffered} = 3000$ traces. At 8 spans per trace and about 500 bytes per span [Inference], that is $3000 \cdot 8 \cdot 500 = 12$ MB, before Collector overhead. Set `decision_wait` longer than the longest expected trace duration plus network delay, otherwise late spans are evaluated against an incomplete trace.

### Collector Configuration

#### Edge Collector (Agent on the Robot)

```yaml
# /etc/otelcol/edge.yaml
extensions:
  health_check:
    endpoint: 127.0.0.1:13133
  file_storage/queue:
    directory: /var/lib/otelcol/queue
    timeout: 10s

receivers:
  otlp:
    protocols:
      grpc:
        endpoint: 127.0.0.1:4317     # loopback only
      http:
        endpoint: 127.0.0.1:4318

processors:
  memory_limiter:
    check_interval: 1s
    limit_mib: 200
    spike_limit_mib: 50
  resourcedetection:
    detectors: [env, system]
  resource:
    attributes:
      - key: robot.id
        value: amr-001
        action: upsert
      - key: robot.fleet
        value: warehouse-a
        action: upsert
  batch:
    timeout: 5s
    send_batch_size: 512

exporters:
  otlp/gateway:
    endpoint: gateway.fleet.example.com:4317
    compression: zstd
    tls:
      ca_file: /etc/otelcol/tls/ca.crt
      cert_file: /etc/otelcol/tls/client.crt
      key_file: /etc/otelcol/tls/client.key
    retry_on_failure:
      enabled: true
      initial_interval: 5s
      max_interval: 60s
      max_elapsed_time: 0           # 0 retries indefinitely, bounded by queue size
    sending_queue:
      enabled: true
      queue_size: 5000
      storage: file_storage/queue   # survives collector restarts and long outages

service:
  extensions: [health_check, file_storage/queue]
  pipelines:
    traces:
      receivers: [otlp]
      processors: [memory_limiter, resourcedetection, resource, batch]
      exporters: [otlp/gateway]
```

Exporter queue and batching options have been reorganized in some Collector releases, so check the configuration reference for your version. On resource-limited robots, build a slim Collector containing only the needed components with the OpenTelemetry Collector Builder (`ocb`) instead of using the full contrib distribution.

| Option | Pros | Cons |
| --- | --- | --- |
| SDK exports directly to the gateway | One fewer process | Limited buffering, SDK retries are bounded, no disk persistence |
| Edge Collector | Disk-backed queue, local batching, shared tagging, decoupled from SDK changes | Extra process, memory, and CPU on the robot |

#### Gateway With Tail Sampling and Redaction

```yaml
# /etc/otelcol/gateway.yaml (tier 2: receives full traces for each trace ID)
receivers:
  otlp:
    protocols:
      grpc:
        endpoint: 0.0.0.0:4317

processors:
  memory_limiter:
    check_interval: 1s
    limit_mib: 2000
  attributes/scrub:
    actions:
      - key: operator.badge_id
        action: hash
      - key: user.email
        action: delete
  tail_sampling:
    decision_wait: 30s
    num_traces: 100000
    expected_new_traces_per_sec: 1000
    policies:
      - name: keep-errors
        type: status_code
        status_code: { status_codes: [ERROR] }
      - name: keep-slow
        type: latency
        latency: { threshold_ms: 200 }
      - name: baseline
        type: probabilistic
        probabilistic: { sampling_percentage: 5 }
  batch: {}

connectors:
  spanmetrics:
    histogram:
      explicit:
        buckets: [5ms, 10ms, 25ms, 50ms, 100ms, 250ms, 500ms, 1s]
    dimensions:
      - name: robot.task.type
    metrics_flush_interval: 15s

exporters:
  otlp/tempo:
    endpoint: tempo:4317
    tls:
      insecure: true               # development only
  prometheus:
    endpoint: 0.0.0.0:8889

service:
  pipelines:
    traces:
      receivers: [otlp]
      processors: [memory_limiter, attributes/scrub, tail_sampling, batch]
      exporters: [otlp/tempo]
    traces/metrics:
      receivers: [otlp]
      processors: [memory_limiter, attributes/scrub]   # derive metrics from all spans, before tail sampling
      exporters: [spanmetrics]
    metrics/spanmetrics:
      receivers: [spanmetrics]
      exporters: [prometheus]
```

Deriving metrics from the unsampled stream (the `traces/metrics` pipeline) keeps rate and latency statistics accurate even though stored traces are sampled. Generated metric names depend on the connector version and configuration. Limit the `dimensions` list to low-cardinality attributes, because each distinct combination creates a metric series.

**Multiple gateway instances**: Tail sampling needs every span of a trace on the same instance. Put a first tier of Collectors with the `loadbalancing` exporter in front, routing by trace ID:

```yaml
exporters:
  loadbalancing:
    routing_key: traceID
    protocol:
      otlp:
        tls:
          insecure: true           # development only
    resolver:
      dns:
        hostname: otelcol-sampling.observability.svc.cluster.local
        port: 4317
```

### Backends, Correlation, and Visualization

| Backend | Notes |
| --- | --- |
| Jaeger | Open-source trace storage and UI, OTLP-native in current releases |
| Grafana Tempo | Object-storage-backed trace store with the TraceQL query language, integrates with Grafana |
| Zipkin | Lightweight, long-established, accepts OTLP through a Collector exporter |
| Commercial APM | Typically accept OTLP directly |

**Local development stack** (set image tags to versions you have validated):

```yaml
# docker-compose.yml
services:
  jaeger:
    image: jaegertracing/jaeger:${JAEGER_VERSION}
    ports: ["16686:16686"]          # UI
  otelcol:
    image: otel/opentelemetry-collector-contrib:${OTELCOL_VERSION}
    command: ["--config=/etc/otelcol/dev.yaml"]
    volumes:
      - ./dev.yaml:/etc/otelcol/dev.yaml:ro
    ports: ["4317:4317", "4318:4318"]
    depends_on: [jaeger]
```

```yaml
# dev.yaml
receivers:
  otlp:
    protocols:
      grpc: { endpoint: 0.0.0.0:4317 }
      http: { endpoint: 0.0.0.0:4318 }
processors:
  batch: {}
exporters:
  otlp/jaeger:
    endpoint: jaeger:4317
    tls: { insecure: true }
  debug:
    verbosity: basic
service:
  pipelines:
    traces:
      receivers: [otlp]
      processors: [batch]
      exporters: [otlp/jaeger, debug]
```

#### Correlating Traces With Logs and Metrics

- **Logs**: Put `trace_id` and `span_id` in every log line produced inside a span, then jump from a span to its logs and back in Grafana (trace-to-logs). ROS 2 loggers do not add this automatically, so add it to the message text or a structured log field.

```python
import logging
from opentelemetry import trace

class TraceContextFilter(logging.Filter):
    def filter(self, record: logging.LogRecord) -> bool:
        ctx = trace.get_current_span().get_span_context()
        record.trace_id = format(ctx.trace_id, "032x") if ctx.is_valid else "-"
        record.span_id = format(ctx.span_id, "016x") if ctx.is_valid else "-"
        return True

handler = logging.StreamHandler()
handler.addFilter(TraceContextFilter())
handler.setFormatter(logging.Formatter(
    "%(asctime)s %(levelname)s trace_id=%(trace_id)s span_id=%(span_id)s %(message)s"))
logging.getLogger("robot").addHandler(handler)
```

- **Metrics**: Histograms can carry **exemplars**, which are sample trace IDs attached to buckets, so a latency spike on a dashboard links to a representative trace. Exemplar storage in Prometheus may require enabling a feature flag, depending on version.
- **Span-derived metrics**: The `spanmetrics` connector turns spans into rate, error, and duration metrics for dashboards and alerts.
- **Service graph**: Backends can derive a node graph from `CLIENT`/`SERVER` and `PRODUCER`/`CONSUMER` span pairs, which makes unexpected dependencies visible.

### Configuration Through Environment Variables

The OTel SDKs share a standard set of environment variables, so deployments can tune telemetry without recompiling.

| Variable | Purpose | Typical value or default |
| --- | --- | --- |
| `OTEL_SERVICE_NAME` | Logical service name | `perception` |
| `OTEL_RESOURCE_ATTRIBUTES` | Extra resource attributes | `robot.id=amr-001,service.namespace=robot` |
| `OTEL_EXPORTER_OTLP_ENDPOINT` | Collector endpoint | `http://127.0.0.1:4317` (gRPC), `http://127.0.0.1:4318` (HTTP) |
| `OTEL_EXPORTER_OTLP_PROTOCOL` | Wire protocol | `grpc` or `http/protobuf` |
| `OTEL_TRACES_SAMPLER` | Sampler | `parentbased_always_on` (default), `parentbased_traceidratio`, `traceidratio`, `always_off` |
| `OTEL_TRACES_SAMPLER_ARG` | Sampler argument | `0.05` |
| `OTEL_PROPAGATORS` | Propagators | `tracecontext,baggage` (default) |
| `OTEL_BSP_SCHEDULE_DELAY` | Batch export interval | 5000 ms default |
| `OTEL_BSP_MAX_QUEUE_SIZE` | Span queue capacity | 2048 default |
| `OTEL_BSP_MAX_EXPORT_BATCH_SIZE` | Spans per export | 512 default |
| `OTEL_BSP_EXPORT_TIMEOUT` | Export timeout | 30000 ms default |
| `OTEL_SPAN_ATTRIBUTE_COUNT_LIMIT` | Max attributes per span | 128 default |
| `OTEL_SDK_DISABLED` | Disable the SDK | `true` to turn tracing off |

Settings passed explicitly in code take precedence over environment variables. Support and defaults for individual variables vary by SDK language and version.

**ROS 2 launch integration**

```python
# launch/perception.launch.py
from launch import LaunchDescription
from launch.actions import SetEnvironmentVariable
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        SetEnvironmentVariable("OTEL_EXPORTER_OTLP_ENDPOINT", "http://127.0.0.1:4317"),
        SetEnvironmentVariable("OTEL_EXPORTER_OTLP_PROTOCOL", "grpc"),
        SetEnvironmentVariable("OTEL_TRACES_SAMPLER", "parentbased_traceidratio"),
        SetEnvironmentVariable("OTEL_TRACES_SAMPLER_ARG", "0.03"),
        SetEnvironmentVariable("OTEL_RESOURCE_ATTRIBUTES", "service.namespace=robot"),
        Node(package="robot_camera", executable="camera_driver", name="camera_driver",
             additional_env={"OTEL_SERVICE_NAME": "camera_driver"}),
        Node(package="robot_perception", executable="perception_node", name="perception",
             additional_env={"OTEL_SERVICE_NAME": "perception"}),
    ])
```

### Time and Clocks

OTel timestamps come from the host's wall clock, while durations may be computed from a monotonic clock where the SDK supports it (this varies by language). Across hosts, clock offsets distort the apparent timeline:

$$\Delta t_{apparent} = \Delta t_{true} + (\delta_B - \delta_A)$$

where $\delta_A$ and $\delta_B$ are the clock offsets of the sending and receiving hosts relative to true time. If $\delta_B - \delta_A$ exceeds the true transport latency, the child span appears to start **before** its parent.

- Run NTP or chrony on all hosts. Use PTP (IEEE 1588) when sub-millisecond ordering matters.
- Some trace UIs offer clock-skew adjustment for parent-child pairs. Support and behavior vary by backend, and the adjustment is heuristic [Inference].
- OTel spans use the system clock. When a node runs with ROS simulated time (`use_sim_time`), span timestamps still reflect wall-clock time. If simulation time matters, record it as an attribute, such as `ros.time_ns`.
- Compare durations within a host with high confidence. Treat cross-host gaps as approximate unless clocks are tightly synchronized.

### Overhead and Real-Time Safety

#### Overhead Model

For instrumentation inside a periodic loop with period $T$, $n$ spans per cycle, and per-span cost $c$:

$$\eta = \frac{n \cdot c}{T}$$

**Example**: $n = 3$, $c = 5\ \mu s$, $T = 10$ ms gives $\eta = 0.15\%$. Per-span cost varies widely by language, SDK, attribute count, and sampling state, so benchmark on the target hardware instead of assuming a figure [Inference].

#### Practices

- Keep span creation off hard real-time threads. Use the record-and-emit pattern.
- Rely on `BatchSpanProcessor`. Avoid `SimpleSpanProcessor` outside tests, because it exports synchronously on the calling thread.
- Accept bounded loss: queues are fixed-size, and when full the SDK drops new spans instead of blocking.
- Check `span.is_recording()` before computing expensive attributes.
- Limit attributes (count and value length) and never attach images, point clouds, or large arrays.
- Pin the Collector with cgroup CPU and memory limits and a `memory_limiter` so telemetry cannot starve control processes.
- Measure the effect: compare control-loop jitter (for example with `cyclictest` or a loop-duration histogram) with tracing enabled and disabled (`OTEL_SDK_DISABLED=true`).

### Attribute Design and Semantic Conventions

OpenTelemetry **semantic conventions** standardize attribute names such as `http.request.method`, `rpc.system`, `messaging.system`, `messaging.destination.name`, `error.type`, `host.name`, and `service.name`. Use them wherever they apply so backends and dashboards recognize your data. Some convention groups (messaging in particular) have evolved across releases, so attribute names such as `messaging.operation` and `messaging.operation.type` can differ by version.

No stable robotics-specific semantic convention is known to me [Unverified]. Define a project namespace and document it:

| Attribute | Level | Example |
| --- | --- | --- |
| `robot.id` | Resource | `amr-001` |
| `robot.fleet` | Resource | `warehouse-a` |
| `robot.model` | Resource | `amr-x2` |
| `robot.mission.id` | Span or baggage | `m-20260124-0173` |
| `robot.task.type` | Span | `pick`, `dock`, `navigate` |
| `robot.fault.code` | Span or event | `E_LIDAR_TIMEOUT` |
| `camera.frame_seq` | Span | `88123` |
| `perception.detections.count` | Span | `7` |
| `control.overrun` | Span | `true` |

**Guidelines**

- Unlike metrics, traces tolerate high-cardinality attributes such as `mission.id` or `frame_seq`, but they still cost storage and index space.
- Do not store personal data, credentials, camera imagery, or precise location unless there is a documented need and a retention policy.
- Use span **events** for discrete moments (`obstacle_detected`, `replan_triggered`) instead of zero-length child spans.
- Keep naming consistent between Python and C++ nodes so the same operation looks the same in the backend.

### Testing and Validation

#### Unit Testing Propagation and Span Structure

```python
from opentelemetry.context import Context
from opentelemetry.propagate import extract, inject
from opentelemetry.sdk.trace import TracerProvider
from opentelemetry.sdk.trace.export import SimpleSpanProcessor
from opentelemetry.sdk.trace.export.in_memory_span_exporter import InMemorySpanExporter
from opentelemetry.trace import SpanKind


def test_consumer_span_is_child_of_producer_span():
    exporter = InMemorySpanExporter()
    provider = TracerProvider()
    provider.add_span_processor(SimpleSpanProcessor(exporter))
    tracer = provider.get_tracer("test")

    with tracer.start_as_current_span("publish", kind=SpanKind.PRODUCER):
        carrier: dict[str, str] = {}
        inject(carrier)                      # what a node writes into the message

    ctx = extract(carrier, context=Context())   # what the receiving node does
    with tracer.start_as_current_span("process", context=ctx, kind=SpanKind.CONSUMER):
        pass

    spans = {s.name: s for s in exporter.get_finished_spans()}
    assert spans["process"].context.trace_id == spans["publish"].context.trace_id
    assert spans["process"].parent.span_id == spans["publish"].context.span_id
```

#### Pipeline and Integration Checks

```bash
# Validate Collector configuration
otelcol-contrib validate --config=/etc/otelcol/edge.yaml

# Generate synthetic traces against a running Collector (telemetrygen tool)
telemetrygen traces --otlp-endpoint 127.0.0.1:4317 --otlp-insecure --traces 100
```

- Add the `debug` exporter temporarily to print received spans in the Collector log. It replaces the deprecated `logging` exporter in current releases.
- **Completeness test**: Run a scripted mission in simulation and assert that every expected stage (capture, perception, planning, control) appears in one trace, and that the fraction of orphan spans is near zero.
- **Resilience test**: Stop the gateway for several minutes, confirm the robot's control behavior is unaffected, then restore it and confirm queued spans arrive.
- **Overhead test**: Compare loop-duration histograms with tracing enabled versus disabled at the target sampling rate.
- **Shutdown test**: Send SIGINT to short-lived nodes and verify their final spans were flushed.

### Security and Privacy

- **Transport security**: Use TLS, preferably mutual TLS, between Collectors, and between robots and gateways. Bind receivers on robots to loopback (`127.0.0.1`) unless a specific interface is required.
- **Authentication**: Collector extensions support bearer tokens, basic auth, and OIDC. Give each robot its own credential so one can be revoked.
- **Untrusted inbound context**: When a trace context arrives from outside your trust boundary (public API, third-party partner), consider starting a new trace and linking to the inbound context instead of adopting it as the parent. This prevents outsiders from forcing sampling decisions or injecting arbitrary IDs.
- **Baggage**: Do not forward baggage to external services. Strip it at trust boundaries.
- **Data minimization**: Redact or hash identifiers with the `attributes` or `redaction` processors at the gateway, and avoid sensitive data at the source whenever possible.
- **Operational sensitivity**: Traces reveal facility layouts, schedules, task patterns, and failure modes. Apply access control and retention limits in the backend.
- **Supply chain**: Pin OTel library, Collector, and exporter versions, and review release notes. Prefer versions that have been out for a while before deploying to a fleet.
- **Admin surfaces**: Do not expose Collector extensions such as `zpages` or `pprof` on untrusted networks.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Traces break into many one-span traces | Context not injected or extracted, empty `traceparent` field, mismatched propagators | Log the field on both sides, confirm `OTEL_PROPAGATORS` matches across languages |
| Orphan consumer spans with no parent | Producer span was unsampled, or message was published outside a span | Check the sampled flag (`-00` suffix) and inject inside the producer span |
| No spans appear in the backend | Not sampled, wrong endpoint or protocol (4317 is gRPC, 4318 is HTTP), exporter blocked, SDK disabled | Check `OTEL_*` values, use the `debug` exporter, and inspect Collector logs |
| Last spans missing at process exit | Batch queue not flushed | Call provider `shutdown()` or `force_flush()` in the shutdown path |
| `unknown_service` in the UI | `service.name` not set | Set `OTEL_SERVICE_NAME` or the resource attribute |
| Child starts before parent | Cross-host clock skew | Fix NTP or PTP, treat cross-host gaps as approximate |
| Spans dropped under load | Queue full (SDK or Collector), exporter slow | Increase queue size, reduce sampling, check network and `memory_limiter` |
| Trace UI shows enormous traces | Per-message spans on high-rate topics, loop iterations traced | Sample at the root, replace per-iteration spans with events |
| Tail sampling returns incomplete traces | Spans of one trace reach different Collectors, or `decision_wait` too short | Add a trace-ID load-balancing tier, increase `decision_wait` |
| Mission trace never appears | Root span still open (spans export on end) | Use per-task traces linked by `mission.id` |
| Context lost inside a worker thread | `contextvars` not inherited | Capture and attach the context explicitly |
| High memory in Collector | Tail-sampling buffers, large queues | Tune `num_traces`, queue sizes, and `memory_limiter` |
| Control-loop jitter increases after enabling tracing | Instrumentation on the real-time thread or Collector contending for CPU | Move to record-and-emit, pin and limit the Collector |

### Limits of Distributed Tracing

- Traces are **sampled** and cannot prove that an event did not happen.
- They are not a substitute for **raw telemetry**. Use bag recordings for sensor payloads and joint trajectories.
- They have **per-span cost** that makes kHz-rate causality tracking impractical. Use LTTng or in-process histograms.
- Span timing has the accuracy of the host clocks, so cross-host gaps are estimates.
- Instrumenting a closed-source or vendor driver is often impossible. Wrap it with spans at the boundary.
- Trace and monitoring infrastructure must never implement or gate safety functions such as emergency stops, because delivery latency and loss are non-deterministic.

### Adoption Checklist

1. Choose one or two critical flows (for example, sensor-to-actuation and mission dispatch).
2. Add `TraceContext` fields to the messages, services, and actions on those flows.
3. Deploy edge Collectors with a disk-backed queue and a memory limit.
4. Instrument boundaries first (publish, subscribe, service calls), then significant stages.
5. Define a sampling policy (baseline ratio, overrun and fault triggers, burst mode).
6. Standardize resource and span attributes in a short written convention.
7. Connect logs (trace IDs) and metrics (exemplars, `spanmetrics`) to the traces.
8. Validate overhead, resilience, and shutdown behavior in simulation and on hardware.
9. Add redaction, authentication, and retention controls before fleet rollout.
10. Review traces regularly against latency budgets and update instrumentation as the architecture changes.

### Conclusion

OpenTelemetry gives robotics teams one consistent way to follow a unit of work across Python and C++ nodes, ROS 2 topics, MQTT links, and cloud services. The core design decisions are a deliberate propagation scheme (trace context fields in messages, `PRODUCER` and `CONSUMER` spans, links for fan-in), an aggressive and robotics-aware sampling policy, and an edge-plus-gateway Collector topology that tolerates outages and keeps secrets out of storage. Real-time threads stay untouched through a record-and-emit pattern, and `ros2_tracing` covers the low-level scheduling analysis that distributed tracing cannot. With log correlation, span-derived metrics, tested configuration, and clear limits on what tracing guarantees, traces become the tool that explains *why* a robot or fleet missed its latency target.

**Related Topics**

- Structured logging and log correlation with trace IDs
- Metrics collection and dashboards with exemplars
- `ros2_tracing`, LTTng, and Trace Compass for executor and callback analysis
- OpenTelemetry Collector internals, custom builds with `ocb`, and OpAMP fleet management
- Tail-sampling design and load-balanced Collector tiers
- Service Level Objectives (SLOs) for latency budgets in robot pipelines
- Recording and replaying raw telemetry (rosbag2, MCAP)
- Time synchronization (chrony, PTP) for distributed robot systems
- Continuous profiling as an additional observability signal
- Functional safety boundaries between observability and safety systems