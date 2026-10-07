## Self-Configuring and Plug-and-Play Tool Recognition


### Overview and Definitions

**Tool recognition** is the process by which a robot cell determines *which* end-effector (or tool-side accessory) is attached. **Self-configuration** is the automatic adaptation of the robot, controller, safety system, and software to that tool without manual re-teaching or re-programming. **Plug-and-play (PnP)** combines both: physically attaching a tool results in a validated, ready-to-use configuration within seconds.

| Term | Meaning in this context |
| --- | --- |
| Tool identification | Reading a unique or class-level identity (serial number, type code, product ID) from the tool |
| Tool recognition | Establishing identity by any means: electronic ID, tag, vision, signature-based inference |
| Tool configuration | Applying parameters: TCP, payload (mass, center of mass, inertia), I/O mapping, force and speed limits, communication settings, safety configuration |
| Tool descriptor / datasheet | Machine-readable record of the tool's properties (for example IODD, URDF/xacro fragment, AAS submodel, vendor package) |
| Tool changer | Mechanical coupling (manual or automatic) with pneumatic, electrical, and signal pass-through |
| Tool presence | Binary detection that something is mounted and locked |
| Tool verification | Confirming that the identified tool matches what the program expects and that its state is healthy |
| Hot-swap | Changing tools without powering down or restarting the controller |
| Discovery | Finding a newly connected device on a bus or network |
| Registry | Lookup service that maps an identity to a descriptor |

**Key Points**

- Identification and configuration are distinct. A tool can be *identified* instantly but still be *unsafe to use* until its mass, TCP, and limits are applied and the safety configuration is validated.
- Reliable PnP rests on three layers: **identity** (who are you), **descriptor** (what are you), and **policy** (what am I allowed to do with you, here, now).
- Electronic identification is deterministic. Vision and signature-based recognition are probabilistic and should be treated as advisory unless combined with a deterministic check.
- Safety-relevant parameters (payload, TCP, force limits) must never be silently inherited from an unverified or fuzzy recognition result.
- Behavior of specific buses, controllers, and vendor stacks varies. Figures and timings below are typical ranges and must be verified against the target hardware and documentation.

### Why Plug-and-Play Matters

| Driver | Effect |
| --- | --- |
| High-mix, low-volume production | Frequent tool changes and short batch sizes make manual setup a dominant cost |
| Collaborative and mobile manipulation | Tools are swapped by non-expert operators or by the robot itself |
| Fleet deployment | Same program must run across cells with different tool serials and calibration states |
| Quality and traceability | Each cycle can be linked to the exact tool serial, calibration ID, and firmware |
| Error prevention | Wrong tool, wrong payload, or wrong TCP are common causes of crashes, dropped parts, and invalid process results |
| Modular end-effector ecosystems | Multi-vendor tools require standard interfaces and descriptors |

### Reference Architecture

(svg_diagram) of the end-to-end flow:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 280" width="100%" role="img" aria-label="Plug-and-play tool recognition and self-configuration flow">
<text x="500" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Plug-and-Play Tool Recognition and Self-Configuration (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="15" y="60" width="150" height="90" rx="8" />
<rect x="185" y="60" width="150" height="90" rx="8" />
<rect x="355" y="60" width="150" height="90" rx="8" />
<rect x="525" y="60" width="150" height="90" rx="8" />
<rect x="695" y="60" width="150" height="90" rx="8" />
<rect x="865" y="60" width="125" height="90" rx="8" />
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="middle">
<text x="90" y="90" font-weight="bold">1. Attach</text>
<text x="90" y="110">mechanical lock</text>
<text x="90" y="128">presence signal</text>
<text x="260" y="90" font-weight="bold">2. Identify</text>
<text x="260" y="110">ID chip, IO-Link,</text>
<text x="260" y="128">RFID, fieldbus</text>
<text x="430" y="90" font-weight="bold">3. Resolve</text>
<text x="430" y="110">registry lookup,</text>
<text x="430" y="128">descriptor fetch</text>
<text x="600" y="90" font-weight="bold">4. Validate</text>
<text x="600" y="110">signature, version,</text>
<text x="600" y="128">compatibility</text>
<text x="770" y="90" font-weight="bold">5. Configure</text>
<text x="770" y="110">TCP, payload, I/O,</text>
<text x="770" y="128">limits, safety</text>
<text x="927" y="90" font-weight="bold">6. Verify</text>
<text x="927" y="110">self-test,</text>
<text x="927" y="128">enable</text>
<text x="500" y="215" font-size="12">Policy engine: allowed tools per program, cell mode, operator role, and safety state gates steps 4 to 6</text>
<text x="500" y="240" font-size="12">Audit log: tool serial, descriptor version, parameters applied, operator, timestamp</text>
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" marker-end="url(#arrPnP)">
<line x1="165" y1="105" x2="183" y2="105" />
<line x1="335" y1="105" x2="353" y2="105" />
<line x1="505" y1="105" x2="523" y2="105" />
<line x1="675" y1="105" x2="693" y2="105" />
<line x1="845" y1="105" x2="863" y2="105" />
</g>
</svg>

```mermaid
stateDiagram-v2
    [*] --> NoTool
    NoTool --> Attached: presence and lock sensor true
    Attached --> Identifying: power-up tool interface
    Identifying --> Unknown: no ID or ID unreadable
    Identifying --> Resolving: ID read
    Resolving --> Unknown: descriptor not found
    Resolving --> Validating: descriptor fetched
    Validating --> Rejected: signature, version, or policy check fails
    Validating --> Configuring: checks pass
    Configuring --> SelfTest: parameters applied
    SelfTest --> Ready: self-test pass
    SelfTest --> Fault: self-test fail
    Ready --> NoTool: unlock and detach
    Unknown --> ManualSetup: operator confirms or enters data
    ManualSetup --> Validating
    Rejected --> NoTool: operator removes tool
    Fault --> NoTool: operator removes tool
```

### Tool Identification Technologies

| Technology | How it identifies | Typical read range / contact | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Electrical ID resistor / coded pins | Resistance value or pin pattern selects a class | Galvanic contact | Trivial, robust, no firmware | Few classes, no serial number, no state |
| 1-Wire / I2C / SPI EEPROM or ID chip | Reads stored ID and a small data block | Contact | Cheap, stores serial + parameters | Needs contact pins, limited memory, security must be added |
| IO-Link | Standardized device ID (vendor ID, device ID), serial, ISDU parameters, IODD description | Point-to-point cable | Rich identity, parameters, diagnostics, vendor-neutral descriptors | Requires IO-Link master; cable length up to 20 m |
| Fieldbus device identity (EtherCAT, PROFINET, CANopen, EtherNet/IP) | Identity object, device description files (ESI, GSD(ML), EDS) | Bus connection | Native to PLC ecosystems, standardized object dictionary | Hot-plug support depends on bus and master configuration |
| RFID / NFC (LF, HF, UHF) | Reads tag UID and user memory | Millimeters to centimeters (HF), up to meters (UHF) | Contactless, survives harsh environments, writable memory | Metal interference, reader placement, spoofing and cloning risk |
| Optical codes (QR, DataMatrix) | Camera or scanner decodes tag | Camera field of view | Cheap, human-readable backup | Needs line of sight, contamination, wear |
| Mechanical coding (keys, pin patterns, magnets and Hall sensors) | Physical pattern read by switches or sensors | Contact | Prevents mis-mating, no software needed | Limited number of codes |
| Tool-changer built-in identification (e.g., ID modules in changer plates) | Changer reports tool ID via integrated electronics | Integrated | Standardized with the mounting hardware | Vendor-specific |
| Vision-based recognition | Camera classifies the tool by appearance or fiducials | Camera field of view | No tool modification, flexible | Probabilistic, lighting-sensitive; best as a cross-check |
| Signature-based recognition | Infers tool from signals: mass, center of mass, current signature, F/T response, resonance | Via existing sensors | No added hardware | Ambiguity between similar tools; needs reference signatures |
| Network discovery (mDNS/DNS-SD, DHCP options, OPC UA discovery, LLDP) | Tool is an Ethernet node that announces itself | Network | Works for smart IP-based tools | Security depends on authentication; flat discovery can be spoofed |
| USB descriptors | Device class, vendor/product ID, serial | USB cable | Standard enumeration | Not industrial-grade in many cases; latency, hot-plug robustness |

**Key Points**

- **Combine a deterministic identity (ID chip, IO-Link, RFID, fieldbus identity) with an independent plausibility check** (for example measured mass vs. descriptor mass) to catch wrong or damaged tags.
- Class-level identity ("a parallel gripper of model X") is enough to load a driver; **instance-level identity** (serial number) is needed for calibration, wear counters, and traceability.
- Prefer identities that cannot be cloned trivially when security matters; plain RFID UIDs and unprotected EEPROM contents can be copied.

### IO-Link Based Identification

IO-Link (IEC 61131-9) provides a standard, vendor-neutral identity and parameter model, which makes it a strong candidate for plug-and-play tooling.

| Element | Role in plug-and-play |
| --- | --- |
| Vendor ID (16 bit) and Device ID (24 bit) | Class identity used to select the right IODD |
| Serial number (ISDU index 0x15 per the IO-Link spec) | Instance identity |
| Product name, hardware/firmware revision (ISDU) | Compatibility checks |
| IODD (XML) | Describes process data layout, parameters, units, menus, events |
| Data Storage | Master stores a copy of device parameters and automatically restores them to a replacement device of the same type |
| Process data validity | Flags whether process data are valid |
| Events | Error and warning notifications |
| Validation levels | Master can be configured for no check, type compatible (V1.0), or type identical (V1.1) device validation, with or without data storage handling |

[Verify ISDU index assignments, validation modes, and Data Storage behavior against the IO-Link interface and system specification version used by your master.]

**Behavior on tool swap.** When a device is replaced, the master compares the connected device's identity against the configured one. Depending on the validation setting, it either accepts a compatible device and, if Data Storage is enabled, downloads the stored parameter set, or it raises an error. This gives parameter-preserving hot-swap for like-for-like replacements, but a *different* tool type requires reconfiguration at the PLC or controller level.

### Descriptor Formats and Registries

The descriptor is what turns an identity into a usable configuration.

| Format / mechanism | Content | Notes |
| --- | --- | --- |
| IODD (IO-Link) | Device identity, process data, parameters, UI hints | XML, vendor-supplied |
| ESI / GSDML / EDS | Fieldbus device capabilities and object dictionaries | EtherCAT / PROFINET / EtherNet/IP |
| URDF / xacro | Kinematics, link masses, inertias, geometry | Common in ROS ecosystems |
| MoveIt / planning scene attachments | Collision geometry for attached tools | Needs consistent frame naming |
| OPC UA information models and companion specifications | Typed address space for tools, grippers, robotics | Resolve nodes by namespace URI |
| Asset Administration Shell (AAS) submodels | Nameplate, technical data, documentation, operational data | Industrial Digital Twin Association specifications; verify current metamodel version |
| Vendor tool packages / URCaps-style plugins | Driver, UI panels, TCP and payload presets | Controller-vendor specific |
| ISO 13399 / ECLASS | Standardized product data and classification, notably for cutting tools | Used in tool management systems |
| Custom JSON/YAML schema | Project-specific descriptor | Needs versioning and validation |

**Canonical tool descriptor (illustrative JSON Schema-conformant instance)**

```json
{
  "schema_version": "1.1.0",
  "descriptor_id": "acme.vg.200@2.4.1",
  "identity": {
    "vendor_id": 1234,
    "device_id": 560021,
    "model": "VG-200",
    "type": "vacuum_gripper",
    "firmware_min": "2.3.0",
    "firmware_max": "2.x"
  },
  "mechanical": {
    "mass_kg": 0.84,
    "com_m": [0.0, 0.0, 0.062],
    "inertia_kgm2": [[0.0011, 0, 0], [0, 0.0011, 0], [0, 0, 0.0004]],
    "tcp_m_rpy": [0.0, 0.0, 0.148, 0.0, 0.0, 0.0],
    "collision_geometry": "assets/vg200_collision.stl",
    "max_payload_kg": 2.5
  },
  "interfaces": {
    "protocol": "io-link",
    "process_data": [{"name": "vacuum_kpa", "bits": 16, "scale": 0.1, "unit": "kPa"}],
    "io_map": {"valve_on": "DO1", "part_present": "DI1"}
  },
  "limits": {"max_speed_mm_s": 800, "max_accel_mm_s2": 3000, "max_force_n": null},
  "safety": {"collaborative_approved": false, "notes": "risk assessment required for collaborative use"},
  "calibration": {"required": ["tcp_verify"], "interval_days": 90}
}
```

**Registry design**

| Option | Description | Trade-offs |
| --- | --- | --- |
| Embedded in the tool | Descriptor or key parameters stored in tool memory | Works offline; size-limited; harder to update |
| Local registry on controller / edge | Files or database keyed by vendor ID + device ID (+ firmware range) | Fast, offline-capable; requires distribution |
| Central registry (plant or cloud) | Authoritative database with versioning, signing, access control | Single source of truth; needs network, local cache required |
| Vendor-hosted catalog | Descriptors served by tool vendors | Convenient; trust and availability depend on vendor |

[Inference] A hybrid is common: a minimal identity in the tool, a signed descriptor cached locally, and a central registry as the authority. This keeps cells functional during an outage while allowing controlled updates.

```python
import json, hashlib
from dataclasses import dataclass
from typing import Optional

@dataclass(frozen=True)
class ToolId:
    vendor_id: int
    device_id: int
    serial: str
    firmware: str

class Registry:
    """Local cache keyed by (vendor_id, device_id); firmware range selects the descriptor."""
    def __init__(self, descriptors: list):
        self.by_key = {}
        for d in descriptors:
            k = (d["identity"]["vendor_id"], d["identity"]["device_id"])
            self.by_key.setdefault(k, []).append(d)

    @staticmethod
    def _ver(v: str):
        return tuple(int(x) if x.isdigit() else 10**6 for x in v.split("."))

    def resolve(self, tid: ToolId) -> Optional[dict]:
        for d in self.by_key.get((tid.vendor_id, tid.device_id), []):
            lo = self._ver(d["identity"]["firmware_min"])
            hi = d["identity"]["firmware_max"]
            hi_v = self._ver(hi.replace("x", "9999")) if "x" in hi else self._ver(hi)
            if lo <= self._ver(tid.firmware) <= hi_v:
                return d
        return None

def descriptor_digest(d: dict) -> str:
    """Stable hash for audit logging and change detection."""
    return hashlib.sha256(json.dumps(d, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
```

### Self-Configuration Process

#### Parameters to Configure

| Category | Parameters | Consequence if wrong |
| --- | --- | --- |
| Kinematic | TCP offset and orientation, tool frame name | Position errors, collisions, wrong orientation of process |
| Dynamic | Mass, center of mass, inertia | Poor tracking, false collision/protective stops, unsafe collaborative behavior |
| Geometric | Collision model, swept volume, reach envelope | Collisions, missed planning constraints |
| Electrical / I/O | Pin mapping, digital/analog scaling, voltage levels | Wrong actuation, damaged hardware |
| Communication | Protocol, address, baud rate, cycle time | No data or timeouts |
| Process | Force, speed, stroke, vacuum thresholds, dwell times | Dropped parts, damaged parts |
| Safety | Force/power limits, speed limits, safety I/O mapping, tool-specific safety functions | Hazards; invalid safety validation |
| Software | Driver, UI panel, program templates, skills | Missing functions |
| Health / lifecycle | Cycle counters, calibration date, wear limits | Undetected wear, traceability gaps |

#### Payload and Center-of-Mass Estimation

When no trusted descriptor exists, or to verify one, estimate inertial parameters from measured wrench data. With a force/torque sensor at the flange and the tool stationary in several orientations, the measured force and torque relate to mass $m$ and center of mass $\mathbf{c}$ (in the sensor frame) by:

$$\mathbf{f} = \mathbf{b}_f + m\,{}^{S}R_{W}\,\mathbf{g}_W, \qquad \boldsymbol{\tau} = \mathbf{b}_\tau + m\,\mathbf{c} \times \left({}^{S}R_{W}\,\mathbf{g}_W\right)$$

where $\mathbf{b}_f$, $\mathbf{b}_\tau$ are sensor biases, ${}^{S}R_{W}$ the rotation from world to sensor frame, and $\mathbf{g}_W$ gravity. Using several tool orientations and linear least squares yields $m$, $m\mathbf{c}$, and biases. Using the cross-product matrix $[\mathbf{v}]_\times$ where $\mathbf{c}\times\mathbf{v} = -[\mathbf{v}]_\times \mathbf{c}$:

$$\begin{bmatrix} \mathbf{f}_i \\ \boldsymbol{\tau}_i \end{bmatrix} = \begin{bmatrix} \mathbf{g}_i & 0 & I_3 & 0 \\ 0 & -[\mathbf{g}_i]_\times & 0 & I_3 \end{bmatrix} \begin{bmatrix} m \\ m\mathbf{c} \\ \mathbf{b}_f \\ \mathbf{b}_\tau \end{bmatrix}, \quad \mathbf{g}_i = {}^{S}R_{W,i}\,\mathbf{g}_W$$

Stack $N \ge 3$ well-separated orientations (more is better) and solve by least squares; check the residual and the condition number of the stacked matrix.

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2], v[1]], [v[2], 0, -v[0]], [-v[1], v[0], 0]])

def estimate_payload(wrenches, R_sw_list, g_w=np.array([0.0, 0.0, -9.81])):
    """wrenches: (N,6) static [fx,fy,fz,tx,ty,tz] in sensor frame (averaged over a stationary window)
    R_sw_list: (N,3,3) world-to-sensor rotations
    Returns mass, com (3,), bias (6,), residual RMS, condition number."""
    A_rows, y_rows = [], []
    for w, R in zip(wrenches, R_sw_list):
        g = R @ g_w
        top = np.hstack([g.reshape(3, 1), np.zeros((3, 3)), np.eye(3), np.zeros((3, 3))])
        bot = np.hstack([np.zeros((3, 1)), -skew(g), np.zeros((3, 3)), np.eye(3)])
        A_rows += [top, bot]
        y_rows += [w[:3], w[3:]]
    A = np.vstack(A_rows)                  # (6N, 10)
    y = np.concatenate(y_rows)             # (6N,)
    x, *_ = np.linalg.lstsq(A, y, rcond=None)
    m = x[0]
    com = x[1:4] / m if abs(m) > 1e-6 else np.full(3, np.nan)
    bias = x[4:10]
    res = y - A @ x
    return m, com, bias, float(np.sqrt(np.mean(res**2))), float(np.linalg.cond(A))
```

Full inertia-tensor identification additionally requires dynamic (accelerating) excitation trajectories; estimates from short or low-excitation motions are poorly conditioned [Inference: practical accuracy depends on sensor noise, excitation quality, and calibration of the F/T sensor itself].

#### TCP Calibration

If the descriptor's nominal TCP is not precise enough, refine it by measurement.

**Four-point (pivot) method.** Touch a fixed point from several orientations. For poses $({}^{B}R_i,\, {}^{B}\mathbf{p}_i)$ of the flange in the base frame and unknown tool offset $\mathbf{t}$ (in the flange frame) and fixed point $\mathbf{q}$ (in the base frame):

$${}^{B}R_i\,\mathbf{t} + {}^{B}\mathbf{p}_i = \mathbf{q}$$

Subtracting equations for different poses eliminates $\mathbf{q}$; solve $[{}^{B}R_i - {}^{B}R_j]\,\mathbf{t} = {}^{B}\mathbf{p}_j - {}^{B}\mathbf{p}_i$ by least squares over all pairs, or stack the full system with $\mathbf{q}$ as an additional unknown.

```python
import numpy as np

def pivot_calibration(R_list, p_list):
    """R_list: (N,3,3) flange orientations in base frame; p_list: (N,3) flange positions.
    Solves R_i t - q = -p_i for t (tool offset in flange frame) and q (pivot in base frame)."""
    A, b = [], []
    for R, p in zip(R_list, p_list):
        A.append(np.hstack([R, -np.eye(3)]))
        b.append(-np.asarray(p))
    A = np.vstack(A); b = np.concatenate(b)
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    t, q = x[:3], x[3:]
    res = A @ x - b
    return t, q, float(np.sqrt(np.mean(res**2)))
```

Other TCP methods include camera-based calibration, touch probes, laser trackers, and use of changer-repeatability tolerances. Reported residuals indicate precision of the *fit*, not necessarily absolute accuracy.

#### Applying Configuration Safely

Order matters. A recommended sequence at attach time:

1. Keep the robot in a **safe, stopped or reduced state** (protective stop or restricted mode) until configuration completes.
2. Read identity and presence; confirm mechanical lock.
3. Resolve and validate the descriptor.
4. Apply **safety-relevant** parameters through the controller's validated mechanism (for example a safety configuration checksum or confirmation step), not through an unrestricted write path.
5. Apply TCP, payload, and I/O mapping.
6. Run the self-test and plausibility checks.
7. Enable normal operation only after all checks pass.

**Key Points**

- Many collaborative and industrial controllers require **explicit validation** of safety parameters after change; a PnP system must route changes through that mechanism and cannot bypass it [verify with the controller vendor's safety manual].
- Applying the wrong payload can cause false protective stops or, worse, underestimated force and speed monitoring. Treat payload as safety-relevant.

### Validation and Plausibility Checks

| Check | Method | Detects |
| --- | --- | --- |
| Identity vs. expected | Compare ID with the one required by the program or work order | Wrong tool |
| Descriptor integrity | Verify digital signature and hash; check version and firmware range | Tampered or incompatible descriptor |
| Mass check | Compare measured static load (from joint torques or F/T) with descriptor mass within tolerance | Wrong tool, missing accessory, contamination, damaged tag |
| COM check | Compare measured center of mass with descriptor | Wrong orientation, missing part, wrong tool variant |
| Electrical check | Verify supply current, communication handshake, I/O loopback | Wiring or connector faults |
| Actuation self-test | Open/close, valve pulse, stroke measurement | Mechanical or pneumatic faults |
| Calibration validity | Check calibration date, TCP verification (touch or vision) | Stale calibration |
| Lock and coupling check | Lock sensors, air pressure, changer state | Incomplete mounting |
| Position cross-check | Vision verifies tool presence and gross orientation | Mismatch between electronic and visual identity |
| Environment / cell mode | Compare tool class against cell policy (collaborative vs. fenced) | Policy violations |

**Mass consistency test.** Let the measured mass be $\hat{m}$ with standard uncertainty $\sigma_m$ and the descriptor mass $m_0$. Accept if:

$$|\hat{m} - m_0| \le \max\left(k\,\sigma_m,\; \epsilon_{abs},\; \epsilon_{rel}\,m_0\right)$$

with coverage factor $k$ (for example 3) and tolerance floors $\epsilon_{abs}$, $\epsilon_{rel}$ that account for cabling, hoses, and manufacturing spread. Choose tolerances so that distinct tools in the library remain separable; if two tools have masses within the tolerance, mass alone cannot discriminate them.

```python
def validate_tool(measured, desc, k=3.0, eps_abs=0.03, eps_rel=0.05, com_tol_m=0.01):
    """measured: dict(mass, mass_sigma, com); desc: tool descriptor dict. Returns (ok, reasons)."""
    reasons = []
    m0 = desc["mechanical"]["mass_kg"]
    tol = max(k * measured["mass_sigma"], eps_abs, eps_rel * m0)
    if abs(measured["mass"] - m0) > tol:
        reasons.append(f"mass mismatch: measured {measured['mass']:.3f} kg vs {m0:.3f} kg (tol {tol:.3f})")
    c0 = desc["mechanical"]["com_m"]
    dc = sum((a - b) ** 2 for a, b in zip(measured["com"], c0)) ** 0.5
    if dc > com_tol_m:
        reasons.append(f"COM mismatch: {dc * 1000:.1f} mm")
    return (len(reasons) == 0), reasons
```

### Signature-Based and Learning-Based Recognition

When no electronic ID is available (legacy tools, third-party accessories, damaged tags), recognition can be inferred.

| Approach | Features | Classifier | Notes |
| --- | --- | --- | --- |
| Inertial signature | Static mass, COM, short excitation-motion response | Nearest neighbor, Gaussian likelihood | Works for distinct tools; ambiguous for similar ones |
| Electrical signature | Idle current, inrush profile, impedance, valve coil response | Template matching, small ML models | Sensitive to temperature and wear |
| Pneumatic signature | Pressure response to a test pulse, volume estimate | Regression, template matching | Useful for fluidic tools |
| Vision | Fiducials, shape, color, learned embeddings | Detector or classifier networks | Lighting and occlusion sensitive; use for cross-check |
| Multimodal fusion | Combination of the above | Bayesian fusion, ensemble | Higher confidence, more complex |

**Bayesian identification.** For tool classes $T_j$ and observed evidence $E$:

$$P(T_j \mid E) = \frac{P(E \mid T_j)\,P(T_j)}{\sum_k P(E \mid T_k)\,P(T_k)}$$

The prior $P(T_j)$ can come from the expected tool in the program or the tool-changer station. Assuming conditionally independent evidence sources (for example mass, vision, current signature), the likelihoods multiply:

$$P(E \mid T_j) = \prod_s P(e_s \mid T_j)$$

[Inference: the independence assumption is often only approximately valid and can overstate confidence when sources are correlated.]

```python
import numpy as np

def gaussian_loglik(x, mu, sigma):
    return -0.5 * ((x - mu) / sigma) ** 2 - np.log(sigma * np.sqrt(2 * np.pi))

def identify_tool(obs, library, prior=None, accept_p=0.99, margin=0.5):
    """obs: dict feature -> value. library: dict tool -> {feature: (mu, sigma)}.
    Returns (best_tool or None, posterior dict). Rejects if not confident."""
    tools = list(library)
    logp = np.array([np.log(prior[t]) if prior else 0.0 for t in tools], dtype=float)
    for i, t in enumerate(tools):
        for f, x in obs.items():
            if f in library[t]:
                mu, sg = library[t][f]
                logp[i] += gaussian_loglik(x, mu, sg)
    logp -= logp.max()
    post = np.exp(logp); post /= post.sum()
    order = np.argsort(post)[::-1]
    best, second = order[0], order[1] if len(order) > 1 else None
    confident = post[best] >= accept_p and (second is None or post[best] - post[second] >= margin)
    return (tools[best] if confident else None), dict(zip(tools, post.round(4)))
```

**Key Points**

- Always include an **"unknown tool"** outcome and a **reject option**. Forcing a decision among known classes can silently misconfigure the cell.
- Calibrate confidence on held-out data, since uncalibrated probabilities from neural classifiers are often overconfident.
- Use inferred recognition to *propose* a configuration that an operator or a deterministic check confirms, especially for safety-relevant parameters.
- Data for training these models should be collected across tool instances, wear states, temperatures, and mounting repeatability, not from one tool instance alone.

### Tool Changers and Hot-Swap Handling

| Concern | Practice |
| --- | --- |
| Mechanical lock verification | Redundant lock sensors; require both "locked" and "tool present" before configuring |
| Pass-through signals | Provide ID lines, power, communication, pneumatics and a defined sequencing of connect/disconnect |
| Power sequencing | Power the tool interface only after lock confirmation; remove power before unlock; avoid arcing at contacts |
| Hot-plug electrical protection | Inrush limiting, ESD protection, connector keying, contact debounce |
| Bus hot-plug | Use buses or masters that tolerate topology changes (for example IO-Link port masters per tool, or fieldbus modes that support hot-connect) [verify per bus and master] |
| Tool stand verification | Detect tool presence in the stand with sensors or RFID so the system knows which tools are parked where |
| Orphaned state | On unexpected detach during motion, trigger a safe stop and mark the tool state unknown |
| Sequence timing | Define timeouts for each state; avoid indefinite waits |

A minimal tool-change orchestration state machine:

```python
from enum import Enum, auto
import time

class S(Enum):
    NO_TOOL = auto(); ATTACHED = auto(); IDENTIFIED = auto(); VALIDATED = auto()
    CONFIGURED = auto(); READY = auto(); REJECTED = auto(); FAULT = auto()

class ToolManager:
    def __init__(self, io, registry, policy, timeout_s=5.0):
        self.io, self.reg, self.policy = io, registry, policy
        self.state, self.timeout = S.NO_TOOL, timeout_s
        self.tool, self.desc, self.reason = None, None, ""

    def step(self):
        if self.state == S.NO_TOOL and self.io.present() and self.io.locked():
            self.io.power_tool(True); self.state = S.ATTACHED; self._t0 = time.monotonic()
        elif self.state == S.ATTACHED:
            tid = self.io.read_id()
            if tid:
                self.tool, self.state = tid, S.IDENTIFIED
            elif time.monotonic() - self._t0 > self.timeout:
                self._reject("no readable ID")
        elif self.state == S.IDENTIFIED:
            d = self.reg.resolve(self.tool)
            if d is None:
                self._reject("no descriptor for tool")
            else:
                ok, why = self.policy.allowed(self.tool, d)
                if ok and self.io.signature_ok(d):
                    self.desc, self.state = d, S.VALIDATED
                else:
                    self._reject(why or "signature or policy check failed")
        elif self.state == S.VALIDATED:
            self.io.apply_safety_params(self.desc)     # through controller's validated mechanism
            self.io.apply_tcp_payload_io(self.desc)
            self.state = S.CONFIGURED
        elif self.state == S.CONFIGURED:
            self.state = S.READY if self.io.self_test(self.desc) else S.FAULT
        if self.state in (S.ATTACHED, S.IDENTIFIED, S.VALIDATED, S.CONFIGURED, S.READY) \
                and not (self.io.present() and self.io.locked()):
            self.io.safe_stop(); self.io.power_tool(False)
            self.state, self.tool, self.desc = S.NO_TOOL, None, None

    def _reject(self, reason):
        self.reason, self.state = reason, S.REJECTED
        self.io.safe_stop()
```

This sketch omits many production concerns (retries, debouncing, thread safety, logging, operator UI), and the interface calls are placeholders for controller-specific APIs.

### Integration with Robot Software Stacks

| Stack | Typical mechanism for tool attach and configuration |
| --- | --- |
| ROS 2 | `robot_state_publisher` with xacro-based URDF; dynamically add tool link via a tool-manager node; update TF, planning scene attached objects, and controller parameters; lifecycle nodes for the tool driver; parameter services for configuration |
| MoveIt 2 | Update planning scene with the tool's collision geometry and allowed collision matrix; update TCP link used by the planner |
| Vendor robot controllers | Tool or payload registers, TCP tables, I/O configuration, safety configuration, vendor plugin packages |
| PLC-based cells (IEC 61131-3) | Tool-type enumeration, recipe tables keyed by tool ID, function blocks for sequencing |
| OPC UA | Tool object instantiated in the address space on attach; clients browse the type to discover capabilities |
| Digital twin / simulation | Tool model and parameters swapped in the twin to keep it synchronized |

**ROS 2 pattern (illustrative).** A `tool_manager` node publishes a `ToolInfo` message (ID, descriptor hash, TCP, mass, COM, limits), reloads the TF subtree for the tool (for example by publishing static transforms or reloading the robot description), and sets payload and TCP parameters on the controller interface. Behavior depends on the ROS 2 distribution, controller stack, and whether the robot driver supports runtime tool changes [Unverified across distributions and drivers].

```python
# Illustrative rclpy sketch: broadcast the tool TCP as a static transform on tool attach.
import rclpy
from rclpy.node import Node
from tf2_ros import StaticTransformBroadcaster
from geometry_msgs.msg import TransformStamped
from scipy.spatial.transform import Rotation as Rot

class ToolFramePublisher(Node):
    def __init__(self):
        super().__init__("tool_frame_publisher")
        self.br = StaticTransformBroadcaster(self)

    def publish_tcp(self, flange_frame, tool_frame, xyz, rpy):
        t = TransformStamped()
        t.header.stamp = self.get_clock().now().to_msg()
        t.header.frame_id, t.child_frame_id = flange_frame, tool_frame
        t.transform.translation.x, t.transform.translation.y, t.transform.translation.z = xyz
        qx, qy, qz, qw = Rot.from_euler("xyz", rpy).as_quat()
        t.transform.rotation.x, t.transform.rotation.y = qx, qy
        t.transform.rotation.z, t.transform.rotation.w = qz, qw
        self.br.sendTransform(t)
```

Updating a static transform at runtime, replacing a tool's TF subtree, and re-planning with the new geometry has ordering and caching pitfalls (stale transforms, planners holding old scene state); test the attach/detach sequence explicitly.

### Security of Plug-and-Play

PnP creates an automatic trust decision: "this device says it is X, so load X's configuration and permissions." That decision must be hardened.

| Threat | Example | Mitigation |
| --- | --- | --- |
| Cloned or forged ID | Tag copied to a different tool | Cryptographic challenge-response with a key in a secure element; signed identity certificates |
| Malicious descriptor | Tampered TCP or limits | Signed descriptors, hash pinning, allow-listed publishers |
| Rogue device | Unauthorized device on the tool bus or network | Port authentication (802.1X for Ethernet-based tools), allow-lists by vendor/device/serial, physical port security |
| Firmware downgrade | Tool with known-vulnerable firmware accepted | Firmware version policy in the descriptor and policy engine |
| Replay | Recorded ID messages replayed | Nonces, timestamps in challenge-response |
| Unauthorized parameter write | Network client changes limits | Role-based authorization; separate read and write paths; audit |
| Supply chain | Counterfeit tools | Provenance (device certificates from manufacturer CA), SBOM |

**Challenge-response sketch** (device holds a private key in a secure element; host holds the manufacturer's CA public key):

```python
import os, hashlib
from cryptography import x509
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.hazmat.primitives import hashes

def verify_tool_identity(io, ca_cert: x509.Certificate) -> bool:
    cert = x509.load_der_x509_certificate(io.read_device_certificate())
    # Verify the device certificate was issued by the manufacturer CA (EC key assumed here).
    # A production system must also check validity period, revocation, EKU, and the cert chain.
    ca_cert.public_key().verify(cert.signature, cert.tbs_certificate_bytes, ec.ECDSA(cert.signature_hash_algorithm))
    nonce = os.urandom(32)
    sig = io.sign_challenge(nonce)                     # performed inside the tool's secure element
    cert.public_key().verify(sig, hashlib.sha256(nonce).digest(), ec.ECDSA(hashes.SHA256()))
    return True    # raises InvalidSignature on failure
```

Implementation details (curve choice, signature encoding, prehashing conventions, certificate chain validation, revocation) depend on the secure element and library; treat the sketch as a pattern, not a drop-in implementation.

**Key Points**

- Plain RFID UIDs and unprotected EEPROM IDs identify but do not *authenticate*.
- Descriptor signing and device authentication address different threats: one protects the *configuration data*, the other protects the *claim of identity*.
- Apply IEC 62443 concepts (zones and conduits, least privilege) to the tool interface.

### Safety and Standards Context

| Standard / area | Relevance |
| --- | --- |
| ISO 10218-1/-2 | Industrial robot safety, including end-effector and tool-changing hazards |
| ISO/TS 15066 | Collaborative operation; end-effector shape, mass, and force affect permissible contact |
| ISO 9409-1 | Mechanical interface (flange) for manipulating industrial robots |
| ISO 13849-1, IEC 62061, IEC 61508 | Functional safety of safety-related control functions (lock monitoring, force limiting, loss-of-vacuum protection) |
| ISO 12100 | Risk assessment and risk reduction |
| IEC 61131-9 | IO-Link single-drop digital interface |
| IEC 62541 | OPC UA |
| IEC 62443 | Industrial cybersecurity |
| IDTA specifications | Asset Administration Shell and submodels |

[Verify the current edition and applicability of each standard for your jurisdiction and application.]

**Key Points**

- **A tool change can invalidate a risk assessment.** A different tool changes mass, reach, sharp edges, pinch points, and force capability. A PnP system may *apply* parameters automatically, but it does not replace the risk assessment for each permitted tool-and-application combination.
- **Safety functions must be independent of the PnP software path.** Lock monitoring, tool-presence interlocks, and force limits should be realized in certified hardware or safety controllers.
- **Collaborative suitability is a property of the tool plus application**, not of the tool alone. Encode "collaborative approved: yes/no/conditional" in the descriptor, with the assessment reference, and enforce it through the policy engine.
- **Fail safe on ambiguity.** Unknown, unverifiable, or inconsistent tool states default to a stopped or reduced-capability state with operator notification.

### Policy Engine and Operator Experience

The policy engine decides whether an identified, validated tool is *allowed* in the current context.

| Policy input | Examples |
| --- | --- |
| Program / work order | Expected tool class or serial for the current job |
| Cell mode | Collaborative, fenced, maintenance, teach |
| Operator role | Operator may swap approved tools; technician may approve a new tool; engineer may edit descriptors |
| Tool state | Calibration current, wear counter within limit, firmware version allowed |
| Safety state | Emergency stop released, safety configuration checksum valid |

**Operator UX principles**

- Show the **identified tool, key parameters, and verification results** in plain language, with clear pass/fail.
- For unknown tools, offer a **guided onboarding** (enter or import descriptor, run payload estimation, TCP calibration, verification) and require an authorized role to approve.
- Never ask the operator to retype numbers that a tag, descriptor, or measurement can supply.
- Provide **one-step recovery** from common failures (retry read, re-seat tool, re-run self-test).
- Log every attach, detach, override, and approval with user, time, tool serial, and descriptor version.

### Evaluation Metrics

| Metric | Definition | Typical target style |
| --- | --- | --- |
| Identification success rate | Fraction of attaches yielding correct identity on first attempt | As high as the process requires; track per tool type |
| False accept rate (wrong tool accepted) | Wrong tool treated as expected | Extremely low; this is the safety-relevant error |
| False reject rate | Correct tool rejected | Balanced against operator burden |
| Time to ready | Attach to enabled-for-production | Seconds for electronic ID; longer if calibration steps are required |
| Configuration correctness | Parameters applied match the descriptor (verified by readback) | 100 percent with readback checks |
| TCP repeatability after swap | Spread of measured TCP across repeated swaps | Compared to process tolerance |
| Payload estimation error | Mass and COM error vs. ground truth | Within controller tolerance |
| Unknown-tool handling | Fraction of unknown tools correctly flagged as unknown | High; critical for open-set safety |
| Hot-swap fault rate | Faults per 1000 swaps | Tracked by root cause |

For learned or signature-based recognizers, evaluate **open-set performance** (unknown tools not in the library), not only closed-set accuracy, and evaluate across tool instances and wear states rather than only across samples of the same instance.

### Worked Example: Plug-and-Play Gripper Change on a Collaborative Cell

**Scenario**: A cell with an automatic tool changer supports three tools: a parallel electric gripper (IO-Link), a vacuum gripper (IO-Link), and a screwdriver (fieldbus). A work order for the next batch requires the vacuum gripper.

1. **Presence and lock**: changer lock sensors and a tool-in-stand sensor confirm the vacuum gripper is mounted and locked; the robot pauses at a safe pose.
2. **Power and ID**: the tool interface is powered; the IO-Link master reports vendor ID, device ID, and serial; a device certificate challenge confirms authenticity.
3. **Descriptor**: the local registry resolves `(vendor_id, device_id, firmware 2.4.1)` to descriptor `acme.vg.200@2.4.1`; signature and hash verify.
4. **Policy**: work order expects a vacuum gripper; cell is in collaborative mode, but the descriptor marks `collaborative_approved: false`, so the policy engine restricts the cell to a fenced or reduced-risk mode and shows a notice requiring supervisor approval before enabling collaborative operation.
5. **Plausibility**: the robot performs a short static pose sequence; estimated mass 0.86 kg (descriptor 0.84 kg, tolerance 0.05 kg) and COM within 4 mm: pass.
6. **Configure**: payload, TCP, collision geometry, I/O mapping, and process thresholds are applied; safety-relevant values are submitted through the controller's validation mechanism.
7. **Self-test**: vacuum generator pulse and pressure response match the expected signature; part-presence input toggles correctly.
8. **Calibration check**: TCP verification date is within the 90-day interval; the system schedules a touch verification in the next idle window.
9. **Enable**: the tool state becomes READY; the audit log records tool serial, descriptor digest, parameters, verification results, and operator.

**Output** (illustrative audit record):

```json
{
  "event": "TOOL_READY",
  "t": "2026-10-05T08:14:22Z",
  "cell": "C03",
  "tool": {"vendor_id": 1234, "device_id": 560021, "serial": "VG0217", "firmware": "2.4.1"},
  "descriptor": {"id": "acme.vg.200@2.4.1", "sha256": "9f2c...e41a", "signature": "valid"},
  "identity_auth": "challenge_response_pass",
  "checks": {
    "mass_kg": {"measured": 0.86, "expected": 0.84, "tol": 0.05, "pass": true},
    "com_mm_error": {"value": 4.0, "tol": 10.0, "pass": true},
    "self_test": "pass",
    "calibration_age_days": 41
  },
  "policy": {"cell_mode": "fenced_reduced", "collaborative_approved": false},
  "applied": {"tcp_m_rpy": [0, 0, 0.148, 0, 0, 0], "payload_kg": 0.84, "safety_config": "submitted_validated"},
  "operator": "tech_017"
}
```

### Implementation Workflow

1. **Define the tool portfolio and use cases**: tool types, vendors, change frequency, manual vs. automatic swapping, collaborative requirements.
2. **Select the identification layer**: IO-Link, fieldbus identity, RFID, ID chip, or a combination; decide whether instance authentication is required.
3. **Standardize the descriptor**: choose or define a schema (IODD, AAS, JSON, URDF fragments), versioning rules, and signing.
4. **Build the registry and distribution**: local cache, central authority, update procedure, rollback.
5. **Define the configuration contract**: exactly which parameters are applied, through which controller mechanism, with which readback checks.
6. **Design the validation suite**: identity, integrity, plausibility (mass, COM), electrical and actuation self-tests, calibration validity.
7. **Implement the state machine and policy engine**: timeouts, failure states, operator interactions, logging.
8. **Integrate with the robot stack**: TF/planning updates, controller TCP and payload, I/O mapping, UI.
9. **Address safety**: update risk assessments for each permitted tool, route safety parameters through validated paths, verify fail-safe behavior on detach, unknown tool, and communication loss.
10. **Test**: repeated attach/detach cycles, power loss mid-swap, wrong tool, damaged tag, cloned tag, stale descriptor, network outage.
11. **Pilot and monitor**: collect metrics (success, false rejects, time to ready), review audit logs, refine tolerances.
12. **Operate**: manage descriptor lifecycle, calibration intervals, certificate renewal, and firmware policy.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Configuring from identity alone, without plausibility checks | Wrong payload or tool silently accepted | Mass/COM and self-test checks before enabling |
| Treating fuzzy recognition as authoritative | Misconfiguration, unsafe parameters | Reject option, deterministic confirmation, unknown-tool state |
| Unsigned descriptors or unauthenticated IDs | Spoofed tools, tampered limits | Signing, challenge-response, allow-lists |
| Applying safety parameters outside the controller's validation path | Invalid safety configuration | Use the vendor's validated mechanism; verify checksums |
| Hard-coded tool parameters in programs | Programs break on tool variants | Resolve parameters from descriptors keyed by identity |
| Ignoring firmware/hardware revisions | Descriptor mismatch with real behavior | Firmware ranges in descriptors; policy on versions |
| Assuming hot-plug works on every bus | Bus errors, controller restarts | Verify hot-connect support; isolate tool ports |
| Power applied before lock confirmation | Arcing, partial connection, damage | Lock-then-power, unpower-then-unlock sequencing |
| No timeout or failure state | Cell hangs awaiting a tool | Explicit timeouts, REJECTED/FAULT states with recovery |
| Stale TCP/payload after wear or collision | Process drift, false stops | Calibration intervals and event-triggered re-verification |
| Mass tolerance too loose to separate tools | Wrong tool passes mass check | Choose tolerances against the full tool library |
| Training recognizers on a single tool instance | Poor generalization | Data across instances, wear, temperature, remounting |
| Missing audit trail | No traceability for quality or incident review | Log tool serial, descriptor digest, parameters, approvals |
| Treating PnP as a replacement for risk assessment | Hazards from unassessed tool-application combinations | Per-tool risk assessment; policy engine enforcement |

**Conclusion**

Self-configuring and plug-and-play tool recognition is a layered capability: a trustworthy **identity** (IO-Link, fieldbus identity, RFID or ID chip, optionally authenticated), a signed and versioned **descriptor** resolved through a hybrid local/central registry, a deterministic **configuration contract** that routes safety-relevant parameters through the controller's validated mechanism, and **verification** through plausibility checks and self-tests before the tool is enabled. Inferred recognition from signals or vision can extend coverage to legacy tools but must preserve an explicit unknown outcome and defer to deterministic confirmation. Security (device authentication, signed descriptors), safety (independent interlocks, per-tool risk assessment, fail-safe defaults), and traceability (audit logs keyed by tool serial and descriptor version) determine whether automatic configuration is an asset or a hazard. Timings, tolerances, and vendor-specific behaviors in this reference are representative and must be verified against the specific tools, controllers, buses, and standards in use.

**Related Topics**

- IO-Link IODD authoring, Data Storage, and master validation modes
- Asset Administration Shell submodels for tools and grippers
- Automatic tool changer design, couplings, and signal pass-through
- Inertial parameter identification with excitation trajectory design
- TCP calibration methods (pivot, vision, laser tracker) and uncertainty analysis
- Open-set recognition and calibrated uncertainty for tool classification
- Device authentication with secure elements and X.509 PKI for tooling
- OPC UA companion specifications for robotics and tool interfaces
- ROS 2 dynamic robot description updates and MoveIt 2 planning scene management
- Safety validation of tool changes under ISO 10218 and ISO/TS 15066