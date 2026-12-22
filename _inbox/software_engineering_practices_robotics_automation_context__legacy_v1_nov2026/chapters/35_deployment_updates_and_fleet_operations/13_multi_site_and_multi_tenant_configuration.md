## Multi Site and Multi Tenant Configuration


### Overview

A **tenant** is an isolated customer, business unit, or organizational boundary that owns robots, data, users, and policies. A **site** is a physical location (a warehouse, hospital, factory floor, or farm) with its own network, maps, safety rules, and operating calendar. **Multi-tenant** and **multi-site** are independent axes:

- One tenant commonly operates many sites (a logistics customer with 12 warehouses).
- One site may host robots from several tenants (a shared fulfillment center or a hospital with multiple service vendors).
- One platform operator serves many tenants and must keep them isolated while operating a single codebase and release process.

Configuration is the mechanism that lets one software build behave correctly across all of these combinations. The engineering problem is to express that variation with four properties:

1. **Isolation.** One tenant cannot read, modify, or degrade another tenant's data, configuration, or fleet.
2. **Safety.** Site and tenant customization cannot weaken safety-critical limits set by the platform or by site safety authorities.
3. **Manageability.** The number of configuration artifacts grows with the number of *distinct decisions*, not with the number of robots.
4. **Operability.** Changes roll out progressively, are auditable, can be rolled back, and tolerate sites that are offline.

### Terminology and Domain Model

| Term | Definition |
| --- | --- |
| **Platform** | The operator-run control plane and shared services. |
| **Tenant** | An isolation and ownership boundary (customer or business unit). |
| **Site** | A physical deployment location belonging to exactly one tenant, with its own network, map set, and safety rules. |
| **Zone** | A spatial region inside a site with its own rules (speed-limited, pedestrian-heavy, restricted, charging area). |
| **Group (fleet)** | A logical set of robots within a site sharing role or hardware class (pickers, tuggers, cleaners). |
| **Robot** | An individual device with a unique cryptographic identity. |
| **Desired state** | The configuration and software version the control plane wants a robot to run. |
| **Reported state** | What the robot reports it is actually running and its health. |
| **Effective configuration** | The final merged configuration a specific robot applies after all layers are resolved. |
| **Bundle** | A signed, versioned, immutable package containing a resolved configuration (and optionally maps and models) for a scope. |
| **Control plane / data plane** | Control plane manages identity, configuration, and rollout. Data plane carries telemetry, logs, and commands. |

A simple ownership rule keeps the model consistent:

$$robot \in group \in site \in tenant \in platform$$

Every robot belongs to exactly one site at a time, and every site belongs to exactly one tenant. Shared-site scenarios are modeled as separate tenant-owned sites or "areas" that share a physical location plus a coordination interface, not as one site with two owners.

### Tenancy Models and Isolation Trade-offs

| Model | Description | Strengths | Weaknesses | Typical Fit |
| --- | --- | --- | --- | --- |
| **Silo** | Separate deployment (cluster, database, storage, sometimes cloud account) per tenant | Strongest isolation, per-tenant versions and regions, simple compliance story, no noisy neighbors | Highest cost and operational load, N deployments to patch | Regulated customers, large enterprise, air-gapped or on-prem |
| **Pool** | Shared infrastructure, tenant ID on every row, object, and message | Lowest cost, one deployment to operate, fast onboarding | Isolation depends on correctness of every code path, noisy neighbors, a bug can cause cross-tenant exposure | Many small tenants |
| **Bridge (hybrid)** | Shared control plane, with silo or dedicated cells for data stores, edge, or regions | Balances cost and isolation, lets large tenants graduate to dedicated cells | Two operational models to maintain | Most robotics platforms in practice [Inference: based on common SaaS patterns, varies by vendor] |
| **Cell-based** | Fixed-capacity independent "cells," each hosting a subset of tenants | Bounded blast radius, predictable scaling | Needs a cell router and tenant-placement logic | Large fleets with strict availability goals |

**Isolation layers.** Isolation is enforced in layers so that a failure in one layer does not expose data.

| Layer | Mechanism |
| --- | --- |
| Identity | Per-device certificates, tenant-scoped user tokens |
| Network | Per-site VPN or VLAN, network policies, per-tenant ingress |
| Messaging | Topic namespaces with broker ACLs |
| Compute | Namespaces, dedicated node pools, resource quotas |
| Data | Row-level security, per-tenant prefixes, per-tenant encryption keys |
| Configuration | Scoped config repositories and scoped signing |
| Observability | Tenant-labeled metrics and logs with access filtering |

**Cell-level blast radius.** If a defect or outage is confined to one cell among $K$ equal-sized cells, the fraction of the fleet affected is:

$$B = \frac{N_{affected}}{N_{total}} \approx \frac{1}{K}$$

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="100%" role="img" aria-labelledby="mt-title">
<title id="mt-title">Multi-Tenant, Multi-Site Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="900" height="440" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Multi-Tenant, Multi-Site Hierarchy (svg_diagram)</text>
<rect x="230" y="40" width="440" height="75" rx="8" fill="#faf5ff" stroke="#9333ea" stroke-width="2" />
<text x="450" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#581c87">Platform control plane</text>
<text x="450" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Identity and PKI | Fleet registry | Config service</text>
<text x="450" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Release channels | Policy engine | Metering</text>
<line x1="340" y1="115" x2="235" y2="158" stroke="#374151" stroke-width="2" marker-end="url(#mtarrow)" />
<line x1="560" y1="115" x2="665" y2="158" stroke="#374151" stroke-width="2" marker-end="url(#mtarrow)" />
<rect x="30" y="160" width="410" height="235" rx="8" fill="#eff6ff" stroke="#2563eb" stroke-width="2" stroke-dasharray="6 3" />
<text x="235" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Tenant A (isolation boundary)</text>
<rect x="45" y="195" width="185" height="190" rx="6" fill="#ffffff" stroke="#60a5fa" />
<text x="137" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Site A1</text>
<rect x="55" y="224" width="165" height="36" rx="4" fill="#fefce8" stroke="#eab308" />
<text x="137" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Site edge gateway</text>
<rect x="55" y="270" width="165" height="36" rx="4" fill="#f0fdf4" stroke="#4ade80" />
<text x="137" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Zones and groups</text>
<rect x="55" y="316" width="165" height="36" rx="4" fill="#ffffff" stroke="#9ca3af" />
<text x="137" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Robots with device certs</text>
<rect x="240" y="195" width="185" height="190" rx="6" fill="#ffffff" stroke="#60a5fa" />
<text x="332" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Site A2</text>
<rect x="250" y="224" width="165" height="36" rx="4" fill="#fefce8" stroke="#eab308" />
<text x="332" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Site edge gateway</text>
<rect x="250" y="270" width="165" height="36" rx="4" fill="#f0fdf4" stroke="#4ade80" />
<text x="332" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Zones and groups</text>
<rect x="250" y="316" width="165" height="36" rx="4" fill="#ffffff" stroke="#9ca3af" />
<text x="332" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Robots with device certs</text>
<rect x="460" y="160" width="410" height="235" rx="8" fill="#fff7ed" stroke="#ea580c" stroke-width="2" stroke-dasharray="6 3" />
<text x="665" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#7c2d12">Tenant B (isolation boundary)</text>
<rect x="475" y="195" width="185" height="190" rx="6" fill="#ffffff" stroke="#fb923c" />
<text x="567" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Site B1</text>
<rect x="485" y="224" width="165" height="36" rx="4" fill="#fefce8" stroke="#eab308" />
<text x="567" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Site edge gateway</text>
<rect x="485" y="270" width="165" height="36" rx="4" fill="#f0fdf4" stroke="#4ade80" />
<text x="567" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Zones and groups</text>
<rect x="485" y="316" width="165" height="36" rx="4" fill="#ffffff" stroke="#9ca3af" />
<text x="567" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Robots with device certs</text>
<rect x="670" y="195" width="185" height="190" rx="6" fill="#ffffff" stroke="#fb923c" />
<text x="762" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Site B2</text>
<rect x="680" y="224" width="165" height="36" rx="4" fill="#fefce8" stroke="#eab308" />
<text x="762" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Site edge gateway</text>
<rect x="680" y="270" width="165" height="36" rx="4" fill="#f0fdf4" stroke="#4ade80" />
<text x="762" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Zones and groups</text>
<rect x="680" y="316" width="165" height="36" rx="4" fill="#ffffff" stroke="#9ca3af" />
<text x="762" y="339" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Robots with device certs</text>
<text x="450" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Desired state and signed bundles flow down. Telemetry and reported state flow up. Sites keep operating if the WAN drops.</text>
</svg>

**Three-tier control topology.** Large deployments usually separate three tiers:

| Tier | Role | Failure Behavior |
| --- | --- | --- |
| **Global control plane** | Registry, identity, config authoring, release management, billing and metering | Sites and robots continue with last known good configuration |
| **Regional plane (optional)** | Data residency, regional ingest, regional cells | Isolated to region |
| **Site edge** | Local config cache, fleet manager, local MQTT broker, map server, local traffic management | Robots continue operating autonomously in the site |

**Config resolution pipeline:**

```mermaid
flowchart TD
    A[Authoring: layered files in version control] --> B[CI: lint and schema validation]
    B --> C[Policy checks: locks, safety bounds, tenant scope]
    C --> D[Resolver: merge layers per target robot]
    D --> E[Effective config plus provenance]
    E --> F[Package and sign bundle]
    F --> G[(Registry: desired state per robot)]
    G --> H[Site gateway cache]
    H --> I[Robot config agent]
    I --> J{Local validation and safe point}
    J -- pass --> K[Activate and report applied hash]
    J -- fail --> L[Reject and report error]
    K --> M{Health check window}
    M -- healthy --> N[Commit as last known good]
    M -- unhealthy --> O[Rollback to previous slot]
```

### Identity and Naming

**Principles**

- **Immutable IDs, mutable names.** Use opaque, stable identifiers (UUIDs or ULIDs) as primary keys and human-readable slugs for display. A site that is renamed or a robot that moves must not break references.
- **Hierarchical but not path-encoded.** Store `tenant_id`, `site_id`, `robot_id` as separate fields. Encoding them into a single string that must be parsed leads to injection and parsing bugs.
- **Device identity is per robot.** Each robot holds a private key (ideally in a TPM or secure element) and a certificate issued by a tenant-aware or platform CA. The certificate (or a registry lookup keyed by it) maps to `tenant_id`, `site_id`, and `robot_id`.
- **Identity binds to tenant, not to a site.** A robot transferred between sites of the same tenant keeps its identity, but its site assignment, config bundle, and maps change. Transfer between tenants is a **re-provisioning** event: revoke old credentials, wipe tenant data, and issue new identity.

**Identity formats**

| Principal | Typical Identity |
| --- | --- |
| Robot | X.509 client certificate or SPIFFE ID, for example `spiffe://platform.example/tenant/acme/site/wh-east-1/robot/amr-0042` |
| Service | Workload identity (SPIFFE/SPIRE or cloud-native equivalent) |
| Human operator | OIDC token with `tenant_id`, `site_ids`, and `role` claims |
| Platform staff | Separate identity realm with audited, time-boxed access |

A SPIFFE ID encodes tenant and site in a path, which is convenient for policy matching, but the registry remains the source of truth for membership. Treat the path as a hint that must agree with the registry.

### Data Model

The relational model must make cross-tenant references impossible by construction. **Composite foreign keys** that include `tenant_id` guarantee that a robot's site belongs to the same tenant as the robot.

```sql
CREATE TABLE tenants (
  tenant_id   uuid PRIMARY KEY,
  slug        text UNIQUE NOT NULL,
  display_name text NOT NULL,
  isolation   text NOT NULL CHECK (isolation IN ('pool','bridge','silo')),
  region      text NOT NULL,
  status      text NOT NULL DEFAULT 'active',
  created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE sites (
  tenant_id   uuid NOT NULL REFERENCES tenants(tenant_id),
  site_id     uuid NOT NULL,
  slug        text NOT NULL,
  timezone    text NOT NULL,            -- IANA name, e.g. 'Asia/Manila'
  geo_origin  geography(Point, 4326),   -- requires PostGIS; omit if unused
  PRIMARY KEY (tenant_id, site_id),
  UNIQUE (tenant_id, slug)
);

CREATE TABLE robots (
  tenant_id   uuid NOT NULL,
  robot_id    uuid NOT NULL,
  site_id     uuid NOT NULL,
  group_name  text,
  hw_model    text NOT NULL,
  cert_fingerprint text UNIQUE NOT NULL,
  PRIMARY KEY (tenant_id, robot_id),
  FOREIGN KEY (tenant_id, site_id) REFERENCES sites (tenant_id, site_id)
);

CREATE TABLE config_layers (
  tenant_id   uuid,                     -- NULL means platform-level layer
  scope       text NOT NULL CHECK (scope IN ('platform','tenant','site','zone','group','robot')),
  scope_id    text NOT NULL,
  version     bigint NOT NULL,
  body        jsonb NOT NULL,
  author      text NOT NULL,
  created_at  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (scope, scope_id, version)
);
```

**Row-level security (PostgreSQL)** as a defense-in-depth layer in a pooled model:

```sql
ALTER TABLE robots ENABLE ROW LEVEL SECURITY;
ALTER TABLE robots FORCE ROW LEVEL SECURITY;   -- apply to table owner too

CREATE POLICY tenant_isolation ON robots
  USING (tenant_id = current_setting('app.tenant_id')::uuid)
  WITH CHECK (tenant_id = current_setting('app.tenant_id')::uuid);
```

```python
# Set the tenant context per transaction so a pooled connection cannot leak it
with conn.transaction():
    conn.execute("SELECT set_config('app.tenant_id', %s, true)", (tenant_id,))
    rows = conn.execute("SELECT * FROM robots").fetchall()
```

The third argument `true` makes the setting transaction-local. Superusers and roles with the `BYPASSRLS` attribute ignore row-level security, so application roles must not have either. Application code should still filter by tenant explicitly, because RLS is a safety net and not a substitute.

### Layered Configuration

#### Layers and Precedence

Configuration is composed from layers ordered from most general to most specific. Later (more specific) layers override earlier ones unless a rule says otherwise.

| Order | Layer | Owner | Examples |
| --- | --- | --- | --- |
| 0 | **Platform defaults** | Platform engineering | Default speeds, timeouts, upload policy, feature defaults |
| 1 | **Hardware profile** | Platform engineering | Wheel radius, sensor extrinsics, motor limits per model |
| 2 | **Tenant** | Tenant admin plus platform | Branding, integrations, retention class, allowed features |
| 3 | **Site** | Site admin | Time zone, map set, Wi-Fi/LTE policy, shift calendar, local safety rules |
| 4 | **Zone** | Site safety officer | Zone speed caps, no-go areas, pedestrian zones |
| 5 | **Group** | Site operations | Role-specific behavior tree parameters, task priorities |
| 6 | **Robot** | Support or field engineers | Calibration offsets, temporary overrides with expiry |
| 7 | **Runtime override** | Operator, time-boxed | Maintenance mode, debug logging for 2 hours |

The effective configuration for robot $r$ is a fold of a merge operator over its applicable layers:

$$C_{eff}(r) = C_0 \oplus C_1 \oplus \dots \oplus C_n$$

where $\oplus$ applies override semantics with locks and constraints. The operator is associative for plain scalar and map overrides but **not commutative**, which is why order must be explicit and stable.

**Why layering scales.** A flat file per robot needs $R$ files. Layered configuration needs one file per distinct decision:

$$N_{layered} = 1 + T + S + Z + G + R_{ov}$$

with $T$ tenants, $S$ sites, $Z$ zones, $G$ groups, and $R_{ov}$ robots that carry genuine overrides. For 600 robots with $T=3$, $S=12$, $Z=60$, $G=20$, and $R_{ov}=15$, that is $1+3+12+60+20+15 = 111$ artifacts instead of 600, and each artifact has a clear owner.

#### Merge Semantics

Define merge behavior explicitly. Ambiguity here is a common source of production incidents.

| Value Type | Default Behavior | Notes |
| --- | --- | --- |
| Scalar | Override | Later layer wins |
| Map | Deep merge by key | Absent keys are inherited |
| List | **Replace** | Predictable. Element-wise merge is rarely what authors expect |
| List with explicit directive | Append or remove by key | Use keyed lists (`id` field) and named operations, not positional merges |
| `null` | Explicit unset (if schema allows) | Distinguish "unset" from "absent" |

#### Restrict-Only Parameters and Locks

Not every parameter should be freely overridable. Three classes keep customization from compromising safety:

1. **Free parameters.** Any layer may override within schema bounds (cosmetic text, report schedule).
2. **Restrict-only (tightening) parameters.** Lower layers may make the system *safer* but not looser. Maximum speed is the canonical example: a site safety officer may lower it, but no layer may raise it above the platform limit. The effective value is the minimum across layers:

$$v_{max}^{eff} = \min\left(v_{platform},\ v_{hardware},\ v_{tenant},\ v_{site},\ v_{zone}\right)$$

3. **Locked parameters.** A layer marks a path as locked, and any lower layer attempting to override it fails validation at authoring time.

Safety-critical parameters (protective field sizes, speed limits near humans, e-stop behavior) should be validated by the platform and by a safety-reviewed schema. Configuration is not a substitute for the functional safety process. Changes to safety-related parameters generally need review and documented approval under the applicable standards for the product and site [Inference: exact requirements depend on the robot type, jurisdiction, and certification scope].

#### Example Layer Files

```yaml
# layers/platform/defaults.yaml
values:
  navigation:
    max_speed_mps: 1.5
    goal_tolerance_m: 0.10
  safety:
    human_zone_speed_cap_mps: 0.5
    protective_field_scale: 1.0
  telemetry:
    heartbeat_interval_s: 5
    upload_policy_ref: policy/offload/v7
  features:
    remote_assist: false
    fleet_traffic_control: true
locks:
  - safety.protective_field_scale
```

```yaml
# layers/tenants/acme/tenant.yaml
values:
  telemetry:
    retention_class: standard-90d
  features:
    remote_assist: true
  integrations:
    wms:
      endpoint: https://wms.acme.example/api/v2
      auth_secret_ref: secret://acme/wms-client
```

```yaml
# layers/tenants/acme/sites/wh-east-1/site.yaml
values:
  site:
    timezone: Asia/Manila
    locale: en-PH
    units: metric
    map_set: maps/wh-east-1/rev-42
  network:
    allowed_uplinks: [dock, wifi]
    bulk_upload_window: "22:00-05:00"
  navigation:
    max_speed_mps: 1.2          # tightens platform default
```

```yaml
# layers/tenants/acme/sites/wh-east-1/zones/receiving.yaml
values:
  zone:
    id: receiving
    polygon_ref: maps/wh-east-1/rev-42/zones/receiving.geojson
  navigation:
    max_speed_mps: 0.8          # tightens further for a pedestrian-heavy area
  safety:
    human_zone_speed_cap_mps: 0.4
```

```yaml
# layers/tenants/acme/sites/wh-east-1/robots/amr-0042.yaml
values:
  calibration:
    lidar_yaw_offset_rad: 0.0031
overrides_expire_at: 2026-11-01T00:00:00Z     # robot-level overrides should expire
```

#### Resolver with Provenance and Lock Enforcement

The resolver emits both the effective configuration and the layer that supplied each value. Provenance is essential for debugging "why is this robot running at 0.8 m/s?"

```python
from __future__ import annotations
from copy import deepcopy
from typing import Any

LAYER_ORDER = ["platform", "hardware", "tenant", "site", "zone", "group", "robot"]
TIGHTEN_MIN = {"navigation.max_speed_mps", "safety.human_zone_speed_cap_mps"}

class LockViolation(Exception):
    pass

class TightenViolation(Exception):
    pass

def flatten(d: dict, prefix: str = ""):
    """Yield (dotted_path, leaf_value). Lists and empty maps are leaves."""
    for k, v in d.items():
        p = f"{prefix}.{k}" if prefix else k
        if isinstance(v, dict) and v:
            yield from flatten(v, p)
        else:
            yield p, v

def set_path(d: dict, path: str, value: Any) -> None:
    keys = path.split(".")
    for k in keys[:-1]:
        d = d.setdefault(k, {})
    d[keys[-1]] = value

def get_path(d: dict, path: str, default=None):
    for k in path.split("."):
        if not isinstance(d, dict) or k not in d:
            return default
        d = d[k]
    return d

def resolve(layers: dict[str, dict]) -> tuple[dict, dict]:
    """layers maps layer name -> {"values": {...}, "locks": [...]}.
    Returns (effective_config, provenance)."""
    effective: dict = {}
    provenance: dict[str, str] = {}
    locked_by: dict[str, str] = {}

    for name in LAYER_ORDER:
        layer = layers.get(name)
        if not layer:
            continue
        for path, value in flatten(layer.get("values", {})):
            if path in locked_by and locked_by[path] != name:
                raise LockViolation(f"{name} overrides {path}, locked by {locked_by[path]}")
            if path in TIGHTEN_MIN:
                current = get_path(effective, path)
                if current is not None and value > current:
                    raise TightenViolation(
                        f"{name} sets {path}={value}, looser than inherited {current}"
                    )
            set_path(effective, path, deepcopy(value))
            provenance[path] = name
        for path in layer.get("locks", []):
            locked_by.setdefault(path, name)

    return effective, provenance
```

This resolver assumes dotted-path keys without literal dots in key names. Production resolvers typically use a path representation that tolerates arbitrary keys.

**Schema validation.** Validate the effective configuration (not just each layer) against a JSON Schema owned by the platform. Bounds in the schema act as a final backstop independent of layer logic.

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "type": "object",
  "required": ["navigation", "safety", "site"],
  "properties": {
    "navigation": {
      "type": "object",
      "properties": {
        "max_speed_mps": {"type": "number", "exclusiveMinimum": 0, "maximum": 1.5},
        "goal_tolerance_m": {"type": "number", "minimum": 0.02, "maximum": 0.5}
      },
      "additionalProperties": false
    },
    "site": {
      "type": "object",
      "required": ["timezone", "map_set"],
      "properties": {
        "timezone": {"type": "string"},
        "map_set": {"type": "string", "pattern": "^maps/[a-z0-9-]+/rev-[0-9]+$"}
      }
    }
  }
}
```

```python
from jsonschema import Draft202012Validator

def validate_effective(config: dict, schema: dict) -> list[str]:
    v = Draft202012Validator(schema)
    return [f"{'.'.join(map(str, e.path))}: {e.message}" for e in v.iter_errors(config)]
```

**Configuration authoring tools.** Plain YAML with a resolver is sufficient to start. As complexity grows, teams adopt typed configuration languages (CUE, Jsonnet, Dhall) or template systems (Helm values, Kustomize overlays) for the *service* deployment side. A typed language catches whole classes of errors at build time but adds a learning curve.

#### Secrets Separation

Never place secrets in configuration layers. Reference them (`secret://acme/wms-client`) and resolve at the edge or on the device from a secrets manager or a per-tenant key store. Bundles then remain safe to cache at site gateways and to log.

### Configuration Distribution and Rollout

#### Desired-State Model

Robots (and site gateways) **pull** configuration instead of the control plane pushing into robots behind NAT and firewalls. The registry stores a *desired* bundle version per robot or per scope. The robot's agent reports the *applied* version and hash.

**Bundle manifest example:**

```json
{
  "schema": "robot-config-bundle/1",
  "bundle_version": "cfg-2026.10.06-0007",
  "scope": {
    "tenant_id": "8d1f0c2e-0000-4000-8000-000000000001",
    "site_id": "3b7a9e11-0000-4000-8000-000000000002",
    "robot_id": "c41d52aa-0000-4000-8000-000000000003"
  },
  "min_software_version": "2026.09.0",
  "layers": {
    "platform": 31, "hardware": 12, "tenant": 9,
    "site": 17, "zone": 4, "group": 6, "robot": 2
  },
  "effective_sha256": "<hex digest>",
  "not_before": "2026-10-06T22:00:00Z",
  "expires_at": "2026-12-06T00:00:00Z",
  "signature_alg": "ed25519"
}
```

**Rollout sequence:**

```mermaid
sequenceDiagram
    participant Op as Operator
    participant CS as Config service
    participant Reg as Fleet registry
    participant GW as Site gateway
    participant Ag as Robot config agent
    Op->>CS: Merge config change request
    CS->>CS: Resolve, validate, sign bundle
    CS->>Reg: Set desired version for ring 1
    Ag->>GW: Poll desired state
    GW->>CS: Fetch bundle on cache miss
    CS-->>GW: Signed bundle
    GW-->>Ag: Signed bundle
    Ag->>Ag: Verify signature, validate schema, stage in new slot
    Ag->>Ag: Wait for safe point (idle or docked)
    Ag->>Ag: Activate and start health window
    alt healthy
        Ag->>Reg: Report applied hash and healthy
        Reg->>CS: Gate passed, promote to next ring
    else unhealthy
        Ag->>Ag: Roll back to previous slot
        Ag->>Reg: Report failure and rollback
        Reg->>CS: Halt rollout and alert
    end
```

#### Config Agent Behavior

A robust agent follows these rules:

1. **Verify before use.** Check the signature against a trusted public key and the bundle's scope against the robot's own identity. A bundle scoped to another tenant or site must be rejected.
2. **Validate locally.** Run schema validation on the robot even if the server already did, because the device software version might not support every key.
3. **Stage, then switch atomically.** Write the new configuration into an inactive slot, then flip a symlink or pointer with an atomic rename.
4. **Apply at a safe point.** Do not reconfigure navigation parameters while the robot is carrying a load through a human zone. Safe points are idle, docked, or paused states.
5. **Health window and rollback.** Watch defined health signals for a bounded period. Revert on failure and report.
6. **Keep last known good.** Retain at least the previous slot and fall back to it when the new bundle fails to load after a reboot.
7. **Report always.** Applied hash, bundle version, validation errors, and rollback events go into telemetry.

```python
import json, os
from pathlib import Path
from cryptography.exceptions import InvalidSignature
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

ROOT = Path("/etc/robot/config")
SLOTS = ROOT / "slots"
CURRENT = ROOT / "current"        # symlink to the active slot directory

def verify(bundle: bytes, sig: bytes, pub: Ed25519PublicKey) -> bool:
    try:
        pub.verify(sig, bundle)
        return True
    except InvalidSignature:
        return False

def scope_matches(manifest: dict, identity: dict) -> bool:
    s = manifest["scope"]
    return (s["tenant_id"] == identity["tenant_id"]
            and s["site_id"] == identity["site_id"]
            and s["robot_id"] == identity["robot_id"])

def activate(slot: Path) -> Path | None:
    """Atomically repoint 'current' to slot. Returns previous target (for rollback)."""
    prev = Path(os.readlink(CURRENT)) if CURRENT.is_symlink() else None
    tmp = ROOT / "current.new"
    if tmp.is_symlink() or tmp.exists():
        tmp.unlink()
    tmp.symlink_to(slot)
    os.replace(tmp, CURRENT)      # atomic rename on POSIX
    return prev

def apply_bundle(manifest, effective, sig_ok, identity, validate, safe_point, healthy, reload_services):
    if not sig_ok or not scope_matches(manifest, identity):
        raise PermissionError("bundle rejected: signature or scope mismatch")
    errors = validate(effective)
    if errors:
        raise ValueError(f"schema errors: {errors}")

    slot = SLOTS / manifest["bundle_version"]
    slot.mkdir(parents=True, exist_ok=True)
    (slot / "effective.json").write_text(json.dumps(effective, sort_keys=True))
    os.sync()

    safe_point()                   # blocks until idle, docked, or paused
    prev = activate(slot)
    reload_services()
    if not healthy(window_s=120):
        if prev is not None:
            activate(prev)
            reload_services()
        raise RuntimeError("health check failed, rolled back")
```

#### Progressive Rollout Rings

Roll out configuration and software changes in **rings** so that a bad change affects a bounded fraction of the fleet.

| Ring | Scope | Gate to Advance |
| --- | --- | --- |
| 0 | Simulation and hardware-in-the-loop rigs | Automated test suite passes |
| 1 | Internal test site (platform-owned tenant) | Soak time and health checks pass |
| 2 | One low-risk site per participating tenant, small fraction of robots | Health SLOs and no safety alerts |
| 3 | Broader rollout, about 25% of the fleet | Error budget intact |
| 4 | Remaining fleet | Staged by tenant change windows |

For a 600-robot fleet, a 30-robot ring-2 rollout bounds blast radius to $B = 30/600 = 5\%$.

**Tenant-specific constraints on rollouts** often include:

- **Change freezes** (peak season, audits, inventory counts).
- **Maintenance windows** per site, expressed in the site's local time zone.
- **Version pinning** where a tenant stays on a validated release until it approves an upgrade.
- **Approval workflows** where the tenant admin must acknowledge changes touching their layer.

Rollout controllers should treat these as first-class gating conditions, not as manual checks.

### Software Versions and Release Channels

Configuration and software versions are coupled: a configuration key introduced in release $N$ must not be sent to a robot on release $N-1$ that treats unknown keys as errors or ignores them silently.

- **Release channels** (for example `stable`, `candidate`, `canary`) are assigned per tenant, per site, or per group. Assignment is itself configuration.
- **Version pinning** is explicit and expires. A pin without an end date becomes permanent drift.
- **Compatibility matrix.** Each bundle declares `min_software_version` (and ideally a maximum). The control plane refuses to assign incompatible bundles.
- **Expand-and-contract** schema changes. Add the new key (still accepting the old one), migrate layers, then remove the old key once no deployed version needs it.

```yaml
# release-policy.yaml
channels:
  stable:    {software: "2026.09.3", config_schema: 14}
  candidate: {software: "2026.10.1", config_schema: 15}
assignments:
  - match: {tenant: acme, site: wh-east-1}
    channel: candidate
  - match: {tenant: acme}
    channel: stable
    pin: {software: "2026.09.3", expires: 2026-12-15}
  - match: {tenant: "*"}
    channel: stable
change_windows:
  acme/wh-east-1:
    tz: Asia/Manila
    allow: ["Sat 22:00-Sun 05:00"]
    freezes:
      - {from: 2026-11-20, to: 2026-12-02}
```

### Site-Specific Concerns

Sites differ in more than parameter values. They differ in physical layout, infrastructure, and rules.

| Concern | What Varies | Configuration Approach |
| --- | --- | --- |
| **Maps and coordinate frames** | Floor plan, map revision, frame origin, geodetic reference for outdoor sites | Versioned **map set** references per site. Maps are artifacts with their own revision, validated against the site config. Frame names (`map`, `odom`) stay standard, origins differ by site |
| **Zones and rules** | Speed caps, no-go areas, one-way aisles, human zones | Zone layer with geometry references and parameter overrides. Geometry lives with the map revision |
| **Time** | Time zone, daylight saving rules, shift schedules, working calendars | Store IANA zone names and evaluate schedules on the site edge. Keep timestamps in UTC internally |
| **Locale and units** | Language, units, date formats for operator UIs and voice prompts | Site-level locale and units. Internal data stays in SI units |
| **Network** | Wi-Fi SSIDs, VLANs, uplink types, proxies, firewall allowlists, cellular plans | Site network profile applied by the edge and robot network agent. Proxy and CA bundle support is common in enterprise sites |
| **Integrations** | WMS, ERP, elevator, door, conveyor, and PLC interfaces | Per-site connector configuration with secret references. Adapters sit at the site edge |
| **Infrastructure assets** | Charging dock positions, elevator IDs, door controllers | Site inventory referenced by task planners |
| **Regulatory and safety** | Local rules, audit requirements, speed limits near people | Site safety layer with restricted override rights and change approvals |
| **Connectivity quality** | Dead zones, roaming behavior, WAN capacity | Offload and OTA policy per site (bandwidth budgets, windows) |

**Map and configuration coupling.** A site configuration should reference a **map set revision** by an immutable identifier, and the bundle should include a compatibility check between the map revision and the zone geometry it references. A zone polygon authored against `rev-41` and deployed alongside `rev-42` can place a speed-limited zone in the wrong place.

**Site autonomy.** A site must keep working when the WAN is down:

- Site edge caches the latest signed bundles, maps, and policy.
- Local fleet management and traffic control continue without the cloud.
- Command and telemetry buffer locally (store-and-forward) and replay on reconnect.
- Robots reject expired bundles only if policy says so. For availability, many deployments allow a grace period beyond `expires_at` rather than halting robots during a long outage [Inference: depends on risk tolerance and safety case].

### Messaging and Namespace Isolation

**Topic and namespace conventions** make isolation enforceable with broker ACLs and ROS 2 namespaces.

| Scope | Convention |
| --- | --- |
| MQTT topics | `fleet/{tenant_id}/{site_id}/{robot_id}/{class}/{stream}` |
| ROS 2 namespace | `/{site_slug}/{robot_slug}/...` on the robot, with bridging to cloud topics |
| Object storage | `tenants/{tenant_id}/sites/{site_id}/robots/{robot_id}/{date}/...` |
| Metrics labels | `tenant`, `site`, `group` (avoid `robot` as a label on high-cardinality series) |

**Broker ACL.** Each robot may publish only to its own subtree and read only its own command topics. Many brokers support substituting the client identifier or certificate field into ACL patterns. Mosquitto-style syntax:



```
# Per-robot pattern ACL: %c is the client id, which must equal the robot id
# (enforce this by deriving the client id from the verified certificate)
pattern write fleet/acme/wh-east-1/%c/telemetry/#
pattern write fleet/acme/wh-east-1/%c/events/#
pattern read  fleet/acme/wh-east-1/%c/commands/#
```

ACL syntax and certificate-to-identity mapping differ by broker (Mosquitto, EMQX, HiveMQ, cloud IoT services). In a pooled broker, the tenant and site segments should come from the authenticated identity and not from a client-chosen string.

**ROS 2 isolation.**

- `ROS_DOMAIN_ID` partitions DDS discovery, which helps reduce discovery traffic and accidental crosstalk on a shared LAN, but it is **not a security boundary**. Use **SROS2** (DDS Security) or transport-level controls where confidentiality or access control are required. Domain ID availability depends on the DDS implementation and OS port ranges.
- Namespaces keep multiple robots on the same site LAN from colliding on topic names. Relative topic names plus a per-robot namespace avoid hard-coded identifiers inside nodes.
- Do not bridge raw DDS across sites or tenants. Use a bridge, router, or WAN-friendly middleware at the site edge that applies tenant and site mapping and an allowlist of topics.

```bash
# Launch a robot's stack inside its namespace
ros2 launch robot_bringup bringup.launch.py \
  namespace:=wh_east_1/amr_0042 \
  config_bundle:=/etc/robot/config/current/effective.json
```

### Authentication and Authorization

#### Device Authentication

- **Mutual TLS** with per-device certificates for MQTT, HTTPS, and gRPC connections.
- **Short-lived certificates** (days to weeks) with automated renewal, or long-lived device keys that mint short-lived tokens. Both need a revocation or deny-list path for lost or compromised robots.
- **Hardware-backed keys** (TPM, secure element) prevent key extraction from a stolen robot.
- **Zero-touch provisioning.** A factory-installed bootstrap credential allows first contact. The platform then binds the device to a tenant and site and issues operational credentials.

#### Human and Service Authorization

Use **RBAC** for coarse roles and **ABAC** (attribute-based) for scope rules involving tenant, site, and resource attributes.

| Role | Typical Permissions |
| --- | --- |
| Tenant admin | Manage tenant users, tenant-layer config, view all tenant sites |
| Site admin | Manage site-layer config, zones, tasks, view site robots |
| Operator | View robots, issue tasks, run limited maintenance actions at assigned sites |
| Safety officer | Edit zone and safety layers (with approval workflow) |
| Read-only auditor | View configuration, logs, and audit trail |
| Platform support | Time-boxed, audited, tenant-approved access ("break-glass") |
| Service account | Narrow API scopes per integration |

A policy-engine example in Rego (Open Policy Agent):

```rego
package fleet.authz

import rego.v1

default allow := false

# Tenant and site scoping plus role-based action check
allow if {
    input.principal.tenant_id == input.resource.tenant_id
    input.resource.site_id in input.principal.site_ids
    input.action in data.roles[input.principal.role].actions
}

# Tenant admins act on any site in their own tenant
allow if {
    input.principal.role == "tenant_admin"
    input.principal.tenant_id == input.resource.tenant_id
    input.action in data.roles.tenant_admin.actions
}

# Safety-layer edits additionally require an approved change ticket
deny_reason := "safety change needs approval" if {
    input.resource.layer == "safety"
    not input.context.approval_id
}
```

Syntax and keyword defaults vary between OPA versions. Test policies with `opa test` and treat policy files as versioned, reviewed code.

**Cross-tenant ("confused deputy") defenses.** When a service acts on behalf of a user, it must propagate the *user's* tenant context and enforce it on every downstream call. A service-level credential that can read any tenant's data turns any single bug into a cross-tenant breach. Prefer per-request, tenant-scoped credentials or enforcement at the data layer.

### Data Isolation and Security

| Resource | Pooled Pattern | Siloed Pattern |
| --- | --- | --- |
| Relational data | `tenant_id` column with RLS and composite keys | Database or schema per tenant |
| Object storage | Key prefix per tenant with IAM policies and per-tenant keys | Bucket or account per tenant |
| Time-series | Tenant label plus query-layer enforcement | Separate database or workspace per tenant |
| Message broker | Topic ACLs per identity | Broker instance per tenant or site |
| Secrets | Per-tenant namespace in secrets manager | Separate vault per tenant |
| Encryption keys | Per-tenant data key under a platform master key | Customer-managed key (BYOK) per tenant |

**Per-tenant encryption keys** give two operational benefits. A key policy limits what a compromised service can decrypt, and destroying a tenant's key makes remaining ciphertext unrecoverable (**crypto-shredding**), which supports offboarding and deletion requirements. Backups and replicas must be covered by the same key hierarchy for crypto-shredding to hold.

**Residency and retention.** Tenant records include `region` and retention class. Ingest endpoints route by region, and lifecycle rules apply per tenant and per data class. Applicable obligations (privacy law, contractual residency, sector rules, audit frameworks such as SOC 2 or ISO 27001) depend on jurisdiction and contract. Consult compliance owners.

**Edge data.** Site gateways store tenant data (maps, logs, cached bundles). Encrypt the disks and scope gateway credentials to one site. Gateway compromise should not expose other sites.

### Kubernetes Isolation (Control Plane and Site Edge)

When the platform or a site edge runs on Kubernetes, use namespaces as the first tenant boundary and layer additional controls.

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: tenant-acme
  labels:
    tenant: acme
    pod-security.kubernetes.io/enforce: restricted
---
apiVersion: v1
kind: ResourceQuota
metadata:
  name: tenant-acme-quota
  namespace: tenant-acme
spec:
  hard:
    requests.cpu: "16"
    requests.memory: 64Gi
    limits.cpu: "32"
    limits.memory: 128Gi
    persistentvolumeclaims: "20"
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny
  namespace: tenant-acme
spec:
  podSelector: {}
  policyTypes: [Ingress, Egress]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-same-tenant
  namespace: tenant-acme
spec:
  podSelector: {}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels:
              tenant: acme
```

Additional controls depend on risk: dedicated node pools for sensitive tenants, per-namespace RBAC, admission policies (Kyverno, OPA Gatekeeper), and sandboxed runtimes. **Namespaces alone are a soft boundary.** Enforcement of NetworkPolicy requires a CNI plugin that supports it, and shared kernels mean container escapes cross tenants. Strongly adversarial multi-tenancy usually calls for cluster-per-tenant or stronger sandboxing.

### Resource Quotas and Fairness

Shared services need protection from **noisy neighbors**: one tenant's burst of telemetry or API calls must not starve others.

| Resource | Control |
| --- | --- |
| API calls | Per-tenant rate limits (token bucket) and concurrency caps |
| Ingest bandwidth | Per-tenant and per-site throttles at ingest and at the site gateway |
| Storage | Per-tenant quotas with soft and hard limits and alerts |
| Compute | Namespace quotas, priority classes, separate queues for batch work |
| Config pushes | Rate-limited rollouts per site to avoid simultaneous reconfiguration |
| Support and ops actions | Per-tenant queue limits for commands to robots |

**Weighted max-min fair share.** With total capacity $B_{total}$, tenant weights $w_t$, and demands $d_t$, the allocation each tenant receives is:

$$B_t = \min\left(d_t,\ \lambda \cdot w_t\right)$$

where $\lambda$ is chosen so that $\sum_t B_t = \min\left(B_{total}, \sum_t d_t\right)$. In words: tenants that demand less than their fair share get what they ask for, and the surplus is redistributed to others in proportion to weight.

**Example.** Capacity is 100 Mbit/s with weights $1:1:2$ and demands of 10, 80, and 80 Mbit/s. Initial shares are 25, 25, and 50. Tenant A needs only 10, freeing 15, which is split 1:2 between B and C, giving 5 and 10 more. Final allocation: A = 10, B = 30, C = 60 Mbit/s, which sums to 100.

**Token-bucket rate limiter per tenant** (rate $r$, burst $b$) guarantees at most $b + r \cdot t$ requests in any window of length $t$:

```python
import time
from collections import defaultdict

class TenantLimiter:
    def __init__(self, rate_per_s: float, burst: int):
        self.rate, self.burst = rate_per_s, burst
        self.tokens = defaultdict(lambda: float(burst))
        self.ts = defaultdict(time.monotonic)

    def allow(self, tenant_id: str, cost: int = 1) -> bool:
        now = time.monotonic()
        elapsed = now - self.ts[tenant_id]
        self.ts[tenant_id] = now
        self.tokens[tenant_id] = min(self.burst, self.tokens[tenant_id] + elapsed * self.rate)
        if self.tokens[tenant_id] >= cost:
            self.tokens[tenant_id] -= cost
            return True
        return False   # caller responds 429 with Retry-After
```

Production limiters are typically distributed (for example, Redis-backed) and apply quotas at multiple layers: edge, API gateway, and service.

### Feature Flags and Targeting

Feature flags let one build serve different tenants and sites while features roll out gradually.

- **Targeting dimensions:** tenant, site, group, hardware model, software version, robot ID, percentage bucket.
- **Evaluation location:** at the control plane (resolved into the bundle) for deterministic, auditable behavior, or locally from a signed ruleset for offline sites.
- **Flag hygiene:** every flag has an owner, an expiry, and a removal plan. Long-lived flags multiply the test matrix.
- **Entitlements versus flags.** An *entitlement* (the tenant purchased remote assist) differs from a *rollout flag* (remote assist v2 is enabled for 10% of sites). Keep them separate so that turning off a rollout does not remove a purchased capability.

```yaml
flags:
  remote_assist_v2:
    owner: teleop-team
    expires: 2027-01-31
    rules:
      - when: {tenant: acme, site: wh-east-1}
        value: true
      - when: {percentage_bucket_lt: 10, entitlement: remote_assist}
        value: true
    default: false
```

**Stable bucketing** hashes a stable key (`robot_id` or `site_id`) so that the same robot lands in the same bucket across evaluations:

$$bucket = \text{hash}(salt \,\Vert\, id) \bmod 100$$

### Observability, Audit, and Metering

#### Tenant-Aware Observability

- Label metrics, logs, and traces with `tenant_id` and `site_id`. Derive them from authenticated identity at ingest, not from client-supplied labels.
- **Control cardinality.** Series count grows with label combinations. With 40 metrics, 12 sites, and 5 status values there are 2,400 series. Adding a per-robot label for 600 robots yields $40 \times 600 \times 5 = 120{,}000$ series. Keep `robot_id` out of high-volume metrics and use logs or traces for per-robot detail.
- Provide **per-tenant dashboards** with enforced data scoping. A tenant must not be able to alter a query to see another tenant's series.
- Separate **platform health** (shared services) from **tenant health** (their fleet) so that incident communication can be tenant-specific.

| Metric | Purpose |
| --- | --- |
| `config_applied_version` by site | Detects drift and stuck rollouts |
| `config_apply_failures_total` by reason | Schema errors, signature failures, scope mismatches |
| `config_rollbacks_total` | Quality signal for config changes |
| `fleet_config_convergence_ratio` | Fraction of robots on desired version |
| `tenant_api_throttled_total` | Quota pressure and noisy neighbors |
| `site_edge_last_sync_age_seconds` | Detects partitioned or offline sites |

**Convergence ratio:**

$$\rho = \frac{N_{applied = desired}}{N_{online}}$$

Alert when $\rho$ stays below a threshold longer than the expected rollout time for a ring, and distinguish robots that are offline from robots that rejected the bundle.

#### Audit Logging

Every configuration change, access to tenant data by platform staff, rollout action, and credential issuance should produce an immutable, tenant-scoped audit record.

```json
{
  "ts": "2026-10-06T03:15:12Z",
  "actor": {"type": "user", "id": "u-1182", "tenant_id": "8d1f...0001", "role": "site_admin"},
  "action": "config.layer.update",
  "resource": {"scope": "zone", "scope_id": "receiving", "site_id": "3b7a...0002"},
  "change": {"path": "navigation.max_speed_mps", "old": 1.0, "new": 0.8},
  "approval_id": "chg-20931",
  "source_ip": "203.0.113.20",
  "request_id": "req-7f3a"
}
```

#### Metering and Cost Allocation

Usage records support billing, capacity planning, and cost attribution. Common meters include robot-hours online, ingested GB by data class, stored GB-months, API calls, and remote-assist minutes. Record usage by `tenant_id` and `site_id`, and make metering idempotent (deduplicate by event ID) because retries are common.

### Tenant and Site Lifecycle

**Tenant onboarding** is automated and idempotent, driven by infrastructure as code and a registry API.

1. Create the tenant record, region, isolation model, and quotas.
2. Provision identity: tenant realm or organization, admin user, and OIDC federation if required.
3. Provision data resources: storage prefixes or buckets, encryption keys, database schema or row policies, broker ACL templates.
4. Create the tenant configuration layer from a template and set release channel and entitlements.
5. Configure site gateways, certificates, and network allowlists per site.
6. Enroll robots using zero-touch provisioning, assign to sites and groups.
7. Run an acceptance suite (connectivity, config convergence, telemetry ingest, isolation checks).
8. Enable monitoring and alert routing for the tenant.

```mermaid
stateDiagram-v2
    [*] --> Requested
    Requested --> Provisioning: approved
    Provisioning --> Validating: resources created
    Validating --> Active: acceptance tests pass
    Validating --> Provisioning: fix and retry
    Active --> Suspended: billing or security hold
    Suspended --> Active: hold released
    Active --> Offboarding: contract ended
    Suspended --> Offboarding
    Offboarding --> Exported: data export delivered
    Exported --> Deleted: retention elapsed, keys destroyed
    Deleted --> [*]
```

**Site onboarding** adds map survey and import, zone and rule definition, network validation (RF survey, firewall allowlists), edge gateway install, site safety review, and a staged ramp from a few robots to the full fleet.

**Robot transfer.**

| Case | Steps |
| --- | --- |
| Same tenant, different site | Update registry assignment, issue site-appropriate bundle and maps, retain identity, record in audit log |
| Different tenant | Revoke credentials, wipe tenant data from the device (secure erase or crypto-erase), re-enroll as new tenant robot, record chain of custody |
| Decommission | Revoke certificates, remove from registry, wipe storage, update asset records |

**Offboarding** covers credential revocation, final data export in agreed formats, deletion according to retention and legal-hold rules, key destruction, removal of namespaces and network paths, and a deletion attestation.

### Multi-Region and Data Residency

- Register each tenant with a **home region**. Route ingest, storage, and processing there unless the contract says otherwise.
- Keep the global control plane limited to metadata that is allowed to leave the region (identifiers, versions, aggregate health). Payload data (imagery, maps, logs) stays regional.
- For failover, define whether replicas may leave the region. Cross-region replication can violate residency commitments.
- Place site edge services close to the site so robot latency does not depend on the distance to the cloud region.
- Expect different compliance, language, time-zone, and telecom constraints per region. Capture them in the site layer and in the regional platform configuration.

### Testing and Validation

#### Configuration Tests

| Test Type | What It Verifies |
| --- | --- |
| **Schema tests** | Every layer and every effective configuration validates against the schema |
| **Golden (snapshot) tests** | Resolved configuration for representative robots matches reviewed snapshots, so unintended changes show as diffs |
| **Property tests** | Restrict-only parameters never exceed platform limits across random layer combinations |
| **Lock tests** | Lower layers cannot override locked paths |
| **Compatibility tests** | Each bundle works with every software version in its declared range |
| **Simulation per site** | Site map, zones, and parameters run in simulation with representative traffic before rollout |
| **Rollback tests** | Faulty bundles trigger rollback and the robot recovers |

```python
# Property-style test: effective speed is never above any contributing layer
from hypothesis import given, strategies as st

speed = st.floats(min_value=0.1, max_value=1.5, allow_nan=False)

@given(p=speed, t=speed, s=speed, z=speed)
def test_effective_speed_is_min_when_tightening(p, t, s, z):
    layers = {"platform": {"values": {"navigation": {"max_speed_mps": p}}}}
    current = p
    for name, v in [("tenant", t), ("site", s), ("zone", z)]:
        layers[name] = {"values": {"navigation": {"max_speed_mps": min(v, current)}}}
        current = min(v, current)
    eff, _ = resolve(layers)
    assert eff["navigation"]["max_speed_mps"] == min(p, t, s, z)
```

#### Isolation Tests

Isolation must be tested adversarially and continuously, not only reviewed.

```python
import pytest, requests

def test_tenant_a_cannot_read_tenant_b_robot(api, token_a, robot_b_id):
    r = requests.get(f"{api}/v1/robots/{robot_b_id}",
                     headers={"Authorization": f"Bearer {token_a}"})
    assert r.status_code in (403, 404)       # 404 avoids confirming existence

def test_robot_cannot_publish_to_other_robot_topic(mqtt_client_a, topic_b):
    result = mqtt_client_a.publish(topic_b, b"x", qos=1)
    assert not broker_accepted(result)       # broker-specific assertion helper

def test_bundle_for_other_site_is_rejected(agent_a, bundle_for_site_b):
    with pytest.raises(PermissionError):
        agent_a.apply(bundle_for_site_b)
```

Also include: SQL tests that run application queries as a tenant role and confirm RLS filters rows, object-store tests that attempt cross-prefix reads with a scoped credential, and periodic **canary tenants** that continuously probe for leakage.

#### Operational Rehearsals

- Take a site offline for 24 hours and verify local operation and clean resync.
- Push a bad bundle to a test robot and verify rejection or rollback.
- Rotate a tenant's encryption key and a CA certificate in staging.
- Run an onboarding and an offboarding end to end, including deletion verification.
- Simulate loss of the global control plane and confirm sites continue autonomously.

### Common Pitfalls

- **Flat per-robot configuration.** Files multiply, owners are unclear, and a policy change means editing hundreds of files.
- **Ambiguous merge rules.** Lists merged positionally or "null" treated as absent cause silent misconfiguration. Define merge semantics once and test them.
- **Tenant or site IDs taken from client input.** Derive scope from authenticated identity. A client-supplied `tenant_id` in a payload is only a claim to be verified.
- **Missing tenant filter in one query.** Pooled models are only as safe as the weakest code path. Combine ORM-level scoping, RLS, and tests.
- **Shared service credentials with broad scope.** A single over-privileged token turns any bug into a cross-tenant incident.
- **Config and software drift.** Config keys sent to robots whose software cannot interpret them lead to partial behavior. Enforce compatibility checks.
- **Site overrides that loosen safety.** Without restrict-only and lock rules, a local change can quietly exceed platform limits.
- **Rolling out to all tenants at once.** A single bad change becomes a fleet-wide incident. Use rings and per-tenant windows.
- **Ignoring time zones.** Maintenance windows evaluated in UTC instead of site-local time start rollouts mid-shift.
- **Map and zone revision mismatch.** Zone geometry and map revisions need to be versioned together.
- **Per-robot overrides without expiry.** Temporary fixes become permanent configuration debt.
- **Secrets in configuration.** They leak into caches, logs, and repositories. Use references.
- **High-cardinality labels.** Per-robot labels on all metrics inflate cost and degrade query performance.
- **Assuming namespaces equal security.** Kubernetes namespaces and `ROS_DOMAIN_ID` are organizational partitions, not strong security boundaries.
- **No offline story.** Sites that depend on the cloud for every config read stop when the WAN fails.
- **Incomplete offboarding.** Orphaned credentials, backups, and replicas outlive the tenant relationship.

### Troubleshooting Matrix

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Robot behaves differently from peers at the same site | Robot-level override, different software version, stale bundle | Inspect provenance for the robot, compare applied hash and software versions |
| Bundle rejected by agent | Signature mismatch, scope mismatch, expired bundle, schema version unsupported | Check signing key rotation, bundle scope against robot identity, `min_software_version` |
| Rollout stalls at ring 2 | Robots not at safe points, site in change freeze, gateway cache stale, health gate failing | Check safe-point conditions, window and freeze calendars, gateway sync age, gate metrics |
| Config change blocked at authoring | Lock violation or tighten violation | Review the lock owner, request a change at the layer that owns the parameter |
| Tenant sees another tenant's resource | Missing scope filter, over-broad service credential, cache keyed without tenant | Treat as a security incident: contain, review query paths and cache keys, add regression test |
| Site shows "offline" but robots operate | WAN outage with healthy local edge | Check edge sync age, WAN link, certificate expiry, queued telemetry |
| Robot cannot connect after transfer | Old certificate, stale ACL, registry not updated | Verify registry assignment, certificate chain, broker ACL for new scope |
| Spikes of throttling for one tenant | Burst from fleet restart, misconfigured polling interval | Review rate-limit metrics, add jitter to agent polling, adjust quotas |
| Time-based rules fire at the wrong hour | Evaluating in UTC, missing DST handling | Use IANA time zones evaluated at the site, test around DST transitions |
| Metrics dashboards slow or costly | Per-robot labels on high-volume series | Drop `robot_id` from aggregate metrics, move detail to logs and traces |
| Stuck config convergence on a subset of robots | Robots running an old software version, bundle incompatible, robots offline | Segment by software version, check compatibility matrix, distinguish offline from rejecting |
| Cloud storage includes data after offboarding | Backups, replicas, or logs outside the deletion workflow | Enumerate all data stores per tenant, apply crypto-shredding and verify deletion |

**Key Points**

- Multi-site and multi-tenant are independent axes. Model the hierarchy as platform, tenant, site, zone, group, and robot, with immutable IDs and composite keys that make cross-tenant references impossible.
- Choose the tenancy model (silo, pool, bridge, cell-based) from isolation requirements, cost, and operational capacity. Enforce isolation in layers: identity, network, messaging, compute, data, configuration, and observability.
- Compose configuration from ordered layers with explicit merge semantics, provenance, locks, and restrict-only rules for safety parameters, and validate the effective result against a platform-owned schema.
- Distribute configuration as signed, versioned, scope-bound bundles that robots pull, validate, stage, apply at a safe point, health-check, and roll back automatically on failure.
- Roll out in rings with tenant-specific change windows, freezes, and version pins, and measure convergence and rollback rates.
- Treat site differences (maps, zones, time, network, integrations, autonomy) as first-class configuration with revision-coupled artifacts.
- Authenticate every device with a unique credential, derive tenant and site scope from verified identity, and authorize with RBAC plus ABAC policies backed by data-layer enforcement.
- Protect shared services with per-tenant quotas, weighted fair sharing, and rate limits, and keep observability tenant-aware with controlled cardinality.
- Automate tenant and site lifecycle (onboarding, transfer, offboarding), including crypto-shredding for deletion, and test isolation and rollback adversarially and continuously.
- Compliance, safety certification, and platform behavior (brokers, DDS implementations, Kubernetes CNIs, cloud services) vary by jurisdiction and product. Validate on the target environment.

**Conclusion**

Multi-site and multi-tenant configuration is the discipline of making one robotics platform behave correctly for many owners and many physical places without compromising isolation or safety. Layered, schema-validated configuration keeps variation manageable, while signed bundles, ring-based rollouts, and automatic rollback keep changes safe. Identity-derived scoping, defense-in-depth data isolation, quotas, and audited lifecycle processes keep tenants separated as the fleet grows. Treating configuration as versioned, tested, and auditable code, and giving every site the autonomy to operate through outages, turns a diverse deployment landscape into an operable system.

**Related Topics**

- Fleet registry design and device provisioning (zero-touch enrollment, PKI, and certificate rotation)
- Staged OTA update rollouts, canary analysis, and automated rollback criteria
- Device twin and shadow patterns for desired and reported state
- GitOps workflows for configuration repositories and policy as code
- SROS2 and DDS Security for access control in ROS 2 networks
- Typed configuration languages (CUE, Jsonnet, Dhall) and schema evolution strategies
- Site edge architecture: gateways, local control planes, and store-and-forward
- Map lifecycle management and map-revision compatibility
- Data residency, retention policies, and crypto-shredding strategies
- Cell-based architecture and blast-radius engineering for fleet platforms
- Usage metering, billing, and cost attribution for robot fleets
- Functional safety change management for configurable safety parameters