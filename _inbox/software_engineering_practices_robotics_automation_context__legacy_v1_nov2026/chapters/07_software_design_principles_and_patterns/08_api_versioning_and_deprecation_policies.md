## API Versioning and Deprecation Policies


### Overview

**API versioning** is the practice of labeling distinct states of an interface contract so that producers can evolve it while consumers retain a predictable, stable target. A **deprecation policy** is the published set of rules governing how, when, and with what notice a feature or version is marked obsolete and eventually removed (the **sunset**).

In robotics and automation software, versioning carries additional weight. Robots, controllers, and edge gateways are often deployed in the field for years, updated on slow or gated schedules (validated releases, safety certification, maintenance windows), and may run mixed-version fleets simultaneously. A breaking change that is trivial for a web application can strand physical machines or invalidate a safety validation.

**Key Points**

- A version identifies a *contract*, not merely a build; implementation changes that preserve the contract do not require a new contract version.
- The core discipline is classifying every change as backward compatible, forward compatible, or breaking before release.
- Deprecation is a process with defined stages (announce, warn, migrate, sunset), not a single event.
- Mixed-version operation is the normal state of a robot fleet; design for it explicitly.
- Examples use Python 3.10+ with type hints, generic HTTP/REST conventions, and Protocol Buffers. Behavior of specific frameworks and gateways varies by product and version.

### Versioning Concepts

#### Contract Version vs. Software Version

| Term | Identifies | Example | Changes When |
| --- | --- | --- | --- |
| API (contract) version | The wire or call contract | `v2`, `2026-09-01` | Breaking contract change |
| SDK / library version | A packaged client release | `3.4.1` | Any release, including fixes |
| Server / firmware version | A deployed implementation | `fw-7.2.0` | Any deployment |
| Schema version | A data or message format | `telemetry.v3` | Message format change |

One API version is typically served by many server releases, and one SDK release typically targets one or more API versions.

#### Compatibility Directions

- **Backward compatible:** new producer, old consumer. Existing clients continue to work.
- **Forward compatible:** old producer, new consumer. Older software tolerates data from newer software, for example by ignoring unknown fields.
- **Full compatibility:** both directions hold. Desirable for rolling upgrades of mixed fleets.

```mermaid
flowchart LR
    subgraph Backward Compatibility
        NS[New Server v2] --> OC[Old Client v1]
    end
    subgraph Forward Compatibility
        OS[Old Server v1] --> NC[New Client v2]
    end
```

#### Change Classification

| Change | Backward Compatible? | Notes |
| --- | --- | --- |
| Add optional request parameter | Yes | Must have a safe default |
| Add response field | Yes, if clients ignore unknown fields | Strict deserializers can break |
| Add new endpoint or message type | Yes |  |
| Add enum value | Often no for strict clients | Clients with exhaustive `switch` may fail |
| Remove or rename field, endpoint, or parameter | No |  |
| Change field type, unit, or meaning | No | Changing meters to millimeters is breaking even though the type is unchanged |
| Make optional field required | No |  |
| Tighten validation | Potentially breaking | Previously accepted inputs now fail |
| Change default value | Potentially breaking | Behavioral change without signature change |
| Change error codes or status codes | Potentially breaking | Clients often branch on them |
| Change ordering, timing, or rate guarantees | Potentially breaking | Relevant for real-time control loops |

**Hyrum's Law** observes that with enough consumers, every observable behavior of an interface will be depended upon by someone, regardless of what the contract promises. [Inference] This implies that "non-contract" behavior changes can still break real users, so treat observable behavior conservatively.

### Versioning Schemes

#### Semantic Versioning (SemVer)

Format: `MAJOR.MINOR.PATCH`

| Increment | Trigger | Example |
| --- | --- | --- |
| MAJOR | Incompatible API change | `2.0.0` to `3.0.0` |
| MINOR | Backward-compatible functionality added | `2.3.0` to `2.4.0` |
| PATCH | Backward-compatible bug fix | `2.3.1` to `2.3.2` |

Pre-release and build identifiers follow the specification, for example `2.4.0-rc.1` and `2.4.0+build.5`. SemVer is best suited to libraries and SDKs; for network APIs, only the MAJOR component normally appears in the URL.

#### Calendar Versioning (CalVer)

Versions are dates, such as `2026.09` or `2026-09-01`. CalVer communicates recency and works well for continuously evolving services with fixed support windows. It does not by itself communicate whether a change is breaking, so it needs accompanying change documentation.

#### Comparison

| Scheme | Communicates Breakage | Communicates Recency | Typical Use |
| --- | --- | --- | --- |
| SemVer | Yes | No | Libraries, SDKs, ROS packages |
| CalVer | No | Yes | Cloud APIs, OS-style releases |
| Sequential integer (`v1`, `v2`) | Implicitly (new number equals break) | No | Public REST APIs |
| Hash / build ID | No | No | Internal artifacts, firmware builds |

### Versioning Strategies for Web APIs

| Strategy | Example | Strengths | Weaknesses |
| --- | --- | --- | --- |
| URL path | `GET /v2/robots` | Highly visible, easy to route, cache, and debug | Version is part of the resource identity; URL churn |
| Query parameter | `GET /robots?api-version=2026-09-01` | Simple to add; default when omitted | Can complicate caching and routing |
| Custom header | `Api-Version: 2026-09-01` | Clean URLs | Less discoverable; invisible in logs by default |
| Media type (content negotiation) | `Accept: application/vnd.fleet.v2+json` | Aligns with HTTP semantics; per-representation versioning | More complex clients and tooling |
| Date-pinned account version | Account pinned to a date, upgraded explicitly | Fine-grained evolution without URL change | Requires server-side version-transform infrastructure |
| Additive-only ("versionless") evolution | No version; only additive changes | No migration burden | Constrains the design permanently; accumulated legacy |

#### Implementation: URL-Path Routing

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class RobotV1:
    id: str
    battery: int          # percent as integer

@dataclass(frozen=True)
class RobotV2:
    id: str
    battery_pct: float    # percent as float
    firmware: str

class RobotStore:
    def get(self, robot_id: str) -> dict:
        return {"id": robot_id, "battery_pct": 87.5, "firmware": "7.2.0"}

STORE = RobotStore()

def get_robot_v1(robot_id: str) -> dict:
    d = STORE.get(robot_id)
    return {"id": d["id"], "battery": round(d["battery_pct"])}

def get_robot_v2(robot_id: str) -> dict:
    d = STORE.get(robot_id)
    return {"id": d["id"], "battery_pct": d["battery_pct"], "firmware": d["firmware"]}

ROUTES = {
    ("GET", "v1", "robot"): get_robot_v1,
    ("GET", "v2", "robot"): get_robot_v2,
}

def dispatch(method: str, version: str, resource: str, arg: str) -> dict:
    handler = ROUTES.get((method, version, resource))
    if handler is None:
        raise LookupError(f"unsupported version or route: {version}/{resource}")
    return handler(arg)

print(dispatch("GET", "v1", "robot", "r1"))
print(dispatch("GET", "v2", "robot", "r1"))
```

**Output**

```plaintext
{'id': 'r1', 'battery': 88}
{'id': 'r1', 'battery_pct': 87.5, 'firmware': '7.2.0'}
```

The shared `RobotStore` holds one canonical model; each version is a thin adapter. This keeps business logic in one place and confines version differences to translation layers.

#### Implementation: Version Transform Pipeline

For date-pinned versioning, a chain of small transformations converts the latest representation down to the requested one.

```python
from typing import Callable

Transform = Callable[[dict], dict]

# Each transform downgrades a response from version N to version N-1.
DOWNGRADES: list[tuple[str, Transform]] = [
    ("2026-09-01", lambda r: {k: v for k, v in r.items() if k != "firmware"}),
    ("2026-03-01", lambda r: {**{k: v for k, v in r.items() if k != "battery_pct"},
                              "battery": round(r["battery_pct"])}),
]

def render(response: dict, pinned_version: str) -> dict:
    # Apply downgrades for every version newer than the client's pinned version.
    for released, downgrade in DOWNGRADES:
        if pinned_version < released:      # ISO dates compare lexicographically
            response = downgrade(response)
    return response

latest = {"id": "r1", "battery_pct": 87.5, "firmware": "7.2.0"}
print(render(latest, "2026-09-01"))
print(render(latest, "2026-05-15"))
print(render(latest, "2025-12-01"))
```

**Output**

```plaintext
{'id': 'r1', 'battery_pct': 87.5, 'firmware': '7.2.0'}
{'id': 'r1', 'battery_pct': 87.5}
{'id': 'r1', 'battery': 88}
```

### Versioning Message and Schema Formats

#### Protocol Buffers

Protobuf is designed for evolution when rules are followed.

| Rule | Reason |
| --- | --- |
| Never change the field number of an existing field | Field numbers, not names, identify data on the wire |
| Never reuse a removed field number or name | Old data would be misinterpreted |
| Mark removed fields and names as `reserved` | The compiler prevents accidental reuse |
| Add new fields with new numbers | Old readers skip unknown fields |
| Avoid changing a field's type unless the wire types are compatible | Incompatible changes corrupt decoding |
| Design enums with a zero-value default such as `UNSPECIFIED` | Safe default for unknown or missing values |

```proto
syntax = "proto3";
package fleet.v1;

message Telemetry {
  reserved 3, 5;                 // removed fields: never reuse
  reserved "legacy_battery";

  double timestamp_s = 1;
  string robot_id    = 2;
  float  battery_pct = 4;        // replaced field 3 (legacy_battery)
  float  temperature_c = 6;      // added later; old readers ignore it
  Mode   mode = 7;
}

enum Mode {
  MODE_UNSPECIFIED = 0;
  MODE_IDLE = 1;
  MODE_RUNNING = 2;
  MODE_ESTOP = 3;
}
```

A **package version** (`fleet.v1`, `fleet.v2`) is reserved for genuinely breaking redesigns, allowing both to be served concurrently.

#### JSON and the Tolerant Reader Principle

**Tolerant Reader** (Postel-style robustness on the consumer side): clients should ignore unknown fields and tolerate unknown enum values instead of failing.

```python
from dataclasses import dataclass, fields

@dataclass
class Telemetry:
    robot_id: str
    battery_pct: float
    mode: str = "unknown"

def parse_telemetry(payload: dict) -> Telemetry:
    known = {f.name for f in fields(Telemetry)}
    return Telemetry(**{k: v for k, v in payload.items() if k in known})

msg = {"robot_id": "r1", "battery_pct": 71.0, "mode": "running", "new_field": 123}
print(parse_telemetry(msg))
```

**Output**

```plaintext
Telemetry(robot_id='r1', battery_pct=71.0, mode='running')
```

#### Schema Registry Compatibility Modes

Systems that store message schemas (for example, event streams with a schema registry) commonly enforce modes such as:

| Mode | Guarantee |
| --- | --- |
| BACKWARD | New schema can read data written with the previous schema |
| FORWARD | Previous schema can read data written with the new schema |
| FULL | Both directions hold |
| NONE | No checks |

Exact mode names and semantics (including whether checks span only the previous version or all versions) vary by registry product.

### Evolution Techniques That Avoid Breaking Changes

#### Expand and Contract (Parallel Change)

Replace a field or behavior in three phases so that no consumer ever sees a break.

```mermaid
flowchart LR
    A[Expand: add new field alongside old] --> B[Migrate: consumers move to new field]
    B --> C[Contract: remove old field after sunset]
```

```python
def robot_payload(d: dict) -> dict:
    return {
        "id": d["id"],
        "battery": round(d["battery_pct"]),   # OLD: deprecated, still served
        "battery_pct": d["battery_pct"],      # NEW: added during Expand phase
    }
```

#### Feature Negotiation and Capability Discovery

Instead of assuming versions, let peers advertise supported capabilities. This is essential in mixed fleets where robots and controllers upgrade independently.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Handshake:
    api_versions: tuple[int, ...]
    features: frozenset[str]

def negotiate(client: Handshake, server: Handshake) -> tuple[int, frozenset[str]]:
    common_versions = set(client.api_versions) & set(server.api_versions)
    if not common_versions:
        raise RuntimeError(
            f"no common API version; client={client.api_versions}, server={server.api_versions}"
        )
    return max(common_versions), client.features & server.features

client = Handshake((1, 2), frozenset({"streaming", "batch"}))
server = Handshake((2, 3), frozenset({"streaming", "compression"}))
print(negotiate(client, server))
```

**Output**

```plaintext
(2, frozenset({'streaming'}))
```

#### Adapters and Facades

Keep a single internal domain model and place version-specific adapters at the boundary (as in the routing example). This confines legacy code and lets old versions be removed by deleting one adapter.

#### Feature Flags and Preview Channels

Label new functionality with a **stability tier** so that consumers understand the commitment.

| Tier | Meaning | Compatibility Promise |
| --- | --- | --- |
| Internal | Not for external use | None |
| Alpha / Experimental | Early access | May change or vanish without notice |
| Beta / Preview | Feature-complete, feedback stage | Changes possible with notice |
| Stable / GA | Production-ready | Governed by the deprecation policy |
| Deprecated | Scheduled for removal | Supported until sunset date |

### Deprecation Policy Design

#### Lifecycle Stages

```mermaid
stateDiagram-v2
    [*] --> Preview
    Preview --> Stable: general availability
    Stable --> Deprecated: announcement, replacement available
    Deprecated --> Sunset: notice period elapsed
    Sunset --> Removed: endpoint returns 410 Gone
    Removed --> [*]
```

| Stage | Behavior | Producer Obligations |
| --- | --- | --- |
| Stable | Fully supported | Fixes, security patches, compatibility |
| Deprecated | Still functional; discouraged | Announce, document replacement, emit warnings, keep working |
| Sunset (grace period) | Final period before removal | Reminders, targeted outreach to remaining users |
| Removed | No longer available | Return a clear error (for example, `410 Gone`) with migration link |

#### Elements of a Written Policy

A deprecation policy should state, at minimum:

- **Scope:** which surfaces are covered (endpoints, fields, SDK methods, message types, CLI flags) and which tiers are exempt (alpha, internal).
- **Minimum notice period** by tier and change type. [Inference] Durations depend on consumer upgrade cadence; fleets with certification cycles usually warrant notice measured in many months to years, while cloud-only consumers may accept shorter windows.
- **Support window:** how many major versions or how many months are concurrently supported.
- **Communication channels:** changelog, mailing list, dashboard banners, direct email to affected accounts, documentation banners.
- **Migration support:** guides, code mods, compatibility shims, and a test sandbox.
- **Exceptions:** security vulnerabilities or legal requirements may justify shorter timelines; state this openly.
- **Extension process:** how customers can request more time.
- **Definition of breaking:** a public classification aligned with the table above.

#### Communicating Deprecation Programmatically

HTTP responses can carry machine-readable signals. The `Deprecation` and `Sunset` response headers are defined by IETF specifications (RFC 9745 and RFC 8594 respectively); check current specifications for the exact value syntax before implementing.

```plaintext
HTTP/1.1 200 OK
Deprecation: @1788220800
Sunset: Wed, 01 Sep 2027 00:00:00 GMT
Link: <https://docs.example.com/migrate-v1-to-v2>; rel="deprecation"; type="text/html"
Link: <https://api.example.com/v2/robots>; rel="successor-version"
```

After removal:

```plaintext
HTTP/1.1 410 Gone
Content-Type: application/problem+json

{
  "type": "https://api.example.com/errors/version-removed",
  "title": "API version removed",
  "status": 410,
  "detail": "v1 was removed on 2027-09-01. Use v2.",
  "migration_guide": "https://docs.example.com/migrate-v1-to-v2"
}
```

#### Server-Side Middleware

```python
from datetime import datetime, timezone
from email.utils import format_datetime

DEPRECATED_VERSIONS = {
    "v1": {
        "sunset": datetime(2027, 9, 1, tzinfo=timezone.utc),
        "guide": "https://docs.example.com/migrate-v1-to-v2",
        "successor": "/v2",
    }
}

def add_deprecation_headers(version: str, headers: dict[str, str]) -> dict[str, str]:
    info = DEPRECATED_VERSIONS.get(version)
    if info is None:
        return headers
    headers["Sunset"] = format_datetime(info["sunset"], usegmt=True)
    headers["Link"] = (
        f'<{info["guide"]}>; rel="deprecation"; type="text/html", '
        f'<{info["successor"]}>; rel="successor-version"'
    )
    headers["Deprecation"] = "true"     # simple form; a date form may be preferable per current RFC
    return headers

print(add_deprecation_headers("v1", {}))
```

**Output**

```plaintext
{'Sunset': 'Wed, 01 Sep 2027 00:00:00 GMT', 'Link': '<https://docs.example.com/migrate-v1-to-v2>; rel="deprecation"; type="text/html", </v2>; rel="successor-version"', 'Deprecation': 'true'}
```

[Unverified] Whether a given gateway, proxy, or client library preserves or surfaces these headers depends on the product; verify in your deployment path.

#### Library and SDK Deprecation

In-process APIs should emit warnings that point at the caller and name the replacement and removal version.

```python
import functools
import warnings

def deprecated(*, since: str, remove_in: str, use_instead: str):
    def decorator(fn):
        @functools.wraps(fn)
        def wrapper(*args, **kwargs):
            warnings.warn(
                f"{fn.__name__}() is deprecated since {since} and will be removed in "
                f"{remove_in}. Use {use_instead} instead.",
                DeprecationWarning,
                stacklevel=2,          # attribute the warning to the caller
            )
            return fn(*args, **kwargs)
        return wrapper
    return decorator

def move_joint_rad(index: int, angle_rad: float) -> str:
    return f"joint {index} -> {angle_rad:.3f} rad"

@deprecated(since="3.2.0", remove_in="4.0.0", use_instead="move_joint_rad()")
def move_joint(index: int, angle_deg: float) -> str:
    import math
    return move_joint_rad(index, math.radians(angle_deg))

warnings.simplefilter("always", DeprecationWarning)
print(move_joint(1, 90.0))
```

**Output**

```plaintext
<caller>:<line>: DeprecationWarning: move_joint() is deprecated since 3.2.0 and will be removed in 4.0.0. Use move_joint_rad() instead.
joint 1 -> 1.571 rad
```

Note that Python ignores `DeprecationWarning` by default outside code triggered directly in `__main__` and test runners, so libraries should document deprecations in changelogs as well, and consumers should enable warnings in continuous integration (for example, `python -W error::DeprecationWarning` or the equivalent test-runner option).

### Robotics and Automation Considerations

#### Mixed-Version Fleets

```mermaid
flowchart TD
    CLOUD[Fleet Cloud Service: supports API v2, v3]
    GW[Edge Gateway: translates v1 to v2]
    R1[Robot A: firmware speaks v1]
    R2[Robot B: firmware speaks v2]
    R3[Robot C: firmware speaks v3]
    R1 --> GW --> CLOUD
    R2 --> CLOUD
    R3 --> CLOUD
```

- Robots in the field commonly upgrade on the customer's schedule, so producers often support several contract versions at once.
- A **compatibility gateway** at the edge or cloud boundary can translate legacy protocols, limiting the number of versions the core must support.
- Fleet dashboards should report which robots use which API and firmware versions, so sunset decisions rely on measured usage.

#### Safety and Certification Constraints

- A change to timing, limits, units, or error semantics can invalidate a validated safety case even when signatures are unchanged. Treat such changes as breaking regardless of syntax.
- [Inference] Safety-relevant interfaces usually warrant longer support windows, stricter change review, and explicit re-validation steps in the migration guide.
- Never remove or reinterpret a safety-related message (for example, emergency stop) without a coordinated, tested migration path.

#### Real-Time and Bandwidth Constraints

- Binary formats (Protocol Buffers, CDR, fixed-layout messages) are compact but less forgiving than JSON; adopt explicit schema compatibility checks in CI.
- ROS 2 message definitions are compiled into packages, and type-description mechanisms may be used to detect mismatches between publishers and subscribers; distribution-specific behavior varies, so consult the documentation for the ROS 2 distribution in use.

#### Offline and Disconnected Operation

- Robots may reconnect after months offline. Servers should accept stale clients gracefully or return a clear "upgrade required" response, not fail silently.
- Provide a **minimum supported client version** mechanism and expose it through a discovery endpoint.

```python
MIN_SUPPORTED = (3, 0, 0)

def check_client_version(client_version: tuple[int, int, int]) -> dict | None:
    if client_version < MIN_SUPPORTED:
        return {
            "status": 426,   # Upgrade Required
            "detail": f"client {client_version} is below minimum {MIN_SUPPORTED}",
            "upgrade_url": "https://docs.example.com/upgrade",
        }
    return None

print(check_client_version((2, 9, 1)))
print(check_client_version((3, 1, 0)))
```

**Output**

```plaintext
{'status': 426, 'detail': 'client (2, 9, 1) is below minimum (3, 0, 0)', 'upgrade_url': 'https://docs.example.com/upgrade'}
None
```

### Detecting Breaking Changes Automatically

| Technique | Applies To | What It Detects |
| --- | --- | --- |
| OpenAPI diff tools | REST APIs | Removed paths, changed types, newly required fields |
| Protobuf breaking-change linters | gRPC / messages | Renumbered or retyped fields, removed fields without `reserved` |
| Schema registry compatibility checks | Event streams | Incompatible schema evolution at publish time |
| Public-API snapshot tests | Libraries | Removed or changed public symbols and signatures |
| Contract tests (consumer-driven) | Service integrations | Provider changes that break real consumer expectations |
| Replay / golden-file tests | All | Behavioral differences against recorded traffic |

```python
import inspect

def public_api_snapshot(module) -> dict[str, str]:
    """Record public callables and their signatures for comparison across releases."""
    snap = {}
    for name, obj in vars(module).items():
        if name.startswith("_") or not callable(obj):
            continue
        try:
            snap[name] = str(inspect.signature(obj))
        except (TypeError, ValueError):
            snap[name] = "<unavailable>"
    return snap

def breaking_differences(old: dict[str, str], new: dict[str, str]) -> list[str]:
    problems = []
    for name, sig in old.items():
        if name not in new:
            problems.append(f"removed: {name}{sig}")
        elif new[name] != sig:
            problems.append(f"signature changed: {name}{sig} -> {new[name]}")
    return problems

old = {"move_to": "(pose, speed=0.25)", "stop": "()"}
new = {"move_to": "(pose, *, speed_m_s=0.25)"}
for p in breaking_differences(old, new):
    print(p)
```

**Output**

```plaintext
signature changed: move_to(pose, speed=0.25) -> (pose, *, speed_m_s=0.25)
removed: stop()
```

Note that a naive string comparison flags any signature change, including compatible additions; production tools apply compatibility rules per parameter kind.

### Migration Support

```mermaid
sequenceDiagram
    participant P as Producer
    participant C as Consumer
    P->>C: Announce deprecation + sunset date + migration guide
    P->>C: Runtime warnings and response headers begin
    C->>P: Test against new version in sandbox
    P->>P: Track per-consumer usage of deprecated surface
    P->>C: Targeted reminders to remaining users
    C->>P: Complete migration
    P->>P: Sunset date reached; remove deprecated surface
```

**Practices that reduce migration cost**

- Publish a side-by-side **migration guide** with before/after code and a mapping table.
- Provide **compatibility shims** or automated code modification scripts where feasible.
- Offer a **sandbox or simulator** targeting the new version so consumers can validate without hardware.
- Support **dual-run or shadow mode**, where the new version processes traffic in parallel and results are compared before cutover.
- Measure usage by version, endpoint, and consumer to identify who is still affected before removal.
- Use **brownouts** (short, scheduled, announced periods when a deprecated version returns errors) to surface hidden dependencies before permanent removal. [Inference] Brownouts should be avoided or heavily restricted for safety-critical consumers where an unexpected failure could have physical consequences.

### Example Deprecation Policy Template

```markdown
### Deprecation Policy (excerpt)

1. **Scope.** Applies to all Stable endpoints, message types, SDK symbols, and CLI commands. Alpha and Beta surfaces are excluded.
2. **Versioning.** The API uses integer major versions in the URL path (`/v1`, `/v2`). SDKs follow Semantic Versioning.
3. **Support.** At most two major API versions are supported concurrently.
4. **Notice.** A deprecated surface remains available for at least N months after announcement, where N is stated per surface in the changelog.
5. **Signals.** Deprecated surfaces emit `Deprecation` and `Sunset` headers (HTTP) or runtime warnings (SDK), and are marked in reference documentation.
6. **Migration.** Each deprecation ships with a migration guide and a replacement available at announcement time.
7. **Exceptions.** Security or legal emergencies may shorten timelines; affected users are notified directly.
8. **Removal.** Removed HTTP versions return `410 Gone` with a link to the migration guide.
```

The value of N is a policy decision; it should reflect consumer upgrade cadence and any certification requirements.

### Governance and Process

- **API review board or checklist:** every public-surface change is classified (compatible, deprecating, breaking) before merge.
- **CI gates:** automated breaking-change detection blocks merges that violate policy.
- **Changelog discipline:** entries categorized as Added, Changed, Deprecated, Removed, Fixed, and Security.
- **Version support matrix:** a public table mapping API versions, SDK versions, and firmware versions to support status and end-of-life dates.
- **Telemetry:** record which versions and deprecated features are in use, subject to privacy commitments and consent.
- **Ownership:** a named team owns each version's lifecycle, including the decision to sunset.

| Version | Status | Released | Deprecated | Sunset |
| --- | --- | --- | --- | --- |
| v1 | Deprecated | 2024-02 | 2026-09 | 2027-09 |
| v2 | Stable | 2026-03 | (none) | (none) |
| v3 | Preview | 2026-09 | (none) | (none) |

### Common Pitfalls

- **Versioning too eagerly:** creating a new major version for every change forces consumers to migrate constantly; prefer additive evolution and reserve major versions for real breaks.
- **Versioning too late:** shipping without any version identifier leaves no clean path for the first breaking change.
- **Silent behavior changes:** altered defaults, ordering, rounding, units, or timing without a version bump; treat observable behavior as part of the contract.
- **Announcement without signal:** documenting a deprecation only in a blog post while emitting no runtime or header warning, so affected users never notice.
- **Unbounded support:** maintaining many old versions indefinitely, multiplying testing and security burden; publish and honor end-of-life dates.
- **Removing without usage data:** deleting a surface with unknown remaining consumers, particularly fielded robots that rarely report in.
- **Strict enum and field handling on clients:** consumers that fail on unknown values convert harmless additive changes into outages; document and test the Tolerant Reader expectation.
- **Reusing identifiers:** reusing removed protobuf field numbers, endpoint paths, or enum values with new meaning corrupts old data.
- **Coupling SDK and API versions implicitly:** SDK MAJOR bumps and API version bumps are separate decisions; document the compatibility mapping.
- **Ignoring the certification impact:** treating a semantic change on a safety interface as a minor release.
- **Deprecating without a replacement:** announce only when a viable successor exists and is documented.

### Checklist

| Area | Question |
| --- | --- |
| Classification | Has each change been labeled compatible, deprecating, or breaking? |
| Identification | Is the contract version visible in requests, responses, logs, and telemetry? |
| Tolerance | Do consumers ignore unknown fields and handle unknown enum values? |
| Evolution | Can the change be done with expand-and-contract instead of a break? |
| Signals | Do deprecated surfaces emit machine-readable warnings and appear in docs? |
| Timeline | Are notice period, support window, and sunset date published? |
| Migration | Are guides, shims, and a sandbox available before announcement? |
| Fleet | Is mixed-version operation and offline reconnection handled? |
| Safety | Is any semantic change to safety-relevant behavior treated as breaking and re-validated? |
| Measurement | Is per-version and per-consumer usage tracked before removal? |
| Automation | Do CI checks detect breaking changes in specifications and public symbols? |

**Conclusion**

API versioning and deprecation policy convert the inevitable evolution of an interface into a predictable, low-risk process. Effective practice starts by classifying every change against the contract, prefers additive and expand-and-contract evolution over new major versions, and confines version differences to adapters at the boundary. A published deprecation policy with clear stages, machine-readable signals, migration support, and measured usage turns removal from a surprise into a scheduled event. In robotics and automation, the same discipline must also account for long-lived mixed-version fleets, offline devices, and safety validation, which justify longer notice periods, capability negotiation, compatibility gateways, and stricter treatment of any change that alters timing, units, limits, or safety semantics.

**Related Topics**

- Semantic Versioning and Calendar Versioning Specifications
- OpenAPI, Protocol Buffers, and AsyncAPI Compatibility Tooling
- Schema Registries and Event Schema Evolution
- Consumer-Driven Contract Testing
- Hyrum's Law and Interface Stability
- HTTP Deprecation and Sunset Headers (RFC 9745, RFC 8594)
- ROS 2 Interface Evolution and Message Type Hashing
- Over-the-Air (OTA) Firmware Update Strategies and Staged Rollouts
- Canary Releases, Blue-Green Deployment, and Shadow Traffic
- Safety Certification and Change Impact Analysis
- API Gateways and Protocol Translation