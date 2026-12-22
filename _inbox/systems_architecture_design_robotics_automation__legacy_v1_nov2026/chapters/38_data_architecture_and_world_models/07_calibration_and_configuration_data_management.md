## Calibration and Configuration Data Management


### Overview

**Calibration data** captures the measured, device-specific parameters that relate a robot's models to physical reality: camera intrinsics, hand-eye transforms, joint zero offsets, IMU biases, force/torque sensor gains, tool center point (TCP) offsets, and workcell frame registrations. **Configuration data** captures the chosen, human- or tool-authored parameters that shape behavior: speed limits, safety margins, controller gains, planner settings, zone definitions, mission parameters, feature flags, and network settings.

The two differ in origin but share management problems: both are small compared with sensor streams, yet they have outsized influence on behavior, and both must be versioned, validated, deployed, traced, and recoverable.

| Aspect | Calibration Data | Configuration Data |
| --- | --- | --- |
| **Origin** | Measured on a specific unit or installation | Chosen by engineers, integrators, or operators |
| **Scope** | Per device, per sensor, per workcell | Per fleet, site, robot model, mission, or role |
| **Change trigger** | Hardware change, drift, collision, transport, thermal or wear effects, periodic recalibration | Tuning, new features, new site, new product variant |
| **Validity** | Bound to physical state (a part swapped or bumped invalidates it) | Bound to software version and intent |
| **Quality metric** | Residual error, uncertainty, coverage of calibration poses | Schema validity, range checks, review and approval |
| **Failure mode** | Systematic bias (everything is consistently wrong) | Wrong or unsafe behavior, often immediately visible |
| **Typical editor** | Calibration tool or procedure | Engineer, operator UI, deployment pipeline |

**Key Points**

- A calibration is a **versioned, measured artifact with provenance and an uncertainty**, not a bare set of numbers. Treat it like a dataset, not like a setting.
- Configuration is **layered**: defaults, then robot model, site, robot instance, mission, and runtime overrides. The system should always be able to explain which layer supplied each effective value.
- Every recording and every decision log should reference the **exact calibration and configuration identifiers** (content hashes) in effect, so behavior can be reproduced and audited.
- Changes to values that affect motion, force, or safety need stronger controls (review, signing, approval, staged rollout) than cosmetic or diagnostic settings.
- Robots must **boot and operate safely offline** with the last known-good, validated data, and must refuse to run on missing, corrupt, or mismatched calibrations when the function depends on them.

### Calibration Taxonomy

| Category | Parameters | Typical Procedure | Typical Lifetime | Failure Consequence |
| --- | --- | --- | --- | --- |
| **Camera intrinsics** | Focal lengths $f_x, f_y$, principal point $c_x, c_y$, distortion coefficients | Checkerboard or ChArUco board imaging | Until lens/focus/sensor change | Pose error, measurement scale error |
| **Camera extrinsics (sensor mounting)** | 6-DoF transform sensor to robot frame | Target-based or targetless optimization | Until sensor is moved or bumped | Misregistered perception |
| **Hand-eye calibration** | Transform between camera and flange (eye-in-hand) or camera and base (eye-to-hand) | Collect robot poses and target poses, solve $AX = XB$ or $AX = YB$ | Until camera or tool remounted | Missed grasps |
| **Stereo / multi-camera rig** | Relative poses, shared intrinsics | Joint calibration | Until rig changes | Depth errors |
| **Lidar-to-camera / lidar-to-IMU** | Extrinsic transform, time offset | Target-based or motion-based | Until remounted | Fusion errors |
| **IMU** | Gyro/accelerometer bias, scale factor, axis misalignment, noise parameters | Static tumble test, Allan variance | Temperature- and time-dependent | Drift in state estimation |
| **Wheel odometry** | Wheel radius, track width, slip parameters | Straight-line and rotation tests | Tire wear, load | Odometry drift |
| **Joint calibration** | Encoder zero offsets, gear backlash, link length corrections | Reference poses, laser tracker, kinematic calibration | After joint service or collision | Absolute accuracy loss |
| **Dynamic parameters** | Link masses, inertias, friction | System identification trajectories | After payload or hardware change | Poor torque control, false collision detection |
| **Tool / TCP and payload** | TCP pose, payload mass and center of mass | Multi-pose touch-up, weighing | Per tool change | Path error, protective stops |
| **Force/torque sensor** | Bias (tare), scale matrix, gravity compensation | Zeroing in known poses | Frequently (thermal drift) | Force estimation error |
| **Workcell / fixture frames** | Poses of fixtures, conveyors, pallets in the robot base frame | Probing or vision registration | Whenever fixtures move | Collisions, missed picks |
| **Time offsets** | Sensor-to-controller latency or clock offset | Cross-correlation, hardware sync | Per hardware/firmware | Temporal misalignment |
| **Map and localization anchors** | Map origin, reference landmarks | Survey, mapping run | Environment changes | Localization errors |

### Mathematical Foundations

#### Camera model

The pinhole model projects a 3D point $\mathbf{X}_c = [X, Y, Z]^\top$ in the camera frame to pixel coordinates $(u, v)$ using the intrinsic matrix:

$$\mathbf{K} = \begin{bmatrix} f_x & s & c_x \\ 0 & f_y & c_y \\ 0 & 0 & 1 \end{bmatrix}, \qquad \begin{bmatrix} u \\ v \\ 1 \end{bmatrix} \sim \mathbf{K}\,\begin{bmatrix} x_d \\ y_d \\ 1 \end{bmatrix}$$

with normalized coordinates $x = X/Z$, $y = Y/Z$, $r^2 = x^2 + y^2$. The common radial-tangential distortion model is:

$$x_d = x(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + 2p_1 xy + p_2(r^2 + 2x^2)$$



$$y_d = y(1 + k_1 r^2 + k_2 r^4 + k_3 r^6) + p_1(r^2 + 2y^2) + 2p_2 xy$$

The calibration objective minimizes **reprojection error** over $N$ observed target points:

$$E = \sum_{i=1}^{N} \left\lVert \mathbf{u}_i - \pi\big(\mathbf{K}, \mathbf{d}, \mathbf{T}_i, \mathbf{X}_i\big) \right\rVert^2$$

where $\pi$ is the projection function, $\mathbf{d}$ the distortion parameters, and $\mathbf{T}_i$ the target pose in view $i$. The RMS reprojection error is $\sqrt{E/N}$. A low RMS value alone is insufficient evidence of a good calibration (see validation below), because overfitted or poorly conditioned solutions can also score low.

#### Rigid transforms and composition

Extrinsics are rigid transforms in $SE(3)$:

$$\mathbf{T}_{ab} = \begin{bmatrix} \mathbf{R}_{ab} & \mathbf{t}_{ab} \\ \mathbf{0}^\top & 1 \end{bmatrix}, \quad \mathbf{T}_{ab}^{-1} = \begin{bmatrix} \mathbf{R}_{ab}^\top & -\mathbf{R}_{ab}^\top \mathbf{t}_{ab} \\ \mathbf{0}^\top & 1 \end{bmatrix}, \quad \mathbf{T}_{ac} = \mathbf{T}_{ab}\mathbf{T}_{bc}$$

Naming convention: $\mathbf{T}_{ab}$ maps coordinates expressed in frame $b$ into frame $a$ (the pose of $b$ in $a$). Using one convention consistently, and recording it with the data, prevents inverted-transform bugs.

#### Hand-eye calibration

For an eye-in-hand setup, let $\mathbf{A}_k$ be the relative motion of the flange between two robot poses and $\mathbf{B}_k$ the corresponding relative motion of the camera observed from the target. The unknown flange-to-camera transform $\mathbf{X}$ satisfies:

$$\mathbf{A}_k \mathbf{X} = \mathbf{X} \mathbf{B}_k$$

Solutions (for example Tsai-Lenz, Park-Martin, Daniilidis) need at least two motions with non-parallel rotation axes. In practice, use many poses with diverse rotations. OpenCV provides `cv2.calibrateHandEye` implementing several of these.

#### Uncertainty and propagation

A calibration estimate $\hat{\boldsymbol{\theta}}$ from nonlinear least squares has approximate covariance:

$$\boldsymbol{\Sigma}_{\theta} \approx \sigma^2 \left(\mathbf{J}^\top \mathbf{J}\right)^{-1}$$

where $\mathbf{J}$ is the Jacobian of the residuals at the solution and $\sigma^2$ the residual variance. This is a first-order approximation, valid when the problem is well conditioned and the noise model is reasonable. First-order propagation through a function $\mathbf{g}(\boldsymbol{\theta})$ (for example, mapping a camera detection into the robot base frame) gives:

$$\boldsymbol{\Sigma}_{g} \approx \mathbf{G}\,\boldsymbol{\Sigma}_{\theta}\,\mathbf{G}^\top, \qquad \mathbf{G} = \frac{\partial \mathbf{g}}{\partial \boldsymbol{\theta}}$$

Storing $\boldsymbol{\Sigma}_{\theta}$ with the calibration lets downstream estimators and safety margins account for calibration error instead of assuming perfect values.

#### Observability and conditioning

A calibration is only as good as the data diversity. A poorly conditioned $\mathbf{J}^\top\mathbf{J}$ signals parameters the data cannot distinguish (for example, focal length versus distance when the target is always at one depth). A practical check is the condition number:

$$\kappa(\mathbf{J}) = \frac{\sigma_{max}(\mathbf{J})}{\sigma_{min}(\mathbf{J})}$$

Large values indicate near-degeneracy. Acceptable thresholds depend on parametrization and scaling, so [Inference] choose them empirically per calibration type rather than relying on a universal number.

#### Drift and recalibration scheduling

If a parameter drifts approximately as a random walk with variance growth rate $q$, its uncertainty after time $\Delta t$ since calibration is:

$$\sigma^2(\Delta t) = \sigma_0^2 + q\,\Delta t$$

A recalibration is due when $\sigma(\Delta t)$ exceeds the tolerance $\sigma_{tol}$ set by the application:

$$\Delta t_{recal} = \frac{\sigma_{tol}^2 - \sigma_0^2}{q}$$

The random-walk model is a simplification. Thermal and mechanical effects are often non-stationary and event-driven (collisions), so combine scheduled recalibration with event triggers and online health checks.

**Key Points**

- Always store parameters together with convention metadata (frame naming, quaternion order, distortion model, units).
- Store an uncertainty estimate with each calibration whenever the solver provides one.
- A good fit residual does not prove accuracy. Validate on held-out data and with an independent physical measurement.

### Configuration Taxonomy

| Class | Examples | Change Frequency | Risk if Wrong |
| --- | --- | --- | --- |
| **Static build/deploy** | Hardware variant, enabled drivers, network topology | Per release/installation | Failure to start |
| **Robot-model defaults** | Kinematic limits, default controller gains | Per model revision | Poor performance |
| **Site/environment** | Zones, speed regions, maps, charging station poses | Per site change | Collisions, blocked routes |
| **Tuning** | PID gains, planner weights, filter noise parameters | Frequent during development | Instability, degraded behavior |
| **Mission/task parameters** | Pick locations, recipes, product dimensions | Per job | Wrong product handling |
| **Safety-related limits** | Speed and force limits, protective distances, safety zones | Rare, controlled | Injury, equipment damage |
| **Runtime flags** | Feature toggles, debug levels, rate limits | On demand | Behavior variance |
| **Secrets** | Credentials, tokens, keys | Rotation schedule | Security breach |

Separate these classes physically (different files, packages, or stores) so each can have its own review process, access rights, and rollout cadence. Never mix secrets with ordinary configuration.

### Reference Architecture

(svg_diagram) The following diagram shows how authored sources, validation, distribution, and runtime consumption fit together.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" role="img" aria-label="Calibration and Configuration Management Architecture (svg_diagram)">
<title>Calibration and Configuration Management Architecture (svg_diagram)</title>
<rect width="820" height="470" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Calibration and Configuration Management Architecture (svg_diagram)</text>
<rect x="15" y="50" width="240" height="250" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="135" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Sources</text>
<rect x="30" y="85" width="210" height="45" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="135" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Calibration tools and procedures</text>
<rect x="30" y="145" width="210" height="45" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="135" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Engineers: config in Git</text>
<rect x="30" y="205" width="210" height="45" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="135" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Operator UI and fleet console</text>
<rect x="30" y="260" width="210" height="30" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="135" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Factory and commissioning data</text>
<rect x="295" y="50" width="230" height="250" rx="10" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="410" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Control plane (cloud / site)</text>
<rect x="310" y="85" width="200" height="45" rx="6" fill="#ffffff" stroke="#f9a825" />
<text x="410" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Validation and approval gates</text>
<rect x="310" y="145" width="200" height="45" rx="6" fill="#ffffff" stroke="#f9a825" />
<text x="410" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Versioned artifact registry</text>
<rect x="310" y="205" width="200" height="45" rx="6" fill="#ffffff" stroke="#f9a825" />
<text x="410" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Signing and rollout manager</text>
<rect x="310" y="260" width="200" height="30" rx="6" fill="#ffffff" stroke="#f9a825" />
<text x="410" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Audit log and fleet inventory</text>
<rect x="565" y="50" width="240" height="250" rx="10" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="685" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot (edge)</text>
<rect x="580" y="85" width="210" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="685" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Config agent: verify, stage, swap</text>
<rect x="580" y="145" width="210" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="685" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Local store: active and last-good</text>
<rect x="580" y="205" width="210" height="45" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="685" y="232" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Runtime services and nodes</text>
<rect x="580" y="260" width="210" height="30" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="685" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Health checks and drift monitors</text>
<line x1="255" y1="175" x2="295" y2="175" stroke="#37474f" stroke-width="1.5" marker-end="url(#ccm)" />
<line x1="525" y1="175" x2="565" y2="175" stroke="#37474f" stroke-width="1.5" marker-end="url(#ccm)" />
<rect x="150" y="350" width="520" height="85" rx="10" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="410" y="378" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Run catalog and recordings reference calibration and config IDs (content hashes)</text>
<text x="410" y="400" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Enables reproducible replay, audit, and impact analysis</text>
<line x1="685" y1="300" x2="685" y2="325" stroke="#37474f" stroke-width="1.5" />
<line x1="685" y1="325" x2="410" y2="325" stroke="#37474f" stroke-width="1.5" />
<line x1="410" y1="325" x2="410" y2="350" stroke="#37474f" stroke-width="1.5" marker-end="url(#ccm)" />
</svg>

#### Lifecycle of a calibration artifact

```mermaid
stateDiagram-v2
    [*] --> Collecting: start procedure
    Collecting --> Computed: solver converges
    Computed --> Validating: residual and uncertainty checks
    Validating --> Rejected: fails thresholds
    Rejected --> Collecting: recollect data
    Validating --> Candidate: passes automated checks
    Candidate --> Approved: reviewer or policy sign-off
    Approved --> Active: deployed and verified on device
    Active --> Suspect: drift, collision, or health alarm
    Suspect --> Collecting: recalibrate
    Active --> Superseded: newer calibration activated
    Superseded --> Archived: retained for history and replay
    Archived --> [*]
```

### Calibration Artifact Design

A calibration should be a self-describing, immutable record. Recommended fields:

| Field | Purpose |
| --- | --- |
| `calibration_id` | Content hash (for example SHA-256 of canonical bytes) giving immutable identity |
| `kind` / `schema_version` | Type of calibration and the schema it follows |
| `device_id` | Serial number or stable identifier of the sensor or robot component |
| `parent_frame` / `child_frame` | Frame names for extrinsics, with the transform convention stated |
| `parameters` | The values, with units and model description |
| `covariance` | Parameter uncertainty (when available) |
| `quality` | RMS residual, number of observations, coverage metrics, held-out error |
| `procedure` | Tool name and version, solver settings, target specification |
| `performed_by` / `performed_at` | Operator or automation identity and UTC timestamp |
| `valid_from` / `valid_until` | Validity window or expiry policy |
| `valid_for` | Conditions: temperature range, hardware revision, firmware version, lens focus setting |
| `supersedes` | Identifier of the previous calibration |
| `raw_data_ref` | Pointer to the raw calibration images/poses so the result can be recomputed |
| `signature` | Cryptographic signature or checksum for integrity |

**Example**

```yaml
# calibration/camera_intrinsics/cam_front_SN84213.yaml
schema_version: "2.0.0"
kind: camera_intrinsics
calibration_id: "sha256:9f2c1ab7..."       # computed from canonical content, shown truncated
device:
  sensor_id: cam_front
  serial: "SN84213"
  hardware_rev: "B"
  firmware: "3.4.1"
model:
  projection: pinhole
  distortion: radial_tangential           # k1 k2 p1 p2 k3
  image_size_px: [1920, 1080]
parameters:
  fx_px: 1378.42
  fy_px: 1377.95
  cx_px: 962.17
  cy_px: 538.60
  distortion: [-0.2831, 0.0912, 0.0003, -0.0001, -0.0123]
uncertainty:
  parameter_std: [0.31, 0.30, 0.22, 0.20, 0.0011, 0.0009, 0.00003, 0.00003, 0.0006]
quality:
  rms_reprojection_px: 0.18
  num_views: 42
  holdout_rms_reprojection_px: 0.22
procedure:
  tool: "calib-suite 1.8.0"
  target: {type: charuco, squares: [9, 6], square_size_m: 0.040}
  raw_data: "s3://calib-raw/cam_front_SN84213/2026-10-12/"
provenance:
  performed_by: "tech.ana"
  performed_at: "2026-10-12T08:14:07Z"
  supersedes: "sha256:41d8e0c2..."
validity:
  valid_for: {temperature_c: [5, 45], focus: "locked"}
  recalibrate_after_days: 180
```

The identity should be computed over a **canonical serialization** (sorted keys, normalized number formatting, no comments or whitespace variants), so two semantically identical artifacts produce the same hash. Floating-point text formatting must be fixed (for example, a fixed number of significant digits) or the values stored in binary form.

### Configuration Layering and Resolution

Real deployments need the same software to run on many robots with different hardware, sites, and tasks. Layered configuration avoids copy-paste divergence:

```mermaid
flowchart TD
    D[Package defaults] --> M[Robot model layer]
    M --> V[Hardware variant layer]
    V --> S[Site layer]
    S --> R[Robot instance layer]
    R --> J[Mission or job layer]
    J --> O[Runtime override - temporary, expiring]
    O --> E[Effective configuration - validated, hashed, logged]
    CAL[Calibration artifacts for this robot] --> E
    SEC[Secrets store - injected separately] -.-> E
```

**Merge semantics** must be defined explicitly:

| Rule | Description |
| --- | --- |
| **Precedence** | Later (more specific) layers override earlier ones |
| **Scalars** | Replace |
| **Maps / objects** | Deep merge by key |
| **Lists** | Replace by default. Merge-by-ID only when elements have stable identifiers (for example zones keyed by `id`) |
| **Deletion** | An explicit marker (for example `null` with defined meaning) removes an inherited key |
| **Locks** | Some keys are marked non-overridable above a certain layer (safety limits) |

After merging, **validate the effective configuration** against the schema and cross-field constraints, then compute its hash and record it with the run. Provenance per key (which layer supplied it) is invaluable when diagnosing "why is this value 0.8?".

**Example**

```python
import copy
import hashlib
import json

LAYER_ORDER = ["defaults", "model", "site", "robot", "mission"]
LOCKED = {"safety.max_speed_mps"}        # may be lowered by layers, never raised above model limit


def deep_merge(base, over, path, prov, layer):
    out = copy.deepcopy(base)
    for k, v in over.items():
        p = f"{path}.{k}" if path else k
        if isinstance(v, dict) and isinstance(out.get(k), dict):
            out[k] = deep_merge(out[k], v, p, prov, layer)
        else:
            out[k] = copy.deepcopy(v)
            prov[p] = layer
    return out


def resolve(layers):
    eff, prov = {}, {}
    for name in LAYER_ORDER:
        if name in layers:
            eff = deep_merge(eff, layers[name], "", prov, name)
    return eff, prov


def get(d, dotted):
    for part in dotted.split("."):
        d = d[part]
    return d


def validate(eff, model_limits):
    errors = []
    if not (0 < get(eff, "safety.max_speed_mps") <= model_limits["max_speed_mps"]):
        errors.append("safety.max_speed_mps outside (0, model limit]")
    if get(eff, "safety.margin_m") < 0.2:
        errors.append("safety.margin_m below minimum 0.2")
    return errors


def canonical_hash(obj):
    blob = json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()
    return "sha256:" + hashlib.sha256(blob).hexdigest()[:16]


layers = {
    "defaults": {"safety": {"max_speed_mps": 1.0, "margin_m": 0.5}, "planner": {"horizon_s": 4.0}},
    "model":    {"safety": {"max_speed_mps": 1.5}},
    "site":     {"safety": {"margin_m": 0.4}, "planner": {"horizon_s": 6.0}},
    "robot":    {"planner": {"horizon_s": 5.0}},
}

eff, prov = resolve(layers)
errors = validate(eff, model_limits={"max_speed_mps": 1.5})
print("effective:", json.dumps(eff, sort_keys=True))
print("errors:", errors)
print("hash:", canonical_hash(eff))
for key in sorted(prov):
    print(f"  {key:<22} <- {prov[key]}")
```

**Output** (the hash is shown as a placeholder because its value depends on exact serialization)

```plaintext
effective: {"planner": {"horizon_s": 5.0}, "safety": {"margin_m": 0.4, "max_speed_mps": 1.5}}
errors: []
hash: sha256:<16 hex characters>
  planner.horizon_s      <- robot
  safety.margin_m        <- site
  safety.max_speed_mps   <- model
```

Design notes:

- The provenance map answers which layer set each key, which is the first question during incident analysis.
- The `LOCKED` set is illustrative. A production resolver should enforce lock rules, for example by rejecting site-layer attempts to raise a model-level safety limit.
- Hashing the effective configuration, not just the source files, captures what the robot actually ran.

### Storage and Distribution

#### Where artifacts live

| Location | Purpose | Notes |
| --- | --- | --- |
| **Git repository** | Authored configuration, schemas, calibration procedures, review history | Natural for text configuration with pull-request review. Avoid large binaries in plain Git (use Git LFS or an artifact store). |
| **Artifact registry / object store** | Immutable calibration artifacts, raw calibration datasets, signed bundles | Content-addressed, retention policy, access control |
| **Relational or document database** | Fleet inventory, assignment of artifacts to devices, approval state | Queryable relationships ("which robots use calibration X?") |
| **Robot local store** | Active and last-known-good copies, staged candidates | Must survive power loss and operate offline |
| **Device (sensor EEPROM / controller flash)** | Factory calibration stored on the hardware | Travels with the device, but may be hard to update or audit |
| **Secret manager / hardware security module** | Credentials, signing keys | Never in plain configuration |

#### Calibration stored on the device vs. in the fleet registry

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| **On the device** (EEPROM, flash) | Follows the hardware when swapped. Always matches the physical unit. | Limited size, harder auditing, vendor-defined formats |
| **In a central registry keyed by serial** | Full history, uniform formats, easy analytics | Needs a robust lookup and offline cache. Risk of mismatch if hardware is swapped without updating assignments |
| **Both, reconciled at boot** | Best of both: compare device serial and calibration device ID on startup | More engineering effort |

A frequent field failure is a **swapped sensor with a stale calibration**. Reconcile on boot: read the device serial, look up the assigned calibration, and refuse or warn when they disagree.

#### Distribution to robots

1. Build an **immutable bundle** containing the effective configuration inputs and calibration artifacts for a robot, with a manifest listing every file and hash.
2. **Sign** the bundle (for example with an asymmetric key whose public half is provisioned on the robot).
3. The robot's **configuration agent** downloads the bundle, verifies signature and hashes, and validates schema and cross-field constraints.
4. **Stage** it in an inactive slot, run pre-activation checks, then **atomically switch** to it at a safe moment (idle, parked, or between jobs).
5. **Health-check** after activation. If checks fail within a window, **roll back** automatically to the last-known-good bundle.
6. Report the active bundle ID to the fleet inventory.

```mermaid
sequenceDiagram
    participant A as Author or Tool
    participant G as Gates and Registry
    participant F as Fleet Manager
    participant R as Robot Config Agent
    participant N as Robot Runtime
    A->>G: submit artifact
    G->>G: schema, range, cross-field, semantic checks
    G-->>A: reject with report, or approve
    G->>F: publish signed bundle
    F->>R: notify new bundle available
    R->>G: download bundle
    R->>R: verify signature and hashes
    R->>R: stage in inactive slot, dry-run validation
    R->>N: activate when robot is idle
    N-->>R: health check result
    alt healthy
        R-->>F: report active bundle id
    else failed
        R->>R: roll back to last-known-good
        R-->>F: report rollback and reason
    end
```

**Example** (atomic activation by pointer swap)

```python
import os
import tempfile
from pathlib import Path

ROOT = Path("/var/robot/config")        # contains bundles/<id>/ and the 'active' symlink


def activate(bundle_id: str):
    target = ROOT / "bundles" / bundle_id
    if not target.is_dir():
        raise FileNotFoundError(target)
    link = ROOT / "active"
    previous = os.readlink(link) if link.is_symlink() else None

    tmp = Path(tempfile.mkdtemp(dir=ROOT)) / "link"
    os.symlink(target, tmp)
    os.replace(tmp, link)               # atomic rename over the old symlink on POSIX filesystems
    tmp.parent.rmdir()
    if previous:
        (ROOT / "last_good_candidate").write_text(previous)
    return previous


def rollback():
    prev = (ROOT / "last_good_candidate").read_text().strip()
    activate(Path(prev).name)
```

Design notes:

- A symlink swap makes activation atomic from the reader's perspective: a process either opens files via the old path or via the new one, never a half-written mixture. Processes that already loaded the old files need an explicit reload or restart signal.
- Ensure the filesystem and storage device honor the durability semantics you rely on (`fsync` the new bundle before the swap). Behavior varies across filesystems and flash media.
- Keep at least the active and one last-known-good bundle on the robot.

### Runtime Consumption

How components pick up configuration affects safety and predictability.

| Pattern | Description | Good For | Risk |
| --- | --- | --- | --- |
| **Load at startup only** | Read once, immutable for process lifetime | Safety-relevant limits, kinematics, calibrations | Needs restart to change |
| **Reload on signal / state change** | Reload at a defined safe point | Maps, zones, tuning between jobs | Must ensure consistent view |
| **Dynamic parameters** | Live updates through a parameter interface | Tuning, debug flags | Races, partial updates, invalid combinations |
| **Config service queried on demand** | Central lookup at runtime | Fleet-wide knobs | Depends on connectivity. Needs caching |

Guidance:

- Apply changes **transactionally**: validate the whole new set, then swap, rather than updating key by key. ROS 2 supports **parameter validation callbacks** (`add_on_set_parameters_callback`) that can reject a set of changes atomically.
- Prefer **immutable configuration objects** passed into components, replaced as a whole.
- Give each component a **config fingerprint** it publishes in diagnostics, so mismatches among nodes are visible.
- Publish static calibration transforms in the form the framework expects (for example, ROS `/tf_static` for extrinsics, `sensor_msgs/CameraInfo` for camera intrinsics), generated from the calibration artifact so there is one source of truth.

**Example** (ROS 2 parameter validation with atomic rejection)

```python
import rclpy
from rcl_interfaces.msg import SetParametersResult
from rclpy.node import Node


class SpeedLimiter(Node):
    def __init__(self):
        super().__init__("speed_limiter")
        self.declare_parameter("max_speed_mps", 1.0)
        self.declare_parameter("safety_margin_m", 0.5)
        self.add_on_set_parameters_callback(self._validate)

    def _validate(self, params):
        # The whole parameter set is accepted or rejected together.
        proposed = {p.name: p.value for p in params}
        speed = proposed.get("max_speed_mps", self.get_parameter("max_speed_mps").value)
        margin = proposed.get("safety_margin_m", self.get_parameter("safety_margin_m").value)
        if not (0.0 < speed <= 1.5):
            return SetParametersResult(successful=False, reason="max_speed_mps must be in (0, 1.5]")
        if margin < 0.2:
            return SetParametersResult(successful=False, reason="safety_margin_m must be >= 0.2")
        if speed > 1.0 and margin < 0.4:
            return SetParametersResult(successful=False, reason="speed above 1.0 requires margin >= 0.4")
        return SetParametersResult(successful=True)


def main():
    rclpy.init()
    rclpy.spin(SpeedLimiter())


if __name__ == "__main__":
    main()
```

The cross-field rule (`speed > 1.0` requires `margin >= 0.4`) shows why validation should consider relationships, not only individual ranges. Parameter callback behavior and semantics can differ across ROS 2 distributions, so verify against your version. Also note that a live-parameter path is itself a risk surface for safety-relevant values, so many teams make such parameters read-only at runtime.

### Validation and Quality Gates

Validation occurs in layers. Reject early and loudly.

| Gate | Checks | Examples |
| --- | --- | --- |
| **Syntax and schema** | Parses, required fields present, types correct | Unit-suffixed names, enum membership |
| **Range and plausibility** | Values within physical or policy limits | Focal length within lens specification, mass positive |
| **Cross-field consistency** | Relationships among values | Min below max, polygon closed and non-self-intersecting, image size matches sensor |
| **Numerical sanity** | Finite values, valid rotations, conditioning | Rotation matrix orthonormal ($\lVert\mathbf{R}^\top\mathbf{R}-\mathbf{I}\rVert < \epsilon$, $\det\mathbf{R}=+1$), quaternion unit norm, covariance symmetric positive semi-definite |
| **Change magnitude** | Difference from previous active value | Extrinsic shift beyond expected tolerance triggers review (likely collision or mistake) |
| **Quality metrics** | Calibration residuals and coverage | Held-out reprojection error below threshold, sufficient pose diversity |
| **Independent verification** | Physical test against a reference | Touch a known fixture point, measure a gauge block, compare with a laser tracker |
| **Compatibility** | Matches hardware revision, firmware, software version | Reject a calibration made for lens revision A on revision B |
| **Policy and approval** | Required sign-offs for the data class | Two-person review for safety limits |

#### Validating transforms

A transform stored as a $4\times4$ matrix should satisfy orthonormality and proper rotation. The tolerance $\epsilon$ is a design parameter.

**Example**

```python
import numpy as np


def validate_transform(T: np.ndarray, eps: float = 1e-6):
    problems = []
    if T.shape != (4, 4):
        return ["transform is not 4x4"]
    if not np.all(np.isfinite(T)):
        problems.append("non-finite entries")
        return problems
    R = T[:3, :3]
    if not np.allclose(T[3], [0, 0, 0, 1], atol=eps):
        problems.append("bottom row is not [0 0 0 1]")
    if np.linalg.norm(R.T @ R - np.eye(3)) > eps:
        problems.append("rotation block not orthonormal")
    if np.linalg.det(R) < 0:
        problems.append("rotation block is a reflection (det < 0)")
    return problems


def transform_delta(T_old: np.ndarray, T_new: np.ndarray):
    """Translation (m) and rotation (deg) between two calibrations of the same extrinsic."""
    D = np.linalg.inv(T_old) @ T_new
    trans = float(np.linalg.norm(D[:3, 3]))
    cos_theta = np.clip((np.trace(D[:3, :3]) - 1.0) / 2.0, -1.0, 1.0)
    return trans, float(np.degrees(np.arccos(cos_theta)))


T_old = np.eye(4); T_old[:3, 3] = [0.10, 0.00, 0.50]
Rz = np.array([[np.cos(np.radians(2)), -np.sin(np.radians(2)), 0],
               [np.sin(np.radians(2)),  np.cos(np.radians(2)), 0],
               [0, 0, 1]])
T_new = np.eye(4); T_new[:3, :3] = Rz; T_new[:3, 3] = [0.11, 0.00, 0.50]

print("problems:", validate_transform(T_new))
trans, rot = transform_delta(T_old, T_new)
print(f"delta: {trans * 1000:.1f} mm, {rot:.2f} deg")
```

**Output**

```plaintext
problems: []
delta: 10.0 mm, 2.00 deg
```

A policy might flag any delta above, for example, 5 mm or 1 degree for manual review. Those thresholds are application-specific and should be derived from the accuracy requirements of the task.

#### Validating a camera calibration with held-out data

Reprojection error on the data used for fitting understates true error. Use a **held-out** set of views and report both numbers. A large gap between training and held-out error indicates overfitting, an insufficient number of views, or a mismatched distortion model.

**Example** (OpenCV intrinsic calibration with a train/test split)

```python
import cv2
import numpy as np


def calibrate_and_validate(objpoints, imgpoints, image_size, holdout_fraction=0.2, seed=0):
    n = len(objpoints)
    rng = np.random.default_rng(seed)
    idx = rng.permutation(n)
    n_hold = max(1, int(n * holdout_fraction))
    hold, train = idx[:n_hold], idx[n_hold:]

    rms, K, dist, rvecs, tvecs = cv2.calibrateCamera(
        [objpoints[i] for i in train], [imgpoints[i] for i in train], image_size, None, None
    )

    # Held-out error: estimate each held-out view's pose with K and dist fixed, then reproject.
    errs = []
    for i in hold:
        ok, rvec, tvec = cv2.solvePnP(objpoints[i], imgpoints[i], K, dist)
        if not ok:
            continue
        proj, _ = cv2.projectPoints(objpoints[i], rvec, tvec, K, dist)
        d = imgpoints[i].reshape(-1, 2) - proj.reshape(-1, 2)
        errs.append(np.sqrt(np.mean(np.sum(d * d, axis=1))))
    holdout_rms = float(np.mean(errs)) if errs else float("nan")
    return {"train_rms_px": float(rms), "holdout_rms_px": holdout_rms, "K": K, "dist": dist}
```

OpenCV's returned `rms` is the overall RMS reprojection error from the optimization. The held-out computation above is a simple per-view estimate. The exact definitions differ slightly, so report them consistently and compare like with like.

**Key Points**

- Validate in layers: structure, range, relationships, numerics, change magnitude, quality, independent physical check.
- Compare each new calibration against the previous one. A large unexplained change is more likely a mistake or hardware event than a real improvement.
- Keep calibration thresholds and acceptance criteria in versioned configuration so they are auditable.

### Provenance, Traceability, and Reproducibility

Every recording, event, and decision should be traceable to the calibration and configuration in force.

| Record | Contents |
| --- | --- |
| **Run record** | `run_id`, robot ID, software build, effective-config hash, set of calibration IDs, map version, start/end times |
| **Recording metadata** | The same IDs embedded in the recording container's metadata (for example MCAP metadata records) so the file is interpretable alone |
| **Change log** | Who changed what, when, why, approval references, previous and new hashes |
| **Impact graph** | Mapping from artifact ID to runs, robots, and datasets that used it |

This enables queries such as:

- "Which runs used extrinsic calibration X?" (impact analysis after discovering a bad calibration)
- "What was the effective speed limit when this incident occurred?"
- "Which training datasets were captured with a camera calibration later found faulty?"

Provenance also supports **retroactive correction**. If a calibration is later improved, raw sensor data recorded under the old one can be reprocessed with the new calibration, provided the raw data and the old calibration reference were preserved.

**Example** (embedding references in a recording as metadata)

```python
import json
from mcap.writer import Writer

with open("run_0007.mcap", "wb") as f:
    w = Writer(f)
    w.start(profile="", library="example-recorder")
    w.add_metadata(
        name="provenance",
        data={
            "run_id": "run-2026-10-24-0007",
            "software_build": "git:3f9a1c2",
            "effective_config": "sha256:7be41d09...",
            "cal_cam_front_intrinsics": "sha256:9f2c1ab7...",
            "cal_cam_front_extrinsics": "sha256:c01d77aa...",
            "cal_imu": "sha256:22be90f1...",
            "map_version": "warehouse-b/v14",
        },
    )
    w.finish()
```

The `add_metadata` method stores string key-value pairs. Verify the exact API against the `mcap` library version you use.

### Versioning, Compatibility, and Change Management

Calibration and configuration schemas evolve (see schema versioning practices). In addition:

- **Never edit an artifact in place.** Create a new one that `supersedes` the old one.
- **Pin by hash in production.** Reference artifacts by content hash or immutable version, not by "latest".
- **Compatibility metadata**: record the software versions able to consume each schema version and the hardware revisions each calibration is valid for.
- **Migration functions** convert old calibration or config formats to current ones. They must be pure, tested against fixtures, and must not invent measurements. Unknown values stay explicit (null with documented meaning).
- **Environments**: keep development, staging, and production configuration sets distinct, with promotion by approval instead of copy-paste.

#### Change classes and controls

| Change Class | Examples | Minimum Controls |
| --- | --- | --- |
| **Low risk** | Log levels, UI preferences | Schema validation, audit log |
| **Operational** | Mission parameters, planner tuning | Validation, review or automated tests, staged rollout |
| **Motion/behavior-affecting** | Controller gains, speed profiles, extrinsics | Validation, simulation or bench test, review, canary rollout, rollback ready |
| **Safety-related** | Safety limits, protective zones, safety controller parameters | Two-person review, signed release, validation on the safety controller, documented verification, strict change record per applicable standards |
| **Security-sensitive** | Credentials, certificates | Secret manager, rotation, no storage in plain configuration or recordings |

Applicable standards, such as functional-safety standards for the robot type and jurisdiction (for example ISO 10218 and ISO 13849 for industrial settings), may impose specific change-control requirements on safety parameters. Consult them for classification rather than relying on generic practice.

### Operational Procedures

#### Triggers for recalibration

| Trigger | Response |
| --- | --- |
| **Scheduled interval** | Routine recalibration at an interval derived from the drift model |
| **Hardware event** | Collision, sensor swap, lens refocus, tool change, joint service |
| **Health alarm** | Online consistency check exceeds threshold |
| **Environmental change** | Large temperature shift, relocation, transport |
| **Quality degradation** | Task success rates or residual metrics trend downward |
| **Software or firmware update** | Updates that alter timing, sensor processing, or kinematic models |

#### Online health checks

Online checks detect drift between formal calibrations. Examples:

- **Reprojection consistency**: re-observe a fixed fiducial and compare detected pose against the stored expectation.
- **Cross-sensor agreement**: compare lidar and camera estimates of the same fixed structure.
- **Kinematic touch checks**: periodically touch a reference point and measure the offset.
- **IMU static bias check**: when stationary, compare gyro mean against stored bias within noise bounds.
- **Residual monitors**: track filter innovation statistics, whose sustained elevation may indicate miscalibration.

A statistically principled monitor uses the normalized innovation squared (NIS) of a state estimator. For an innovation $\boldsymbol{\nu}$ with covariance $\mathbf{S}$:

$$\epsilon_{\nu} = \boldsymbol{\nu}^\top \mathbf{S}^{-1} \boldsymbol{\nu}$$

Under a correct model, $\epsilon_\nu$ follows a $\chi^2$ distribution with degrees of freedom equal to the measurement dimension. A sustained excess suggests model or calibration errors. Many other causes (outliers, unmodeled dynamics) produce the same symptom, so treat it as a trigger for investigation, not a diagnosis.

**Example** (simple drift monitor)

```python
from collections import deque

class DriftMonitor:
    """Flags sustained excess of a normalized error against a threshold."""

    def __init__(self, window=200, threshold=3.0, fraction=0.3):
        self.buf = deque(maxlen=window)
        self.threshold = threshold      # per-sample normalized error considered suspicious
        self.fraction = fraction        # fraction of the window that must be suspicious

    def update(self, normalized_error: float) -> bool:
        self.buf.append(normalized_error > self.threshold)
        full = len(self.buf) == self.buf.maxlen
        return full and sum(self.buf) / len(self.buf) >= self.fraction


mon = DriftMonitor(window=10, threshold=3.0, fraction=0.3)
samples = [1, 1, 2, 1, 4, 5, 4, 1, 5, 4]       # normalized errors
flags = [mon.update(s) for s in samples]
print(flags[-1])
```

**Output**

```plaintext
True
```

Thresholds and window sizes here are placeholders and must be tuned on real data. The monitor's output should raise a `calibration.suspect` event and, when appropriate, restrict or pause tasks that depend on the suspect calibration.

#### Commissioning and replacement workflow

1. Record hardware serial numbers and assign them to the robot in the inventory.
2. Load factory calibration (device-stored or registry-supplied).
3. Run site-specific calibrations (extrinsics, workcell registration).
4. Run validation gates and independent physical verification.
5. Approve and activate, then snapshot the effective bundle as the **commissioning baseline**.
6. For a replacement part, repeat the relevant subset, archive the old artifacts, and update the inventory.

#### Failure handling at boot

| Condition | Recommended Behavior |
| --- | --- |
| Calibration missing | Disable functions that depend on it. Run only functions that do not. Raise a fault event. |
| Calibration corrupt (hash mismatch) | Do not use. Fall back to last-known-good if its hash verifies. |
| Serial number mismatch | Block dependent functions. Require operator confirmation or recalibration. |
| Calibration expired or out of validity conditions | Warn, restrict, or block per policy. |
| Configuration invalid | Refuse to start the affected component. Never apply a partially valid configuration. |
| Last-known-good also invalid | Enter a safe, non-moving state and request service. |

Silent fallbacks to nominal values (for example, "use the CAD pose of the camera") should be explicit, logged, and restricted. They can be acceptable for degraded, low-risk operation but are dangerous for precision or safety tasks.

### Tooling and Ecosystem

| Tool or Convention | Role | Notes |
| --- | --- | --- |
| **OpenCV** | Camera calibration, hand-eye (`calibrateHandEye`), PnP | Widely used. Check distortion model support (for example fisheye module) for your lens |
| **Kalibr** | Multi-camera, camera-IMU calibration, time offset estimation | Research-grade, widely used with ROS |
| **camera_calibration (ROS 2 package), `camera_info_manager`** | Intrinsic calibration workflow, `CameraInfo` publication | Available in the ROS ecosystem. Verify package availability for your distribution |
| **`robot_state_publisher` / URDF / `static_transform_publisher`** | Publishing static extrinsics via TF | Generate from calibration artifacts, not hand-edited copies |
| **MoveIt Setup Assistant / MoveIt Calibration** | Robot description and hand-eye calibration helpers | Tooling varies by version |
| **ROS 2 parameters and launch** | Runtime parameters, YAML parameter files, launch-time substitution | Validation callbacks and descriptors supported |
| **JSON Schema / Protobuf / Pydantic** | Schema validation of configuration | Combine with custom cross-field validators |
| **Hydra, OmegaConf** | Hierarchical config composition and overrides (Python) | Useful for experiment configuration |
| **Ansible, Salt, Nix, Balena, Mender, OSTree-based systems** | Device provisioning, immutable images, OTA updates | Choose by fleet size and OS strategy |
| **Git + code review, DVC, Git LFS** | Versioning text configuration and larger artifacts | Pair with an artifact store |
| **Vault / cloud secret managers / TPM or HSM** | Secrets and key storage | Keep outside normal configuration flow |
| **Feature-flag services** | Runtime toggles | Separate from calibration and safety parameters |

Specific package names, command-line options, and supported distributions change over time. Verify them against current documentation.

### Security and Integrity

**Threats**

- Tampered calibration or limits cause unsafe or incorrect behavior, or serve as an attack vector.
- Leaked credentials embedded in configuration or recordings.
- Rollback attacks (installing an old but validly signed bundle with known flaws).
- Unauthorized runtime parameter changes through exposed interfaces.

**Controls**

- **Sign bundles** and verify signatures on the robot before staging. Protect signing keys (HSM or managed key service).
- Include a **monotonic version or timestamp** in signed manifests and reject downgrades unless an authorized rollback is explicitly issued.
- Apply **least privilege**: separate roles for authoring, approving, deploying, and operating.
- **Authenticate and authorize** parameter-change interfaces. In ROS 2, SROS2 with DDS Security can restrict access to the parameter services and topics.
- Keep **secrets out of Git, bundles, logs, and recordings**. Inject them at runtime from a secret manager.
- Maintain a tamper-evident **audit log** of changes and deployments.
- Validate **all external configuration input** as untrusted: size limits, safe parsers (for example `yaml.safe_load`), schema validation before use.

### Testing

| Test | Purpose |
| --- | --- |
| **Schema and lint in CI** | Reject malformed or non-compliant artifacts at review time |
| **Golden configuration tests** | Resolve layered configuration for representative robots and compare against expected effective configuration |
| **Property-based tests** | Merge and resolution functions are deterministic and idempotent. Locked keys cannot be raised |
| **Simulation with perturbed calibrations** | Inject calibration errors of expected magnitude and verify task success and safety margins hold |
| **Calibration solver regression tests** | Solve recorded datasets and verify results stay within tolerance across tool versions |
| **Hardware-in-the-loop acceptance** | Physical verification against a reference after calibration or hardware change |
| **Fault injection** | Corrupt, remove, or mismatch artifacts at boot. Confirm fail-safe behavior |
| **Rollout rehearsal** | Staged deployment and rollback on test robots, including power loss during activation |
| **Round-trip and migration tests** | Old artifacts migrate to current schemas without information loss beyond documented gaps |

**Sensitivity analysis** is a useful design-time test. Perturb each calibration parameter by its estimated uncertainty and measure the effect on end-to-end task error:

$$\Delta e_j \approx \left\lVert \frac{\partial e}{\partial \theta_j} \right\rVert \sigma_{\theta_j}$$

Parameters with large $\Delta e_j$ deserve tighter calibration procedures, more frequent recalibration, and stronger validation. Those with negligible effect may not justify procedural cost.

### Common Patterns and Anti-Patterns

#### Recommended patterns

1. **Content-addressed, immutable artifacts** with `supersedes` links.
2. **Layered configuration** with explicit merge rules, locks, and per-key provenance.
3. **Single source of truth** for each value (generate TF, `CameraInfo`, and URDF fragments from calibration artifacts).
4. **Bundle, sign, stage, verify, swap, health-check, roll back.**
5. **Reference IDs in every run record and recording.**
6. **Store raw calibration data** so results can be recomputed.
7. **Validate in layers** and compare against the previous active value.
8. **Online health monitors** that raise suspect-calibration events.
9. **Fail closed** for calibration-dependent, motion-relevant functions.
10. **Separate classes** (calibration, tuning, safety limits, secrets) with different controls.

#### Anti-patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| **Hand-edited files on robots** | Untracked drift, irreproducible state | Deploy only signed bundles. Make robot filesystems read-only where feasible |
| **Calibration constants in source code** | Unit-specific data tied to builds, forks per robot | Externalize into artifacts keyed by device |
| **Overwriting the previous calibration** | No history, no rollback, no impact analysis | Immutable versions with `supersedes` |
| **"latest" in production** | Unreproducible, surprise changes | Pin by hash or immutable version |
| **No uncertainty stored** | Downstream cannot size margins | Persist covariance and quality metrics |
| **Trusting residual alone** | Overfitted calibrations pass | Held-out validation and physical verification |
| **Ignoring sensor swaps** | Stale calibration on new hardware | Serial reconciliation at boot |
| **Silent defaults for missing values** | Hidden unsafe behavior | Explicit failure or logged, restricted degraded mode |
| **Single giant config file** | No ownership boundaries, merge conflicts, uniform risk | Split by class and ownership |
| **Per-robot copy-paste forks** | Divergence, difficult fixes | Layering with overrides |
| **Live parameter edits on safety limits** | Unreviewed hazardous changes | Read-only at runtime, controlled release path |
| **Secrets in configuration or recordings** | Credential leakage | Secret manager, redaction |
| **Unit or frame ambiguity** | Silent magnitude or orientation errors | Unit-suffixed names, frame IDs, transform convention documented |
| **No rollback path** | Bad deployment strands the fleet | Last-known-good plus automatic rollback |
| **Mixing time bases in calibration records** | Ambiguous validity windows | UTC timestamps, documented clock domain |

### Design Checklist

1. Classify all data into calibration, configuration, safety limits, runtime flags, and secrets, and assign owners and change controls to each.
2. Define schemas with units, frames, conventions, and versions. Use canonical serialization and content hashes.
3. Make calibration artifacts self-describing: device identity, model, parameters, uncertainty, quality, procedure, provenance, validity conditions, raw data reference.
4. Define configuration layers, merge semantics, locked keys, and per-key provenance. Hash the effective configuration.
5. Build validation gates: schema, range, cross-field, numerical, change magnitude, quality, compatibility, approval.
6. Distribute through signed, immutable bundles with staged activation, health checks, and automatic rollback. Keep last-known-good on the robot.
7. Reconcile device serials and calibration assignments at boot. Define fail-safe behavior for missing, invalid, or mismatched data.
8. Record calibration and configuration identifiers in every run and recording. Maintain an impact graph.
9. Monitor calibration health online and define recalibration triggers (scheduled, event-driven, alarm-driven).
10. Secure the pipeline: signing, least privilege, anti-rollback, audit logging, secret isolation.
11. Test: golden configurations, solver regressions, perturbation simulations, fault injection, rollout rehearsal.
12. Keep safety-related parameter handling consistent with the applicable functional-safety standards and keep safety functions independent of non-safety-rated management infrastructure.

**Conclusion**

Calibration and configuration data are small in size but central in consequence. Calibrations tie software models to specific physical hardware, and configuration shapes what the system chooses to do with that hardware. Managing both well means treating them as versioned, validated, signed, and traceable artifacts rather than loose files: calibrations carry provenance, uncertainty, and validity conditions. Configuration is composed through explicit layers and verified as an effective whole. Both are deployed atomically with rollback, referenced from every recording, monitored for drift, and protected by controls proportionate to their risk. Tool names, package availability, API details, and standards requirements mentioned here vary by version, jurisdiction, and robot type, so confirm them against current documentation and applicable regulations before relying on them.

**Related Topics**

- Camera, lidar, and IMU calibration methods (Kalibr, target-based vs. targetless approaches)
- Hand-eye calibration and kinematic calibration with laser trackers
- Robot dynamics identification and payload estimation
- TF2, URDF, and static transform management in ROS 2
- ROS 2 parameters, launch files, and parameter validation
- Layered configuration frameworks (Hydra, OmegaConf) and policy-as-code validation
- Over-the-air update systems and immutable OS images for robot fleets
- Code signing, supply-chain security, and anti-rollback protection
- Schema versioning and registries for calibration and configuration artifacts
- Time synchronization and sensor time-offset calibration
- Online calibration and self-calibration techniques
- Uncertainty propagation and calibration-aware state estimation
- Functional safety change management for safety-related parameters
- Fleet inventory, digital twins, and as-built configuration records