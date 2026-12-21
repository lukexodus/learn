## Microservices and Composable Architecture


### Definition and Purpose

A **microservices architecture** structures an application as a set of small, independently deployable services, each organized around a business capability, owning its own data, and communicating with other services through well-defined interfaces (APIs or events). A **composable architecture** is a broader design philosophy in which an organization assembles business solutions from interchangeable, modular building blocks (often called **packaged business capabilities**) that can be added, replaced, or recombined without rebuilding the whole. Gartner popularized the term "composable enterprise" and the concept of packaged business capabilities (PBCs). Definitions vary by source, so confirm which one an organization has adopted.

Microservices are one implementation technique for composability. Composability can also be achieved with modular monoliths, SaaS products with open APIs, low-code components, and headless commerce or content platforms.

| Term | Core idea | Example |
| --- | --- | --- |
| Monolith | One deployable unit containing all functionality | A single application with records, billing, and reporting modules deployed together |
| Modular monolith | One deployable unit with strict internal module boundaries | The same application, with modules that can only interact through defined interfaces |
| Microservice | Independently deployable service owning one capability and its data | A standalone Document Service with its own database |
| Packaged business capability (PBC) | A self-contained, API-accessible bundle of software that delivers a business capability | A payments component, a search component, an identity component |
| Composable architecture | A system assembled from replaceable building blocks behind stable contracts | A citizen portal composed of identity, records, payments, and notification components from different sources |
| Service mesh | Infrastructure layer handling service-to-service communication concerns | Mutual TLS, retries, and telemetry applied outside application code |

**Key Points**

- Microservices are an **organizational and architectural trade-off**, not a default best practice. They exchange simpler deployment-unit complexity for distributed-system complexity.
- Service boundaries should follow **business capabilities and bounded contexts**, not technical layers.
- Independent deployability is the defining property. If services must be released together, they behave as a distributed monolith.
- Composability depends on **stable contracts, clear ownership, and governance** more than on any specific technology.

### Why It Matters for Digital Maturity & Sustainability

| Concern | How microservices and composable architecture affect it |
| --- | --- |
| Digital maturity | Modular systems let teams change one capability without coordinated releases across the whole estate, provided automation and governance mature alongside. |
| Modernization sequencing | Capabilities can be extracted or replaced incrementally using the strangler fig pattern instead of a high-risk full rewrite. |
| Agility | Smaller deployable units and team ownership can shorten lead time for change. [Inference] The benefit depends on delivery automation and organizational design, and it is not automatic. |
| Resilience | Failure isolation and independent scaling can limit blast radius. [Inference] Poorly designed synchronous chains can instead amplify failures. |
| Vendor flexibility | Replaceable components reduce dependence on a single suite, although each component still carries its own lock-in. |
| Cost | Fine-grained scaling can match capacity to demand, but platform tooling, observability, and duplicated infrastructure raise baseline cost. |
| Skills and operating model | Teams need DevOps, API design, and distributed-systems skills, plus platform engineering support. |
| Sustainability | Scaling only the components under load can avoid over-provisioning an entire monolith. [Inference] Per-service runtime overhead, network traffic, and idle replicas can offset this, so net energy impact depends on design and utilization. |

### Core Principles

| Principle | Meaning |
| --- | --- |
| **Single business responsibility** | Each service owns one cohesive capability |
| **Bounded context** | Each service has its own domain model and language, with explicit translation at boundaries (a Domain-Driven Design concept) |
| **Independent deployability** | A service can be built, tested, and released without releasing others |
| **Decentralized data ownership** | Each service owns its data store, and others access it only through the service's interface |
| **Smart endpoints, dumb pipes** | Business logic lives in services, while the communication layer stays simple |
| **Design for failure** | Assume dependencies fail, and apply timeouts, retries, circuit breakers, and fallbacks |
| **Infrastructure automation** | Build, test, deployment, and provisioning are automated |
| **Team ownership** | A team owns a service end to end ("you build it, you run it") |
| **Evolutionary design** | Boundaries are refined as understanding of the domain improves |

### Architectural Styles Compared

| Dimension | Monolith | Modular monolith | Microservices | Serverless functions |
| --- | --- | --- | --- | --- |
| Deployment unit | One | One | Many, independent | Many, very fine-grained |
| Module boundaries | Often weak | Enforced in code | Enforced by network and contracts | Enforced by function and event contracts |
| Data | Shared database | Shared database, separate schemas or ownership by module | Database per service | Managed stores, per function or shared |
| Operational complexity | Low | Low–medium | High | Medium–high (many pieces, less infrastructure) |
| Scaling granularity | Whole application | Whole application | Per service | Per function |
| Consistency | Strong, local transactions | Strong, local transactions | Eventual across services | Eventual across functions |
| Team scaling | Difficult at large size | Moderate | Strong, when boundaries are well chosen | Strong for small independent units |
| Best fit | Small teams, simple domains, early-stage products | Most systems that need structure without distribution cost | Large, complex domains and many teams | Event-driven, spiky workloads |

**Key Points**

- Many practitioners recommend starting with a **modular monolith** and extracting services only when a clear driver exists (independent scaling, team autonomy, differing technology needs, or distinct release cadence). [Inference] This is a widely held view and not a universal rule.
- A **distributed monolith** (tightly coupled services deployed together, sharing a database) delivers the costs of both worlds and is a common failure mode.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" width="800" height="500" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="500" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Microservices Reference Architecture (svg_diagram)</text>
<rect x="40" y="50" width="720" height="50" rx="8" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="400" y="80" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Clients: Web | Mobile | Partner Systems</text>
<rect x="40" y="125" width="720" height="50" rx="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="400" y="147" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">API Gateway / Backend for Frontend</text>
<text x="400" y="165" font-size="11" text-anchor="middle" fill="#1a1a1a">Authentication | Rate limiting | Routing</text>
<rect x="40" y="205" width="160" height="100" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="120" y="232" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Document Service</text>
<text x="120" y="252" font-size="11" text-anchor="middle" fill="#1a1a1a">Own logic</text>
<text x="120" y="272" font-size="11" text-anchor="middle" fill="#1a1a1a">Own database</text>
<rect x="220" y="205" width="160" height="100" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="300" y="232" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Identity Service</text>
<text x="300" y="252" font-size="11" text-anchor="middle" fill="#1a1a1a">Own logic</text>
<text x="300" y="272" font-size="11" text-anchor="middle" fill="#1a1a1a">Own database</text>
<rect x="400" y="205" width="160" height="100" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="480" y="232" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Payment Service</text>
<text x="480" y="252" font-size="11" text-anchor="middle" fill="#1a1a1a">Own logic</text>
<text x="480" y="272" font-size="11" text-anchor="middle" fill="#1a1a1a">Own database</text>
<rect x="580" y="205" width="180" height="100" rx="8" fill="#e1bee7" stroke="#6a1b9a" stroke-width="2" />
<text x="670" y="232" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a1a1a">External SaaS Component</text>
<text x="670" y="252" font-size="11" text-anchor="middle" fill="#1a1a1a">Search or notification</text>
<text x="670" y="272" font-size="11" text-anchor="middle" fill="#1a1a1a">Composed via API</text>
<rect x="40" y="335" width="720" height="50" rx="8" fill="#fff9c4" stroke="#f9a825" stroke-width="2" />
<text x="400" y="357" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Event Backbone (asynchronous messaging)</text>
<text x="400" y="375" font-size="11" text-anchor="middle" fill="#1a1a1a">Domain events | Schema registry | Dead letter handling</text>
<rect x="40" y="410" width="720" height="60" rx="8" fill="#ffcdd2" stroke="#c62828" stroke-width="2" />
<text x="400" y="432" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Platform Layer</text>
<text x="400" y="452" font-size="11" text-anchor="middle" fill="#1a1a1a">Container orchestration | CI/CD | Observability | Secrets | Service mesh (optional)</text>
<line x1="400" y1="100" x2="400" y2="123" stroke="#37474f" stroke-width="2" marker-end="url(#ms)" />
<line x1="400" y1="175" x2="120" y2="203" stroke="#37474f" stroke-width="2" marker-end="url(#ms)" />
<line x1="400" y1="175" x2="300" y2="203" stroke="#37474f" stroke-width="2" marker-end="url(#ms)" />
<line x1="400" y1="175" x2="480" y2="203" stroke="#37474f" stroke-width="2" marker-end="url(#ms)" />
<line x1="400" y1="175" x2="670" y2="203" stroke="#37474f" stroke-width="2" marker-end="url(#ms)" />
<line x1="120" y1="305" x2="120" y2="333" stroke="#37474f" stroke-width="2" />
<line x1="300" y1="305" x2="300" y2="333" stroke="#37474f" stroke-width="2" />
<line x1="480" y1="305" x2="480" y2="333" stroke="#37474f" stroke-width="2" />
<line x1="670" y1="305" x2="670" y2="333" stroke="#37474f" stroke-width="2" />
</svg>

### Identifying Service Boundaries

Boundary selection is the most consequential design decision. Poor boundaries cause chatty communication, shared data, and coordinated releases.

| Technique | Description |
| --- | --- |
| **Business capability decomposition** | Derive services from a business capability model, with one service (or a small group) per capability |
| **Domain-Driven Design (DDD)** | Use bounded contexts discovered through domain modeling workshops (for example, Event Storming) |
| **Subdomain classification** | Separate core, supporting, and generic subdomains, and invest custom engineering in the core while buying or reusing generic ones |
| **Data ownership analysis** | Group behavior with the data it must change atomically |
| **Change-pattern analysis** | Find code that changes together and keep it together |
| **Team topology alignment** | Align boundaries with team ownership, since architecture tends to mirror communication structure (Conway's Law) |

**Boundary quality tests**

1. Can the service be changed and deployed without coordinating with other teams?
2. Does it own the data it needs to make its decisions?
3. Does a typical business operation touch one service, or many?
4. Is the interface stable, small, and expressed in business language?
5. Could the service be replaced by an external product behind the same contract?

```mermaid
flowchart TD
    A[Candidate capability] --> B{Is it a core differentiating subdomain?}
    B -- No --> C[Buy or reuse: SaaS or packaged component behind an API]
    B -- Yes --> D{Needs independent scaling, release cadence, or team ownership?}
    D -- No --> E[Keep as a module inside a modular monolith]
    D -- Yes --> F{Can it own its data with few cross-service transactions?}
    F -- No --> G[Revisit boundary or merge with related capability]
    F -- Yes --> H[Extract as a microservice]
```

### Communication Between Services

| Style | Use for | Considerations |
| --- | --- | --- |
| Synchronous request/response (REST, gRPC) | Queries and interactions needing an immediate answer | Temporal coupling; availability multiplies along call chains |
| Asynchronous messaging and events | Workflows, data propagation, notifications | Eventual consistency; requires idempotency and tracing |
| API composition / aggregation | Combining data from several services for a view | Latency and partial-failure handling |
| Backend for Frontend (BFF) | Channel-specific aggregation for web, mobile, or partners | One BFF per experience adds ownership overhead |
| GraphQL gateway or federation | Flexible client queries across services | Query cost control and authorization complexity |

For a synchronous chain of $k$ services in series with availabilities $A_i$:

$$A_{\text{chain}} = \prod_{i=1}^{k} A_i$$

**Example**

Eight services in a synchronous request path, each 99.9% available, give $0.999^8 \approx 0.992$, or about 99.2%. That is roughly 8 times the unavailability of a single service, which is about 70 hours of downtime per year at 99.2% compared with about 8.8 hours at 99.9%. Reducing the number of synchronous hops, caching, or moving non-critical steps to asynchronous processing improves this. Real components are not fully independent, so treat the figure as an approximation.

### Data Management

| Challenge | Approach |
| --- | --- |
| **Database per service** | Each service owns its schema, and no other service reads or writes it directly |
| **Cross-service queries** | API composition, or a read model built from events (CQRS) |
| **Distributed transactions** | Prefer **sagas** (choreographed or orchestrated sequences with compensating actions) over two-phase commit |
| **Reliable event publication** | Transactional outbox, or change data capture |
| **Shared reference data** | Publish from the system of record and keep local read copies, accepting staleness |
| **Reporting and analytics** | Stream events or use change data capture into an analytics platform instead of querying operational databases |
| **Data duplication** | Accept controlled duplication for autonomy, with a defined authoritative source |

#### Example: Saga with Compensation

A simplified orchestrated saga for a permit application, shown as a conceptual sketch. Each step has a compensating action that runs if a later step fails.

```python
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Callable


@dataclass
class Step:
    name: str
    action: Callable[[], None]
    compensate: Callable[[], None]


@dataclass
class SagaOrchestrator:
    steps: list[Step]
    log: list[str] = field(default_factory=list)

    def run(self) -> bool:
        completed: list[Step] = []
        for step in self.steps:
            try:
                step.action()
                completed.append(step)
                self.log.append(f"done: {step.name}")
            except Exception as exc:
                self.log.append(f"failed: {step.name} ({exc})")
                for done in reversed(completed):
                    done.compensate()
                    self.log.append(f"compensated: {done.name}")
                return False
        return True


def reserve_number() -> None: pass
def release_number() -> None: pass
def charge_fee() -> None: pass
def refund_fee() -> None: pass
def issue_permit() -> None: raise RuntimeError("registry unavailable")
def cancel_permit() -> None: pass


if __name__ == "__main__":
    saga = SagaOrchestrator([
        Step("reserve permit number", reserve_number, release_number),
        Step("charge fee", charge_fee, refund_fee),
        Step("issue permit", issue_permit, cancel_permit),
    ])
    print("success" if saga.run() else "rolled back")
    print("\n".join(saga.log))
```

**Output**

```text
rolled back
done: reserve permit number
done: charge fee
failed: issue permit (registry unavailable)
compensated: charge fee
compensated: reserve permit number
```

The failed final step triggers compensation of the completed steps in reverse order. In production, the orchestrator persists its state durably, steps and compensations are idempotent, and compensation failures are retried and alerted on, since this sketch keeps everything in memory.

### Resilience Patterns

| Pattern | Purpose |
| --- | --- |
| **Timeout** | Bound how long a caller waits for a dependency |
| **Retry with exponential backoff and jitter** | Recover from transient errors without synchronized retry storms |
| **Circuit breaker** | Stop calling a failing dependency temporarily, then probe for recovery |
| **Bulkhead** | Isolate resources (threads, connections) per dependency so one failure cannot exhaust everything |
| **Rate limiting and load shedding** | Protect a service from overload |
| **Fallback / graceful degradation** | Return cached or reduced results when a dependency is unavailable |
| **Idempotency** | Make repeated requests safe |
| **Health checks and readiness probes** | Let the platform route traffic only to healthy instances |

Retries amplify load. If each of $k$ layers retries $r$ times on failure, the worst-case load on the deepest dependency multiplies:

$$L_{\text{worst}} = (1 + r)^{k}$$

**Example**

With 3 layers each retrying 2 times, $L_{\text{worst}} = 3^3 = 27$ times the normal request rate hitting the failing dependency. This is why retries are usually limited to one layer, combined with backoff, jitter, and circuit breakers.

### Deployment, Platform, and Delivery

| Area | Practice |
| --- | --- |
| **Containers and orchestration** | Package services as containers, and run them on a managed orchestration platform. Serverless and managed container services are alternatives that reduce infrastructure work. |
| **CI/CD** | Automated build, test, security scanning, and deployment per service, with independent pipelines |
| **Progressive delivery** | Canary releases, blue/green deployment, and feature flags to reduce release risk |
| **Infrastructure as Code** | Declarative, version-controlled environments |
| **Configuration and secrets** | External configuration, short-lived credentials, central secrets management |
| **Service mesh** | Optional layer for mutual TLS, traffic policy, and telemetry. [Inference] It adds operational complexity and resource overhead, so adopt it only when the requirements justify it. |
| **Platform engineering** | An internal developer platform with golden paths so teams do not each rebuild the same tooling |
| **Environments** | Ephemeral preview environments for testing, with production-like configuration |

### Observability

Distributed systems require deliberate observability, because a single request crosses many services.

| Pillar | Practice |
| --- | --- |
| **Logs** | Structured, with request and correlation IDs, and without unnecessary sensitive data |
| **Metrics** | Request rate, error rate, latency percentiles (and saturation) per service |
| **Traces** | Distributed tracing with propagated trace context across HTTP calls and messages |
| **Service-level objectives** | Availability and latency targets per service, with error budgets |
| **Dependency maps** | Automatically derived service graphs to find hidden coupling |
| **Alerting** | Alert on symptoms that affect users, not every internal fluctuation |

Open instrumentation standards (such as OpenTelemetry) help avoid binding services to a single observability vendor.

### Testing Strategy

| Test type | Purpose |
| --- | --- |
| Unit tests | Verify service internals quickly |
| **Contract tests** (consumer-driven) | Verify that providers still satisfy consumers' expectations without full end-to-end environments |
| Component tests | Test one service with its dependencies stubbed |
| Integration tests | Verify interaction with real infrastructure such as databases and brokers |
| End-to-end tests | A small number of critical journeys, since they are slow and brittle |
| Resilience and chaos testing | Verify behavior under dependency failure and latency |
| Performance tests | Validate scaling and latency under load |

The **test pyramid** principle applies: many fast, narrow tests and few broad, slow ones.

### Composable Architecture in Depth

Composability extends microservice thinking to the whole enterprise portfolio, including bought and built components.

#### Composable Principles

| Principle | Meaning |
| --- | --- |
| **Modularity** | Capabilities are discrete, with clear boundaries |
| **Discovery** | Components are cataloged so teams can find and reuse them |
| **Autonomy** | Components can be changed or replaced independently |
| **Orchestration** | Components can be assembled into new processes and experiences |
| **Open contracts** | Standard, documented APIs and events allow interchange |

#### Composable Building Blocks

| Block | Description | Example |
| --- | --- | --- |
| **Packaged business capability** | A self-contained, API-accessible capability | Payments, identity, search, document storage |
| **Headless platform** | Back-end capability separated from the presentation layer | Headless content or commerce platform |
| **Composition layer** | Experience layer assembling capabilities for users | Portal, BFF, micro-frontends |
| **Integration fabric** | APIs, events, and orchestration connecting components | API gateway, event backbone, workflow engine |
| **Shared platform services** | Common cross-cutting capabilities | Identity, observability, notification, audit |

#### Micro-Frontends

A **micro-frontend** architecture splits a web user interface into independently built and deployed pieces owned by different teams, composed in the browser or at the edge. It helps with team autonomy in large front ends, but adds complexity in shared design systems, performance, and cross-component state. [Inference] For smaller applications, a single well-structured front end is usually simpler.

#### Composable Capability Registry as Code

Tracking composable capabilities as structured data supports governance and rationalization.

`components.yaml`:

```yaml
components:
  - id: PBC-IDENTITY
    name: Identity and Access
    capability: Identity Management
    source: built
    owner: Platform Team
    api: openapi/identity-v2.yaml
    depends_on: []
  - id: PBC-DOCS
    name: Document Service
    capability: Records Management
    source: built
    owner: Records Team
    api: openapi/documents-v1.yaml
    depends_on: [PBC-IDENTITY]
  - id: PBC-PAY
    name: Payment Gateway
    capability: Payment Processing
    source: bought
    owner: Finance Systems
    api: vendor/payments-v3.yaml
    depends_on: [PBC-IDENTITY]
  - id: PBC-NOTIFY
    name: Notification Service
    capability: Communications Management
    source: bought
    owner: Platform Team
    api: vendor/notify-v1.yaml
    depends_on: [PBC-DOCS, PBC-NOTIFY]
```

`check_components.py` (requires Python 3.8+ and `pip install pyyaml`):

```python
from __future__ import annotations

import sys

import yaml


def load(path: str) -> list[dict]:
    with open(path, encoding="utf-8") as f:
        return yaml.safe_load(f)["components"]


def find_cycle(graph: dict[str, list[str]]) -> list[str] | None:
    state: dict[str, int] = {}  # 1 = visiting, 2 = done

    def visit(node: str, path: list[str]) -> list[str] | None:
        state[node] = 1
        for dep in graph.get(node, []):
            if state.get(dep) == 1:
                return path + [node, dep]
            if state.get(dep) is None:
                found = visit(dep, path + [node])
                if found:
                    return found
        state[node] = 2
        return None

    for n in graph:
        if state.get(n) is None:
            found = visit(n, [])
            if found:
                return found
    return None


def validate(components: list[dict]) -> list[str]:
    errors: list[str] = []
    ids = {c["id"] for c in components}
    graph = {c["id"]: c.get("depends_on", []) for c in components}
    for c in components:
        if not c.get("owner"):
            errors.append(f"{c['id']}: missing owner")
        for dep in c.get("depends_on", []):
            if dep not in ids:
                errors.append(f"{c['id']}: unknown dependency {dep}")
    cycle = find_cycle(graph)
    if cycle:
        errors.append("Dependency cycle: " + " -> ".join(cycle))
    return errors


def main(path: str) -> int:
    errors = validate(load(path))
    if errors:
        print("\n".join(errors))
        return 1
    print("Component registry is consistent.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

**Output**

In the sample file above, `PBC-NOTIFY` lists itself in `depends_on`, which creates a self-referencing cycle, so the script prints:

```text
Dependency cycle: PBC-DOCS -> PBC-NOTIFY -> PBC-NOTIFY
```

The cycle path begins at the first node the traversal visits that leads into the cycle, so exact wording depends on iteration order. Removing `PBC-NOTIFY` from its own `depends_on` list makes the script print `Component registry is consistent.` and exit with status 0.

### Migration from Monolith

#### Strangler Fig Pattern

New functionality is built as separate services behind a routing layer, and traffic for each capability is gradually shifted from the monolith to the new service until the monolith can be retired.

| Step | Activity |
| --- | --- |
| 1 | Introduce a routing facade (gateway or proxy) in front of the monolith |
| 2 | Select a capability with clear boundaries and high business value or change frequency |
| 3 | Build the new service with its own data store and an anti-corruption layer for the legacy model |
| 4 | Synchronize data (events or change data capture) while both exist |
| 5 | Shift traffic gradually, using canary routing and feature flags |
| 6 | Validate behavior, then remove the legacy code path |
| 7 | Repeat for the next capability |

```mermaid
sequenceDiagram
    participant U as Client
    participant F as Routing Facade
    participant M as Legacy Monolith
    participant S as New Document Service
    U->>F: GET /documents/42
    alt Capability migrated
        F->>S: Forward request
        S-->>F: Document
    else Capability not yet migrated
        F->>M: Forward request
        M-->>F: Document
    end
    F-->>U: Response
```

**Migration guidance**

- **Modularize inside the monolith first.** Establishing clean internal boundaries makes later extraction cheaper.
- **Extract data last or carefully.** Splitting a shared database is usually the hardest part. Use the expand-and-contract approach, where new structures are added, data is synchronized, consumers switch, and the old structures are then removed.
- **Avoid a big-bang rewrite.** Full rewrites carry high risk and delay value. [Inference] Incremental approaches are widely considered safer, although outcomes vary.
- **Measure outcomes.** Track lead time, deployment frequency, and incident rates before and after each extraction to confirm the benefit.

### Governance for Microservices and Composable Estates

| Element | Description |
| --- | --- |
| **Standards and golden paths** | Approved languages, frameworks, templates, and pipelines that make the right way the easy way |
| **Service catalog** | Registry of services and components with owner, lifecycle stage, API, dependencies, and runbooks |
| **API and event governance** | Naming, versioning, security, and deprecation standards |
| **Ownership model** | Each service has a named team accountable for its design, operation, and cost |
| **Architecture decision records (ADRs)** | Short documents capturing significant decisions and their rationale |
| **Fitness functions** | Automated checks that enforce architectural rules (for example, no cyclic dependencies, no direct cross-service database access) |
| **Lifecycle management** | Criteria and process for deprecating and retiring services |
| **Federated governance** | Central guardrails with team autonomy within them |
| **Build vs. buy criteria** | Custom build for core differentiators, buy or reuse for generic capabilities |

### Security Considerations

| Area | Practice |
| --- | --- |
| Service identity | Workload identity and mutual TLS rather than network location as trust |
| Authentication and authorization | Validate tokens at the edge and enforce authorization inside each service |
| Secrets | Central management, rotation, and short-lived credentials |
| Network policy | Segmentation and default-deny rules between services |
| Supply chain | Image scanning, dependency scanning, signed artifacts, and a software bill of materials |
| Data protection | Encryption at rest and in transit, and data minimization in events and logs |
| Attack surface | More services means more endpoints, so maintain an inventory and patch process |
| Auditability | Central, tamper-resistant audit logging |

### Cost and Efficiency

Microservices change the cost profile. A simple framing compares the monolith with a service-based system:

$$C_{\text{micro}} = \sum_{i=1}^{n} \left(C^{\text{run}}_i + C^{\text{ops}}_i\right) + C_{\text{platform}} + C_{\text{network}}$$

where $C^{\text{run}}_i$ is the runtime cost of service $i$, $C^{\text{ops}}_i$ is its operational and ownership effort, $C_{\text{platform}}$ is the shared platform and tooling cost, and $C_{\text{network}}$ is inter-service data transfer and observability volume. Compare this with the monolith's cost plus the cost of slower change and coarse scaling.

**Example**

Suppose 20 small services each reserve a minimum of 0.25 vCPU and 512 MB of memory for two replicas. The standing baseline is $20 \times 2 \times 0.25 = 10$ vCPU and $20 \times 2 \times 0.5 = 20$ GB of memory, before any traffic. A well-utilized monolith might need a fraction of this at low load. Consolidating rarely used services, using scale-to-zero platforms, or right-sizing reduces the baseline. These figures are illustrative.

### Sustainability Considerations

- **Right-size and scale selectively.** Scale only the services under load, and avoid reserving large idle capacity for every service.
- **Limit baseline overhead.** Each service adds runtime, sidecar, and monitoring overhead. Consolidate services that have no independent scaling or release need.
- **Minimize chatty traffic.** Cross-service calls consume network and compute. Co-locate tightly coupled functionality and batch or cache where possible.
- **Control telemetry volume.** Logs, metrics, and traces have storage and processing costs. Sample traces and set retention policies.
- **Use event-driven and scale-to-zero execution** for intermittent workloads. [Inference] Net energy benefit depends on invocation patterns and platform efficiency.
- **Retire unused services.** A catalog with usage data reveals components that no longer serve a purpose.
- **Reuse over rebuild.** Reusing an existing capability avoids building and running a duplicate.
- **Environment hygiene.** Shut down idle non-production and preview environments on a schedule.
- **Measure.** Track resource consumption per service and estimate emissions as follows.

$$\text{Emissions} = E \times \text{PUE} \times CI$$

where $E$ is the IT equipment energy (kWh), $\text{PUE}$ is Power Usage Effectiveness, and $CI$ is grid carbon intensity (kg CO₂e per kWh). Inputs for provider-run infrastructure are often estimated or aggregated, so results are approximate.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Adopting microservices too early | Operational burden with no delivery benefit | Start with a modular monolith; extract with a clear driver |
| Distributed monolith | Services must be deployed together; shared database | Enforce data ownership and independent deployability |
| Wrong boundaries (technical layers) | Every feature touches many services | Re-derive boundaries from business capabilities and bounded contexts |
| Too many tiny services (nanoservices) | Excess overhead, hard to understand | Merge services lacking independent change or scaling needs |
| Long synchronous call chains | Low availability and high latency | Reduce hops, cache, use asynchronous flows |
| Shared database between services | Hidden coupling, blocked schema changes | Database per service with API or event access |
| No observability | Slow incident diagnosis | Tracing, correlation IDs, SLOs from the start |
| Neglecting distributed transactions | Inconsistent data after failures | Sagas, outbox, idempotency |
| Inconsistent standards | Every team reinvents tooling | Golden paths and a platform team |
| Retry storms | Cascading failure under load | Backoff, jitter, circuit breakers, single-layer retries |
| Ignoring team structure | Boundaries fight the organization | Align service ownership and team topology |
| Composability without governance | Duplicate, undocumented components | Catalog, ownership, lifecycle management |
| Over-abstracting for portability | Slow delivery, lowest-common-denominator design | Accept documented lock-in where value is high |
| Underestimating data migration | Delays and inconsistency during extraction | Expand-and-contract, synchronization, validation |

### Decision Checklist

1. A documented driver justifies each extraction (scaling, autonomy, release cadence, technology fit).
2. Boundaries follow business capabilities and bounded contexts, and each service owns its data.
3. Services deploy independently through automated pipelines.
4. Synchronous call chains are short, and asynchronous patterns handle non-critical steps.
5. Resilience patterns (timeouts, bounded retries, circuit breakers, idempotency) are in place.
6. Sagas and the outbox pattern cover cross-service consistency.
7. Observability (logs, metrics, traces, SLOs) is built in from the start.
8. Contract tests protect consumers from breaking changes.
9. A catalog lists every service and component with owner, dependencies, and lifecycle status.
10. Build-versus-buy criteria direct custom effort toward core capabilities.
11. Platform engineering provides golden paths so teams are not overloaded.
12. Resource use and cost are tracked per service, and unused services are retired.

**Conclusion**

Microservices and composable architecture aim to make systems easier to change by dividing them into independently evolvable, well-bounded capabilities connected through stable contracts. The benefits (team autonomy, targeted scaling, incremental modernization, replaceable components) are real but conditional. They depend on sound boundaries, strong automation, observability, and clear ownership, and they come with the costs of distributed systems: eventual consistency, network failure modes, and operational overhead. A modular monolith is often the better starting point, and microservices are justified where independent scaling, team autonomy, or release cadence demand them. For digital maturity, the goal is a governed catalog of reusable capabilities that can be assembled and replaced as needs change. For sustainability, the priorities are right-sizing, avoiding fragmentation and redundant components, controlling telemetry and network volume, and retiring unused services. Any environmental benefit should be treated as an estimate until measured.

**Related Topics**

- Domain-Driven Design and bounded contexts
- Business capability modeling
- APIs, integration, and event-driven architecture
- Strangler fig pattern and incremental modernization
- Saga pattern and the transactional outbox
- Containers, Kubernetes, and managed container platforms
- Service mesh and zero trust networking
- Platform engineering and internal developer platforms
- Consumer-driven contract testing
- Observability with OpenTelemetry and distributed tracing
- Micro-frontends and headless architecture
- Team Topologies and Conway's Law
- Architecture decision records and fitness functions
- Green software engineering and efficient service design