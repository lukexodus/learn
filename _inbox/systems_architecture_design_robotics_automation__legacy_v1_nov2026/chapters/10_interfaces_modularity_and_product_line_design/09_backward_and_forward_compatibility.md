## Backward and Forward Compatibility


### Overview

**Compatibility** is the property that two independently evolving system elements (a provider and a consumer of an interface) can continue to interoperate when one or both are changed or replaced. **Backward compatibility** means a *newer* element works correctly with *older* counterparts (a new provider serves old consumers, or a new consumer reads old data). **Forward compatibility** means an *older* element tolerates *newer* counterparts (an old consumer accepts messages, data, or behavior from a newer provider by ignoring or safely handling what it does not understand). **Full (bidirectional) compatibility** satisfies both.

In Systems Architecture & Design for Robotics & Automation, compatibility is a first-order architectural concern because fielded systems are heterogeneous and long-lived: robots in a fleet run different firmware versions, joint modules from different production years share one bus, calibration files outlive software releases, recorded logs must remain replayable, and safety-certified components are deliberately not updated in lockstep with everything else. A **module** is a unit whose internals are hidden behind an interface, and a **product line** is a family of products assembled from shared modules plus variant-specific extensions; compatibility rules are what allow modules and variants of different ages to be combined safely.

**Key Points**

- Compatibility is a relation between *pairs (or sets) of versions*, not a property of a single version; it must be defined per interface, per direction, and per compatibility dimension.
- Backward compatibility is typically *the provider's* obligation (do not break existing consumers); forward compatibility is typically *the consumer's* obligation (tolerate what you do not recognize).
- Compatibility has multiple dimensions (source, binary, wire, data, behavioral, temporal, safety), and a change can preserve some while breaking others.
- In robotics, timing, units, default values, and safety semantics are part of the contract; a change that is syntactically compatible can still be behaviorally or safety-breaking.
- Mixed-version operation is the norm in fleets and product lines, so compatibility must be designed, declared, tested in a version matrix, and enforced at runtime with fail-safe handling of mismatches.

### Definitions and Directions

```mermaid
flowchart LR
    subgraph Backward[Backward compatibility]
        NP[New provider v2] --> OC[Old consumer v1]
        NC[New consumer v2] --> OD[Old data or messages v1]
    end
    subgraph Forward[Forward compatibility]
        OP[Old provider v1] --> NC2[New consumer v2]
        OC2[Old consumer v1] --> ND[New data or messages v2]
    end
```

| Term | Definition | Who Is Primarily Responsible | Robotics Example |
| --- | --- | --- | --- |
| **Backward compatible** | Newer version accepts or serves older peers and data | Provider / writer of the new version | New drive firmware still answers the old controller's command frames |
| **Forward compatible** | Older version tolerates newer peers and data | Consumer / reader of the old version | Old planner ignores a new optional field in a status message |
| **Fully compatible** | Both directions hold | Both | Additive schema change with tolerant readers |
| **Upward compatible** | Term often used as a synonym for backward compatibility in hardware and language contexts | Provider | New robot controller accepts old tool changer |
| **Downward compatible** | Often used as a synonym for backward compatibility, but usage is inconsistent across sources | Varies | Terminology varies; define it explicitly in documents |
| **Breaking change** | Change that violates compatibility in a supported direction | Change author | Removing a field or altering a unit |
| **Compatibility window** | Range of versions declared to interoperate | Interface authority | Provider 2.1 to 2.4 with consumer 2.0 to 2.3 |

Because the terms "upward" and "downward" are used inconsistently, specifications should state the direction explicitly: "*consumer version X works with provider version Y*."

### The Compatibility Relation

Let a provider version $p$ and a consumer version $c$ be drawn from version sets $V_P$ and $V_C$. Define the compatibility relation:

$$\text{Compat} \subseteq V_P \times V_C$$

$(p, c) \in \text{Compat}$ means that the pair interoperates correctly under the interface contract. The number of pairs to consider grows as:

$$|V_P| \cdot |V_C|$$

For a fleet with 4 provider versions and 5 consumer versions there are 20 pairs, which is why declared **support windows** and **compatibility matrices** are necessary rather than testing "everything with everything."

#### Contract-Based Formulation

Modeling the interface as an assume-guarantee contract $C = (A, G)$ (assumptions on the environment, guarantees on the component), a new provider contract $C' = (A', G')$ is a safe backward-compatible replacement for $C$ when it **refines** $C$:

$$A \subseteq A' \quad \text{and} \quad G' \subseteq G$$

(under the saturated-contract interpretation used in contract-based design), meaning the new provider accepts at least the inputs the old one accepted (weaker or equal preconditions) and guarantees at least what the old one promised (stronger or equal postconditions). This is the Liskov-substitution condition applied to interface evolution.

For a consumer, forward compatibility requires that its assumptions about the provider's outputs be **no stronger** than what the interface promises across versions; a consumer that assumes "the enum has exactly five values" or "the message has exactly 24 bytes" is not forward compatible, because it relies on something the contract never guaranteed.

| Change | Effect on Provider Contract | Backward Compatible? |
| --- | --- | --- |
| Accept a wider input range | Weaker precondition | Yes |
| Accept a narrower input range | Stronger precondition | No |
| Tighten accuracy or latency guarantee | Stronger postcondition | Yes |
| Loosen accuracy or latency guarantee | Weaker postcondition | No |
| Add a new operation | Extension | Yes (if consumers are not required to use it) |
| Remove an operation | Contract reduction | No |

### Dimensions of Compatibility

| Dimension | Question | Typical Break | Typical Safeguard |
| --- | --- | --- | --- |
| **Source (API)** | Does existing code still compile? | Rename method; change parameter type | Deprecation; overloads; adapter headers |
| **Binary (ABI)** | Do compiled binaries still link and run? | Change struct layout; reorder virtual functions | PImpl; opaque handles; symbol versioning; ABI checkers |
| **Wire / protocol** | Can peers still exchange messages? | Change field encoding; remove required field | Tolerant readers; reserved tags; handshake |
| **Data / schema (persistence)** | Can stored data still be read? | Change file format without migration | Versioned formats; migration tools |
| **Semantic / behavioral** | Does the same input give the same meaning and outcome? | Change units, defaults, ordering | Explicit units; treat defaults as contract |
| **Temporal / timing** | Are rate, latency, and jitter guarantees preserved? | Latency increase; slower update rate | Timing budgets in contract; timing regression tests |
| **Configuration** | Do old parameter files still work? | Rename or repurpose a parameter | Alias old names; validation with warnings |
| **QoS / transport policy** | Do middleware policies still match? | Reliable to best-effort default change | QoS in the interface definition; startup checks |
| **Safety** | Do safety functions and assumptions still hold? | Change in stop behavior or safe-state definition | Stricter change control; re-verification |
| **Physical (mechanical/electrical)** | Does the module still fit and operate? | Change connector pinout, voltage, flange | Physical interface standards; keying |
| **Security** | Are authentication and authorization still accepted? | Certificate format or cipher suite change | Crypto agility; overlap periods |

A change is **compatible** only with respect to the dimensions that consumers actually depend on; treating source compatibility as sufficient is a common error in embedded and robotic systems.

### Wire and Schema Evolution

#### Schema Evolution Rules

| Rule | Backward | Forward | Rationale |
| --- | --- | --- | --- |
| Add an optional field with a default | Yes (new reader reads old data using default) | Yes if old readers ignore unknown fields | Core additive pattern |
| Add a required field | No (old data lacks it) | No (old readers may reject) | Avoid; use optional with default |
| Remove an optional field | Usually yes for new readers | Depends: old readers may depend on it | Deprecate first; reserve identifier |
| Remove a required field | No | No | Breaking |
| Rename a field | Depends on encoding (name-based breaks; tag-based does not) | Same | Use aliases or new field |
| Change a field type | Generally no | Generally no | Add a new field instead |
| Change a field's unit or meaning | No (silent break) | No | Always a major change |
| Add an enum value | Yes for new readers | Only if old readers handle unknown values | Define unknown-value handling |
| Remove an enum value | Old data may contain it | Depends | Reserve the value |
| Reorder fields in a positional format | No | No | Positional formats are fragile |
| Change default value | Behavioral break if consumers relied on it | Same | Treat default as part of the contract |

Compatibility semantics differ across serialization technologies (Protocol Buffers, Avro, FlatBuffers, Cap'n Proto, JSON with schemas, CDR/ROS 2 messages, fixed binary frames), so specific rules must be verified against the technology in use.

#### Tolerant Reader and Robustness Principle

Forward compatibility relies on the **tolerant reader** pattern: a consumer reads only what it needs and ignores what it does not recognize, while validating what it does use. The classic robustness principle ("be conservative in what you send, be liberal in what you accept") is useful but must be applied with care in safety-related systems: silently accepting malformed or ambiguous input can mask faults, so tolerance is applied to *unknown additions*, not to *invalid known content*.

```python
import struct

KNOWN_STATES = {0: "INIT", 1: "IDLE", 2: "MOVING", 3: "HOLDING", 4: "FAULT"}

def parse_status(frame: bytes) -> dict:
    """Tolerant reader for a versioned, length-prefixed status frame.

    Layout (illustrative):
      byte 0     : protocol minor version
      byte 1     : payload length N (bytes following this byte)
      bytes 2..  : position (uint16, 0.01 mm), force (uint16, 0.1 N),
                   state (uint8), fault (uint8), [future extension bytes...]
    """
    if len(frame) < 2:
        raise ValueError("frame too short")
    minor, n = frame[0], frame[1]
    payload = frame[2:2 + n]
    if len(payload) < 6:                         # minimum fields this reader needs
        raise ValueError("payload shorter than required baseline")
    position, force, state, fault = struct.unpack(">HHBB", payload[:6])
    # Extension bytes (payload[6:]) are ignored: forward compatibility.
    return {
        "minor": minor,
        "position_mm": position * 0.01,
        "force_n": force * 0.1,
        "state": KNOWN_STATES.get(state, "UNKNOWN"),   # unknown enum handled explicitly
        "fault": None if fault == 0xFF else fault,
        "ignored_extension_bytes": max(0, len(payload) - 6),
    }
```

Key design features shown: an explicit **length field** so unknown trailing data can be skipped, a **version field** for diagnostics, and an **explicit unknown-enum path** rather than an exception or undefined behavior. The handling of `UNKNOWN` states in safety-relevant logic must itself be specified (for example, treated as a fault, or as the most conservative known state).

#### Protocol Buffers Example

```protobuf
syntax = "proto3";
package fleet.v1;

message RobotStatus {
  reserved 4, 7;                       // removed fields: tags must never be reused
  reserved "legacy_mode";
  string robot_id       = 1;
  double battery_pct    = 2;
  Mode   mode           = 3;
  // added in a later minor version: old readers skip unknown field 5
  double speed_m_s      = 5;
  repeated string active_faults = 6;
}

enum Mode {
  MODE_UNSPECIFIED = 0;                // zero default always defined
  MODE_IDLE = 1;
  MODE_AUTO = 2;
  MODE_MANUAL = 3;
  MODE_FAULT = 4;
}
```

Practices reflected: field tags are permanent identifiers; removed tags and names are `reserved`; enums carry a zero "unspecified" value so that missing or unknown data has a defined meaning. Consult the serialization library's documentation for the precise handling of unknown fields and unknown enum values in each language binding, since behavior varies by version and binding.

#### ROS 2 Considerations

- ROS 2 message and service types are compiled into interface packages; field changes generally alter the type, and mismatches between peers can prevent communication or produce errors depending on middleware, distribution, and type-hash support [behavior varies by distribution; consult current documentation].
- Practical strategies: introduce **new message types or new topic names** for breaking changes and run old and new side by side, use **bridge nodes** for translation, and keep interface packages under semantic versioning.
- **QoS profiles** are part of the compatibility surface: a reliable subscriber cannot receive from a best-effort publisher, and durability mismatches can silently prevent delivery.
- **Parameters, topic names, action names, and lifecycle behavior** are also public interface elements.

### Software API and ABI Compatibility

#### Source Compatibility

Source-compatible changes: adding new functions, adding parameters with defaults, adding overloads (with care regarding overload resolution ambiguity), and adding new types. Source-breaking changes: removing or renaming symbols, changing parameter or return types, changing template signatures, and changing semantics under an unchanged signature.

#### Binary (ABI) Compatibility for C++

- Adding virtual functions, changing member order or size, changing inheritance, changing inline function bodies compiled into clients, and changing template parameters can each break ABI.
- Techniques: **PImpl** (pointer to implementation), **opaque handle C APIs**, **versioned inline namespaces**, **symbol versioning** (on Linux toolchains), and avoiding standard-library types in stable public ABIs.
- ABI stability also depends on compiler, standard library, and build flags; verify with ABI-comparison tooling for the specific toolchain.

```cpp
// Stable C-style boundary for long-lived plugin compatibility
extern "C" {
    typedef struct HalDriver HalDriver;             // opaque handle
    HalDriver* hal_create(uint32_t abi_version);    // returns null if unsupported
    int  hal_read(HalDriver*, double* pos_rad, double* vel_rad_s, int64_t* stamp_ns);
    int  hal_write(HalDriver*, double command);
    void hal_destroy(HalDriver*);
    uint32_t hal_abi_version(void);                 // runtime ABI query
}
```

The `abi_version` argument allows a plugin to refuse to load on mismatch rather than crash unpredictably.

#### Deprecation and Removal

| Stage | Action |
| --- | --- |
| **Announce** | Mark deprecated in code (`[[deprecated("use X")]]`), documentation, and release notes |
| **Warn** | Emit rate-limited runtime warnings when deprecated features are used |
| **Support window** | Maintain for a defined period or number of releases fitted to customer update cycles |
| **Measure** | Use telemetry where available to confirm no remaining use |
| **Remove** | Remove only in a major version |

Appropriate support windows depend on the deployment environment; industrial customers often require multi-year windows, while research code may tolerate shorter ones [Inference].

### Semantic Versioning and Its Limits

Semantic Versioning encodes compatibility intent:

$$\text{MAJOR}.\text{MINOR}.\text{PATCH}$$

| Increment | Meaning | Compatibility Promise |
| --- | --- | --- |
| **MAJOR** | Incompatible change | Consumers may need changes |
| **MINOR** | Backward-compatible additions | Existing consumers continue to work |
| **PATCH** | Backward-compatible fixes | No contract change |

Limits in robotics and automation:

- A version number **asserts** compatibility but does not **prove** it; automated checks are required.
- A **bug fix** can be behavior-breaking for consumers that depended on the defective behavior ("Hyrum's law": with enough users, every observable behavior becomes depended upon).
- Versions do not express **hardware revision requirements**, **timing changes**, or **safety impact**; many programs add a hardware-revision dimension, a safety-impact flag that forces re-validation regardless of the number, and calendar-based platform release trains (CalVer) layered above per-interface SemVer.
- Pre-1.0 versions (`0.y.z`) are conventionally unstable.

### Version Negotiation and Runtime Enforcement

#### Handshake and Capability Negotiation

```mermaid
sequenceDiagram
    participant C as Consumer (supports 2.0 to 2.3)
    participant P as Provider (supports 1.5 to 2.1)
    C->>P: Hello(min=2.0, max=2.3, capabilities=[A,B,C])
    P->>P: Compute highest common version
    P->>C: HelloAck(selected=2.1, capabilities=[A,B])
    Note over C,P: Consumer disables capability C and operates at 2.1 semantics
    C->>P: Command (v2.1)
    P->>C: Status (v2.1)
```

```python
def negotiate(consumer_range, provider_range):
    """Return the highest mutually supported (major, minor) version, or None.
    Ranges are ((min_major, min_minor), (max_major, max_minor)); tuples compare lexicographically."""
    lo = max(consumer_range[0], provider_range[0])
    hi = min(consumer_range[1], provider_range[1])
    return hi if lo <= hi else None

def negotiate_capabilities(consumer_caps, provider_caps):
    """Enable only features both sides support (intersection)."""
    return sorted(set(consumer_caps) & set(provider_caps))

selected = negotiate(((2, 0), (2, 3)), ((1, 5), (2, 1)))
if selected is None:
    raise RuntimeError("No common version: refuse automatic mode, report diagnostic, stay in safe state")
```

Design points:

- **Negotiation is preferable to assumption** when peers may differ; **capability flags** are more flexible than version numbers alone because features can be independently present.
- Negotiate **at connection or startup**, and re-negotiate after reconnection or update, since the peer may have changed.
- **Fail safe on mismatch**: if no common version exists or a safety-relevant capability is absent, do not enter automatic mode; report the reason and hold a defined safe state.
- Keep the negotiation protocol itself extremely stable (a minimal, frozen "hello" format that every version understands).

#### Version Identification Elements

| Element | Purpose |
| --- | --- |
| **Protocol/interface version** | Selects semantics and message set |
| **Capability bitmap or list** | Signals optional features |
| **Schema hash / type fingerprint** | Detects silent schema mismatch |
| **Firmware and hardware revision** | Constrains supported combinations |
| **Calibration and configuration schema version** | Guards persisted data |
| **Compatibility range declaration** | States which peer versions are supported |

#### Compatibility Mode Patterns

| Pattern | Description | Trade-off |
| --- | --- | --- |
| **Downgrade to common version** | Provider or consumer restricts itself to the lowest common feature set | Simple; new features unused |
| **Dual-stack (side by side)** | Provider offers v1 and v2 interfaces simultaneously | Robust migration; duplicated maintenance |
| **Adapter / translation gateway** | Bridge converts between versions | Isolates legacy; adds latency and a component to verify |
| **Feature flags with capability gating** | Behavior enabled only when both peers declare support | Fine-grained; testing matrix growth |
| **Upcasting/downcasting** | Convert messages to a canonical internal form on receipt | Centralizes logic; must handle lossy downcasts |

### Data and Persistence Compatibility

Robotics systems persist maps, calibration files, parameter sets, mission definitions, recorded logs (for replay and incident analysis), and machine-learning model artifacts. These often outlive several software generations.

| Artifact | Compatibility Concern | Practice |
| --- | --- | --- |
| **Calibration data** | Format and semantics (frames, units) must remain interpretable; wrong interpretation causes physical error | Version and provenance fields; checksums; migration with verification |
| **Maps and mission data** | Long-lived customer assets | Versioned schemas; upgrade tools; retain ability to read old versions |
| **Recorded logs / bags** | Replay and forensic value | Self-describing formats that embed schemas; keep readers for old versions |
| **Configuration and parameter files** | Renamed or removed parameters | Aliases, deprecation warnings, validation |
| **Model files (ML)** | Runtime/operator version and preprocessing assumptions | Metadata for input normalization, ODD, and runtime version |
| **Safety parameter sets** | Integrity and exact correspondence to configuration | Checksums, signing, controlled migration only |

**Migration patterns**:

1. **Read-old, write-new (lazy migration)**: new software reads all prior versions and writes only the current version.
2. **Explicit migration step** with backup and validation.
3. **Upcasting chain**: convert $v_n \to v_{n+1} \to \dots \to v_{\text{current}}$ through composed single-step migrations.

For $k$ historical versions, maintaining single-step migrations requires about $k-1$ converters, versus up to $k(k-1)/2$ for direct pairwise conversion, which is why upcasting chains are common.

```python
MIGRATIONS = {
    1: lambda d: {**d, "frame_id": "base_link", "version": 2},              # v1 -> v2: add frame
    2: lambda d: {**d, "offset_m": d.pop("offset_mm") / 1000.0, "version": 3}  # v2 -> v3: mm to m
}
CURRENT = 3

def load_calibration(doc: dict) -> dict:
    v = doc.get("version", 1)
    if v > CURRENT:
        raise ValueError("Data written by a newer version than this software supports")  # forward-incompat guard
    while v < CURRENT:
        doc = MIGRATIONS[v](dict(doc))
        v = doc["version"]
    return doc
```

The explicit refusal to load **newer** data (`v > CURRENT`) is a deliberate forward-compatibility policy: for safety-relevant data, "best-effort reading" of an unknown newer format is often more dangerous than refusing.

### Hardware, Mechanical, and Electrical Compatibility

Compatibility applies to physical interfaces as well.

| Domain | Backward/Forward Issue | Practice |
| --- | --- | --- |
| **Mechanical** | New module mounts on old flange pattern; old tool on new arm | Retain flange and datum standards; adapter plates; keying |
| **Electrical power** | New module draws more current than old supply provides | Declare power envelopes; power negotiation; keep headroom |
| **Connectors and pinouts** | Reused pins repurposed | Never repurpose pins; reserve spares; mechanical keying to prevent mismating |
| **Signal levels and buses** | New device speaks a faster bus mode | Auto-negotiation with fallback to a common mode |
| **Firmware on modules** | New firmware requires new controller features | Compatibility ranges in module manifests |
| **Thermal/environmental** | Newer modules dissipate more heat | Declare thermal interface assumptions |
| **Safety hardware** | Safety controller and modules must share safety protocol version | Certified combinations only; matrix of approved pairs |

**Physical compatibility principle**: prefer *adapters and backward-compatible envelopes* over changes that force simultaneous replacement of both sides, and use **mechanical and electrical keying** so incompatible combinations cannot be assembled by mistake.

**Auto-negotiation** (examples in networking and bus technologies) lets a newer device operate at an older peer's capability; the older peer sees a compatible device, which is backward compatibility by design. Behavior and fallback rules depend on the specific standard.

### Mixed-Version Fleets and Rolling Updates

```mermaid
flowchart TD
    A[Release new version] --> B{Change compatible in both directions?}
    B -->|Yes: additive, tolerant readers| C[Roll out in any order]
    B -->|No: breaking| D[Expand: ship dual-stack or tolerant version first]
    D --> E[Migrate all consumers and providers]
    E --> F[Telemetry confirms no old-version use]
    F --> G[Contract: remove legacy support in next major]
    C --> H[Monitor and verify]
    G --> H
```

#### Update Ordering Rules

When a provider and consumer are updated at different times, the safe order depends on which direction of compatibility the change supports:

| Change Property | Safe Update Order |
| --- | --- |
| New provider is backward compatible; consumer new features need new provider | **Provider first**, then consumers |
| New consumer is forward compatible and can read old provider outputs | Any order, or consumer first |
| Change is breaking | Requires expand-and-contract: temporarily support both, migrate, then retire old |
| Safety-relevant change | Coordinated, verified rollout with certified combinations only |

#### Expand-and-Contract (Parallel Change)

1. **Expand**: introduce the new mechanism alongside the old one (new field, new endpoint, new message type).
2. **Migrate**: move consumers and providers to the new mechanism over a defined window.
3. **Contract**: after telemetry confirms no remaining use and the support window ends, remove the old mechanism in a major release.

#### Fleet Version Management

| Practice | Purpose |
| --- | --- |
| **Fleet compatibility matrix** | Declares supported combinations of controller, module firmware, fleet server, and configuration versions |
| **Staged rollouts (canary, ring deployment)** | Detect incompatibilities on a small subset before full deployment |
| **Automatic compatibility check before update** | Refuse an update that would create an unsupported combination |
| **Rollback capability** | Return to the previous version; requires that data written by the new version remain readable by the old (forward compatibility of data) or be migrated back |
| **Version reporting/telemetry** | Track actual versions in the field |
| **Long-term support (LTS) branches** | Maintain older major versions with fixes for fielded products |

**Rollback caveat**: rollback safety depends on **forward compatibility of persisted data**; if version $n+1$ migrates a data file to a format version $n$ cannot read, rollback fails. A common safeguard is to delay destructive migrations until the new version is confirmed stable.

### Timing, Behavior, and Safety Compatibility

Robotic interfaces carry timing and behavioral guarantees that syntactic checks cannot see.

| Compatibility Risk | Example | Mitigation |
| --- | --- | --- |
| **Latency increase** | New perception version adds 15 ms and misses a control deadline | Timing budgets as contract clauses; timing regression tests |
| **Rate change** | Sensor publishes at 50 Hz instead of 100 Hz | Declare rates and tolerances; consumers monitor rate |
| **Ordering/synchronization change** | Message ordering assumptions differ between middleware versions | Specify ordering guarantees; timestamps |
| **Default value change** | Default speed limit raised in a new release | Treat defaults as contract; explicit configuration required for safety-relevant values |
| **Unit or frame change** | Millimeters become meters | Major version; unit-tagged types; schema validation |
| **Error semantics change** | Timeout now returns different code | Document and version error taxonomy |
| **Safe-state behavior change** | Power-loss behavior of a brake module changes | Safety re-verification; declare in manifest |

A compatibility budget check for a latency-critical path: given an end-to-end allowed latency $T_{\text{allowed}}$ and stage latencies $T_i$ that may change across versions,

$$\sum_{i} T_i^{\text{worst}}(v_i) \le T_{\text{allowed}}$$

must hold **for every supported combination of versions** $(v_1, \dots, v_n)$, not only for the newest. For example, if the perception stage may be version A (18 ms) or version B (25 ms), and the other stages total 12 ms against a 35 ms budget, then version A yields 30 ms (14% margin) while version B yields 37 ms and violates the budget, so B is not a compatible drop-in for that system despite identical message formats.

**Safety-related compatibility**:

- Safety functions are normally verified as a **specific combination** of elements; changing one element (even compatibly by functional standards) may invalidate the safety argument, so safety-relevant interfaces typically require independent review, re-verification, and approved-combination lists.
- Safety communication protocols and safety parameter formats should be treated as *exactly* versioned, with no silent tolerance of unknown content.
- Relevant standards may include ISO 13849-1, IEC 62061, IEC 61508, ISO 10218, and ISO 26262 (in automotive-derived contexts); applicability and the treatment of software or component updates vary by application, jurisdiction, and conformity-assessment body.

### Compatibility Testing and Verification

| Test Type | Purpose | Example |
| --- | --- | --- |
| **Compatibility matrix tests** | Verify every supported (provider, consumer) pair interoperates | CI job matrix over versions 2.0 to 2.3 |
| **Schema compatibility checks** | Detect breaking schema edits automatically | Protobuf breaking-change detection; JSON Schema diff |
| **ABI checks** | Detect binary-incompatible library changes | ABI comparison tools on release artifacts |
| **Golden/replay tests** | Replay recorded traffic and logs from older versions against new software | Rosbag or bus-capture replay |
| **Consumer-driven contract tests** | Each consumer publishes expectations; providers verify against them | Pact-style contract tests |
| **Fuzz and fault injection** | Send unknown fields, out-of-range enums, truncated and oversized frames | Verify tolerant-reader behavior and safe failure |
| **Timing regression tests** | Confirm latency, jitter, and rate across version pairs | Instrumented benchmarks; HIL |
| **Upgrade and downgrade tests** | Verify data migration and rollback | Load data written by each historical version |
| **Mixed-version fleet simulation** | Simulate rolling updates with heterogeneous versions | Digital twin fleet |
| **Hardware-in-the-loop (HIL)** | Validate real modules of different generations together | Old and new drive firmware on the same bench |

```yaml
# CI compatibility matrix (illustrative)
matrix:
  provider: ["2.0", "2.1", "2.2", "2.3"]
  consumer: ["2.0", "2.1", "2.2", "2.3"]
exclude:               # pairs declared out of the support window
  - {provider: "2.0", consumer: "2.3"}
steps:
  - run: ./contract_tests.sh --provider ${{ matrix.provider }} --consumer ${{ matrix.consumer }}
  - run: ./timing_regression.sh --provider ${{ matrix.provider }} --consumer ${{ matrix.consumer }}
```

**Test-count considerations**: the matrix grows with $|V_P| \cdot |V_C|$; limiting the support window (for example, the last $k$ minor versions plus LTS) bounds the effort, and adjacent-version testing is often supplemented by testing the oldest and newest supported endpoints.

#### Compatibility Fuzz Example

```python
import random

def mutate_frame(frame: bytes) -> bytes:
    """Produce forward-compatibility stress cases from a valid frame."""
    choice = random.choice(["append", "truncate", "unknown_enum", "bump_minor"])
    b = bytearray(frame)
    if choice == "append":
        b += bytes(random.randrange(256) for _ in range(random.randint(1, 8)))
        b[1] = len(b) - 2                       # keep length field consistent
    elif choice == "truncate":
        b = b[:random.randint(0, len(b) - 1)]
    elif choice == "unknown_enum":
        b[2 + 4] = random.randint(5, 255)       # state byte outside the known set
    elif choice == "bump_minor":
        b[0] = min(255, b[0] + 1)
    return bytes(b)

# Property: parse_status must either return a well-formed dict or raise ValueError;
# it must never crash, hang, or return out-of-contract values.
```

### Compatibility in Modularity and Product Lines

- **Stable platform interfaces** are the compatibility anchor: variants and modules of different generations connect to the platform through interfaces governed by a compatibility policy.
- **Stability tiers**: classify interfaces as *stable* (no breaking changes within a major version), *provisional* (may change in minor releases with notice), *experimental*, or *internal*, and apply compatibility guarantees accordingly.
- **Module generations**: a new module generation should **refine** the module contract of its predecessor so it can be a drop-in replacement in existing variants; where it cannot, provide an adapter or declare an explicit incompatibility in the feature model.
- **Feature models and compatibility**: cross-tree constraints can encode version compatibility (for example, "Module Gen3 requires Controller platform release at least 3.0" and "Gen1 drive excludes Advanced safety controller").
- **Compatibility as a product-line asset**: publish a **compatibility matrix per platform release** listing supported combinations of module hardware revision, firmware, controller software, fleet server, and configuration schema.
- **Long-term support and spares**: field service requires that replacement modules remain compatible with installed base for the product's supported life; this drives interface stability requirements during platform evolution.
- **Third-party ecosystems**: published interfaces with conformance suites and compatibility guarantees allow external modules to remain valid across platform releases.

| Product Line Element | Compatibility Mechanism |
| --- | --- |
| **Hardware abstraction layer** | Versioned abstract interfaces; drivers declare supported HAL range |
| **Module manifests** | Declare module API version, firmware, hardware revision, and compatible platform range |
| **Configurator** | Rejects combinations violating compatibility constraints |
| **As-built configuration record** | Stores exact versions for audit, recall, and update planning |
| **Release train** | Coordinates platform components as a tested set |

#### Manifest Compatibility Declaration

```yaml
# module_manifest.yaml (illustrative)
module: joint_module_JM200
hardware_revision: "C"
firmware: "2.3.1"
provides:
  hal_api: "1.4"            # implements HAL API 1.4 (backward compatible with 1.0 to 1.3 consumers)
requires:
  platform_release: ">=3.0 <4.0"
  bus_protocol: "ethercat-cia402 >=1.1"
  safety_protocol: "fsoe 1.2"          # exact match required for safety communication
compatible_controllers: ["CTRL-A >=5.2", "CTRL-B >=2.0"]
deprecated: ["legacy_status_msg (remove in 4.0)"]
```

A discovery service can evaluate these declarations against the installed set before activation, refusing unsupported combinations.

### Design Principles for Compatibility

| Principle | Description |
| --- | --- |
| **Design for evolution from the first release** | Include version fields, reserved space, and unknown-handling rules before the first deployment |
| **Prefer additive change** | Add fields, messages, and capabilities rather than mutating existing ones |
| **Never reuse identifiers** | Field tags, enum values, message IDs, pins, and parameter names are permanent once released |
| **Be strict about semantics, tolerant about additions** | Ignore unknown additions but validate known content |
| **Make units, frames, and defaults explicit** | These are the most common silent breaks |
| **Specify behavior on unknowns** | Unknown enum, unknown message, unknown capability, and version mismatch must each have defined handling |
| **Separate safety-critical interfaces** | Exact versioning and stricter change control |
| **Reserve headroom** | Spare bandwidth, pins, message space, and power margin |
| **Negotiate rather than assume** | Version and capability handshake at connection |
| **Fail safe** | On unresolved mismatch, enter a defined safe state and report |
| **Bound the support window** | Declare and enforce which versions are supported |
| **Automate enforcement** | Breaking-change detection, matrix tests, and manifest checks in CI |
| **Document compatibility policy** | Publish rules for what constitutes a breaking change |

### Formal Compatibility Analysis

#### Interval-Style Compatibility Check

For interface parameters characterized by ranges, refinement can be checked mechanically. Let the old provider accept inputs in interval $I_{\text{old}}$ and guarantee outputs in interval $O_{\text{old}}$; the new provider accepts $I_{\text{new}}$ and guarantees $O_{\text{new}}$. The new provider is a backward-compatible substitute if:

$$I_{\text{old}} \subseteq I_{\text{new}} \quad \text{and} \quad O_{\text{new}} \subseteq O_{\text{old}}$$

```python
def backward_compatible(old_in, old_out, new_in, new_out):
    """Intervals are (lo, hi). New provider must accept a superset of inputs
    and guarantee a subset (tighter or equal) of outputs."""
    accepts_more = new_in[0] <= old_in[0] and new_in[1] >= old_in[1]
    guarantees_tighter = new_out[0] >= old_out[0] and new_out[1] <= old_out[1]
    return accepts_more and guarantees_tighter

# Old: accepts force command 5-50 N, error within +/-10%.
# New: accepts 2-80 N, error within +/-5%  -> compatible.
print(backward_compatible((5, 50), (-10, 10), (2, 80), (-5, 5)))    # True
# New: accepts 10-40 N (narrower) -> not compatible.
print(backward_compatible((5, 50), (-10, 10), (10, 40), (-5, 5)))   # False
```

#### Consumer Forward-Compatibility Condition

A consumer reading a provider's output is forward compatible with any future provider version whose outputs lie within the set $O_{\text{assumed}}$ the consumer handles. If the interface contract promises outputs in $O_{\text{contract}}$, then robustness requires:

$$O_{\text{contract}} \subseteq O_{\text{assumed}}$$

and, for open sets (extensible enums, optional fields), the consumer must define a **default handler** for $O_{\text{unknown}}$ so that the assumed set is effectively total. A consumer that pattern-matches exhaustively on known enum values without a default branch is not forward compatible.

#### Compatibility Graph Reasoning

Representing versions as nodes and "works with" as edges gives a bipartite compatibility graph between provider and consumer versions. Transitivity does **not** generally hold: provider $v_1$ working with consumer $v_2$, and consumer $v_2$ with provider $v_3$, does not imply $v_1$ works with $v_3$'s consumers. Rolling-update plans must therefore be validated as paths through *supported* pairs at every intermediate state.

For an update plan with steps $s_1, \dots, s_m$, each resulting in a system state (a version assignment across all elements), the plan is safe iff every intermediate state $\sigma_j$ satisfies:

$$\forall (p, c) \in \text{Connections}(\sigma_j): (p, c) \in \text{Compat}$$

This is a reachability check over the state space of version assignments and is a natural target for automated fleet-update planners.

### Worked Example: Evolving a Gripper Interface

**Baseline (v1.0)**: `GripperStatus` published at 100 Hz with position (uint16, 0.01 mm), force (uint16, 0.1 N), state (uint8 enum 0 to 4), fault (uint8).

**Change requests**

| Request | Classification | Approach |
| --- | --- | --- |
| Add finger temperature | Additive | Append optional field with length-prefixed extension; minor version 1.1; old consumers ignore it (forward compatible); new consumers use "not available" sentinel when reading old providers (backward compatible) |
| Add new state `CALIBRATING` (5) | Enum extension | Old consumers map unknown to `UNKNOWN`; safety logic treats `UNKNOWN` as non-holding conservative state; requires consumer-side default handler verified beforehand; minor version 1.2 with capability flag |
| Change position from 0.01 mm to 0.001 mm | Unit/scale change | **Breaking**; do not alter existing field; add `position_um` (new field), publish both during the migration window (expand), deprecate old, remove in 2.0 (contract) |
| Increase publish rate from 100 Hz to 200 Hz | Timing | Behavioral and bandwidth impact; make rate a negotiated capability; default remains 100 Hz for old consumers |
| Tighten force accuracy from 10% to 5% | Stronger guarantee | Backward compatible (postcondition strengthening) |
| Require authentication on commands | Stronger precondition | Breaking; introduce as an optional security capability first, enforce in major version with migration period |

**Rollout ordering**: providers first (new gripper firmware remains backward compatible with existing controllers); controllers updated later to consume new fields; legacy fields removed only after fleet telemetry shows no v1.x consumers and the declared support window has ended.

**Verification**: the CI matrix runs consumer versions 1.0 to 1.2 against provider versions 1.0 to 1.2; fuzz tests inject unknown state values and extension bytes; HIL tests confirm the 100 Hz latency budget is preserved when the temperature field is added (frame length increases; bus load is re-checked).

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming source compatibility implies binary or behavioral compatibility | Runtime failures after "compatible" updates | Check each compatibility dimension; ABI and behavioral tests |
| Repurposing or reusing field tags, pins, or enum values | Silent data corruption in mixed-version systems | Reserve retired identifiers; never reuse |
| Adding required fields | Old peers reject or misparse | Add optional fields with defaults |
| No unknown-handling rules | Crashes or undefined behavior on new enum values or messages | Specify and test default handlers |
| Strict parsers rejecting any extra data | No forward compatibility | Length-prefixed or self-describing formats; tolerant readers for additions |
| Overly tolerant parsers accepting invalid known data | Faults masked; unsafe operation | Validate known fields strictly; tolerate only unknown additions |
| Changing defaults silently | Behavioral drift across versions | Treat defaults as contract; require explicit configuration for safety-relevant values |
| Unit or frame changes without a major version | Physical errors (motion, localization) | Unit-tagged types; major version; schema validation |
| Ignoring timing in compatibility | Deadline misses after a "compatible" update | Timing budgets across all supported version combinations |
| Unbounded support windows | Accumulated legacy paths and test burden | Declare windows; expand-and-contract; retire on schedule |
| Rollback impossible due to data migration | Stuck on a faulty release | Delay destructive migration; forward-compatible data formats; backups |
| Testing only newest with newest | Field mixes fail | Compatibility matrix in CI; replay of legacy data |
| Trusting version numbers without checks | Mislabelled breaking changes | Automated breaking-change detection |
| Safety-relevant tolerance of unknown content | Invalid safety argument | Exact versioning and strict validation for safety interfaces |
| No runtime version check | Mismatched pairs operate undetected | Handshake, fingerprints, and fail-safe on mismatch |
| Transitive-compatibility assumption in update plans | Intermediate unsupported states during rollout | Verify every intermediate state of the update plan |
| Hardware pinout or connector changes without keying | Damage or malfunction when mixing generations | Mechanical keying; never repurpose pins |

### Design Checklist

1. Is the compatibility policy defined and published (what counts as breaking, per dimension and direction)?
2. Does every interface carry version identification and, where needed, capability flags and schema fingerprints?
3. Are unknown fields, unknown enum values, unknown messages, and version mismatches each given defined, tested handling?
4. Are units, frames, defaults, timing, and error semantics treated as part of the contract?
5. Is change additive by default, with identifiers never reused and retired identifiers reserved?
6. Is there a version and capability negotiation at connection or startup, with fail-safe behavior on failure?
7. Are support windows, deprecation stages, and removal rules defined and enforced?
8. Does the ABI strategy (PImpl, opaque handles, symbol versioning) match long-lived binary distribution needs?
9. Is persisted data (calibration, maps, configuration, logs) versioned with migration paths and a policy for refusing unknown newer formats?
10. Is rollback feasible, with data compatible in both directions or migrations deferred?
11. Is a compatibility matrix published per release and tested in CI, including timing regression?
12. Are safety-relevant interfaces exactly versioned, strictly validated, and restricted to approved combinations?
13. Are hardware interfaces keyed, with reserved pins and declared power/thermal envelopes?
14. Are update plans validated so every intermediate fleet state is a supported combination?
15. Are fleet versions monitored by telemetry to guide deprecation and removal?

### Conclusion

Backward and forward compatibility are the mechanisms by which independently evolving modules, variants, and fleets remain interoperable over long service lives. Backward compatibility protects existing consumers and data when providers evolve; forward compatibility lets older elements survive additions from newer ones through tolerant reading, explicit unknown-handling, and negotiation. Both must be defined per interface and per dimension (source, binary, wire, data, behavioral, timing, physical, and safety), because syntactic compatibility does not guarantee correct or safe behavior. In robotics and automation, units, defaults, latency, and safety semantics belong to the contract, mixed-version fleets are the norm, and safety-relevant interfaces demand exact versioning and stricter change control. Sound practice combines additive evolution, permanent identifiers, version and capability handshakes with fail-safe fallback, bounded support windows with expand-and-contract migration, versioned data with safe rollback, and automated compatibility-matrix, replay, fuzz, and timing testing, all tied to published compatibility declarations in module manifests and platform release trains.

**Next Steps**

- Semantic versioning, CalVer, and compatibility policy design
- Protocol Buffers, Avro, and FlatBuffers schema evolution rules
- ROS 2 interface evolution, type hashing, and QoS compatibility
- C++ ABI stability techniques and symbol versioning
- Contract-based design and refinement checking for interface evolution
- Consumer-driven contract testing and compatibility matrix automation
- Over-the-air update strategies, staged rollouts, and rollback design
- Data migration, upcasting chains, and self-describing log formats
- Fleet version management and update-path verification
- Safety change management and approved-combination control
- Variability management and feature models for version constraints