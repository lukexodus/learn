## Over the Air Update Architectures


### Scope and Learning Objectives

An over-the-air (OTA) update architecture is the end-to-end system that builds, signs, distributes, installs, verifies, and, when needed, reverts software on deployed devices without physical access. For a robot fleet it covers:

- the cloud services (artifact storage, signing, rollout orchestration, device inventory)
- the delivery paths
- the on-device agent and bootloader
- the health-gating and rollback logic

After this topic you should be able to:

- Decompose an OTA system into its trust, delivery, installation, and verification components.
- Compare installation strategies (A/B slots, OSTree, containers, MCU bootloaders) and choose one per device class.
- Design a threat-resistant update pipeline covering signatures, anti-rollback, metadata expiry, and key hierarchy.
- Plan staged rollouts with statistically sound canary sizing and automatic abort criteria.
- Handle robot-specific constraints: safety state, docking, multi-processor stacks, mixed-version fleets, and persistent data.
- Map regulatory pressure (for example the EU Cyber Resilience Act) onto update capabilities.

### Why OTA Is Hard for Robot Fleets

| Constraint | Consequence for the architecture |
| --- | --- |
| Power can be lost at any moment, including mid-write | Installation must be atomic or recoverable, never in-place without fallback |
| Physical access is expensive (sites, mines, farms, hospitals) | A bad update must self-recover, since there is no technician with a USB stick |
| Robots move and can cause harm | Updates must respect safety state (docked, e-stopped, idle) and may need re-validation |
| Connectivity is intermittent or metered (Wi-Fi roaming, cellular) | Resumable downloads, deltas, local caches, offline tolerance |
| Heterogeneous hardware revisions and sensor payloads | Compatibility matrices and per-cohort targeting |
| Multiple processors per robot (main compute, motor controllers, safety MCUs, sensors) | Multi-image, multi-target updates with dependency ordering |
| Long service life (many years) | Key rotation, long support windows, bootloader and agent evolvability |
| Mixed software versions run concurrently during rollout | Wire-protocol and message-schema compatibility across versions |

#### Regulatory Driver

Security-update capability is increasingly a legal expectation. The EU Cyber Resilience Act (CRA) applies in stages: manufacturers' obligation to report actively exploited vulnerabilities applies from 11 September 2026, and the remaining obligations from 11 December 2027. Commentary on the CRA states that manufacturers must provide security updates without delay and free of charge, and that automated security updates enabled by default are expected. Sources differ in how they phrase the minimum support period (one says the shorter of the expected product lifetime or five years, another says at least five years), so read the regulation's own text for the exact rule. This is a technical summary, not legal advice. Whether your robot is in scope is a determination for your compliance team.

**Key Points**

- OTA is a safety and security system first and a convenience feature second.
- Design for the failure path (power loss, bad image, partial rollout) before the success path.
- The update mechanism must itself be hardened and updatable, because it is the highest-privilege code path in the fleet.

### Reference Architecture

#### Logical Components

| Component | Responsibility |
| --- | --- |
| **Build and release pipeline** | Reproducible builds, tests, SBOM generation, release candidates |
| **Signing service** | Signs payloads and metadata. Keys live in an HSM or KMS, root keys offline |
| **Artifact repository** | Stores immutable, versioned images, bundles, container digests, deltas |
| **Metadata and manifest service** | Publishes signed descriptions: what to install, on which hardware, with which hashes |
| **Rollout orchestrator** | Selects cohorts, controls rate, evaluates abort criteria, schedules maintenance windows |
| **Device inventory and cohorts** | Records hardware revision, installed versions, group membership, last-seen |
| **Delivery layer** | CDN, site-local cache or gateway, direct pull, MQTT notification |
| **Device update agent** | Fetches, verifies, installs, triggers reboot, reports |
| **Bootloader and slot manager** | Chooses what boots, counts boot attempts, falls back |
| **Health gate** | Decides whether the new version is good enough to commit |
| **Telemetry and reporting** | Update status, versions, failures, rollback events |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 410" width="100%" role="img" aria-label="End-to-end OTA update architecture from build pipeline to robot">
<rect width="820" height="410" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">End-to-End OTA Architecture (svg_diagram)</text>
<rect x="20" y="60" width="170" height="60" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="105" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Build + Test</text>
<text x="105" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">CI, SBOM, release candidate</text>
<rect x="220" y="60" width="170" height="60" rx="8" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="305" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Signing Service</text>
<text x="305" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">HSM / KMS, role keys</text>
<rect x="420" y="60" width="170" height="60" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="505" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Artifact Repository</text>
<text x="505" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">immutable, versioned</text>
<rect x="620" y="60" width="180" height="60" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="710" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Rollout Orchestrator</text>
<text x="710" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">rings, rate, abort rules</text>
<line x1="190" y1="90" x2="218" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#otaarrow)" />
<line x1="390" y1="90" x2="418" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#otaarrow)" />
<line x1="590" y1="90" x2="618" y2="90" stroke="#334155" stroke-width="2" marker-end="url(#otaarrow)" />
<rect x="220" y="170" width="170" height="60" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="305" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Offline Root Keys</text>
<text x="305" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">threshold, rotation plan</text>
<line x1="305" y1="168" x2="305" y2="122" stroke="#334155" stroke-width="2" marker-end="url(#otaarrow)" />
<rect x="420" y="170" width="170" height="60" rx="8" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="505" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Signed Metadata</text>
<text x="505" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">hashes, hw IDs, expiry</text>
<line x1="505" y1="122" x2="505" y2="168" stroke="#334155" stroke-width="2" marker-end="url(#otaarrow)" />
<rect x="620" y="170" width="180" height="60" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="710" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Device Inventory</text>
<text x="710" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">cohorts, versions, status</text>
<line x1="710" y1="122" x2="710" y2="168" stroke="#334155" stroke-width="2" marker-start="url(#otaarrow)" marker-end="url(#otaarrow)" />
<rect x="420" y="280" width="170" height="60" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="505" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Site Cache / CDN</text>
<text x="505" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">optional, bandwidth saver</text>
<line x1="505" y1="232" x2="505" y2="278" stroke="#334155" stroke-width="2" marker-end="url(#otaarrow)" />
<rect x="620" y="270" width="180" height="125" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="710" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Robot</text>
<text x="710" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Update agent (verify, install)</text>
<text x="710" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Bootloader + A/B slots</text>
<text x="710" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Health gate + rollback</text>
<text x="710" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Persistent data partition</text>
<line x1="590" y1="310" x2="618" y2="310" stroke="#334155" stroke-width="2" marker-end="url(#otaarrow)" />
<line x1="710" y1="232" x2="710" y2="268" stroke="#334155" stroke-width="2" marker-start="url(#otaarrow)" marker-end="url(#otaarrow)" />
<text x="722" y="254" font-family="Arial, sans-serif" font-size="10" fill="#0f172a">commands / status</text>
<text x="20" y="300" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Devices verify signatures and metadata themselves;</text>
<text x="20" y="318" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">the CDN, cache, and network path are untrusted.</text>
<text x="20" y="346" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Root keys stay offline. Online keys sign only short-lived roles.</text>
</svg>

#### Update Lifecycle

```mermaid
sequenceDiagram
    participant Op as Release Engineer
    participant Orc as Rollout Orchestrator
    participant Repo as Artifact and Metadata Repo
    participant Ag as Device Agent
    participant Bt as Bootloader
    participant Tel as Telemetry

    Op->>Orc: Create rollout for canary cohort
    Orc->>Ag: Notify (MQTT) or agent polls
    Ag->>Repo: Fetch signed metadata
    Ag->>Ag: Verify signature, expiry, hardware ID, version
    Ag->>Repo: Download payload (resumable)
    Ag->>Ag: Verify hash and size
    Ag->>Ag: Install into inactive slot
    Ag->>Bt: Mark inactive slot as trial boot
    Ag->>Bt: Reboot
    Bt->>Ag: Boot new slot, decrement attempts
    Ag->>Ag: Run health checks
    alt Health checks pass
        Ag->>Bt: Commit slot as good
        Ag->>Tel: Report success
    else Failure or timeout
        Bt->>Bt: Attempts exhausted, boot previous slot
        Ag->>Tel: Report rollback
    end
    Tel->>Orc: Aggregate results
    Orc->>Orc: Evaluate abort thresholds, widen or halt rollout
```

### What Gets Updated: Update Layers

| Layer | Typical artifact | Mechanism | Rollback story | Relative risk |
| --- | --- | --- | --- | --- |
| Bootloader / first stage | Bootloader binary | Rare, redundant copies or ROM fallback | Hard, brick risk if single copy | Highest |
| MCU firmware (motor drives, safety MCU) | Signed binary plus manifest | Dual-slot bootloader (swap with test and confirm), manifest-driven | Revert to previous slot if unconfirmed | High |
| Linux OS (kernel, rootfs) | Image or bundle | A/B partitions or OSTree deployments | Slot fallback | Medium |
| Containers / application components | OCI images, components | Registry pull, orchestrator or agent | Previous image digest | Low to medium |
| Configuration / parameters | JSON, YAML, parameter sets | Versioned config service | Previous revision | Low |
| Models and maps | Large blobs | Content-addressed chunks, deltas | Keep the previous version | Medium (behavioral change) |

**Key Points**

- Separate the layers' release cadence. Applications change weekly, the OS monthly or quarterly, the bootloader almost never.
- Treat behavioral artifacts (ML models, maps, tuning parameters) as updates needing the same signing, staging, and rollback as code.

### Delivery Models

| Model | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Pull (polling)** | Agent periodically asks the server for updates | Works through NAT and firewalls, simple, scales statelessly | Latency, polling load, harder to command urgent rollouts |
| **Push notification, pull payload** | Server sends a small notice (for example MQTT), agent then fetches | Fast reaction, payload still fetched from CDN | Needs a persistent connection and device messaging |
| **Hybrid with jittered polling fallback** | Both of the above | Resilient to message loss | More logic |
| **Gateway-relayed (hierarchical)** | A main computer or site gateway distributes to subordinate processors or robots | Subordinate devices need no WAN access, saves bandwidth | Gateway becomes an attack surface and a single point of failure |
| **Local or offline (USB, SD, on-site server)** | Operator carries or hosts the bundle | Works in air-gapped sites | Manual process, needs offline-verifiable signatures |

Two design rules apply to every model:

- **Payload authenticity must not depend on the transport.** Verify signatures on the device and treat the CDN, cache, and network as untrusted.
- **Notifications should carry no authority.** They only tell the agent to check for signed metadata.

#### Multi-Processor Robots

A robot with a main compute module plus motor controllers and sensor microcontrollers is structurally similar to a vehicle with many electronic control units (ECUs). Uptane is a secure software update framework for ground vehicles, and it separates responsibilities across two repositories. The Director repository tells each ECU which images to install by producing signed metadata on demand. The Image repository is controlled mainly by human actors and updated relatively infrequently. The Uptane standard describes ECU version manifests (what each unit currently runs) that a primary unit aggregates into a vehicle version manifest. [Inference] This ECU-oriented model maps naturally to a robot with a primary compute unit that reports and updates subordinate controllers, but Uptane is specified for automotive use, so treat it as a design reference rather than a drop-in standard for robots.

### On-Device Installation Strategies

#### A/B (Dual-Slot) Updates

Two complete system slots exist (slot A and slot B). The running system stays untouched while the update is written to the inactive slot. The bootloader is then told to try the new slot once (or a few times). If the new system does not reach a "good" state, the bootloader reverts to the old slot automatically.

Dual A/B redundant update schemes are widely used in industry and supported by leading open-source OTA solutions such as Mender, RAUC, and SWUpdate. Building on the classical scheme, RAUC adds HTTP streaming and adaptive updates, so the client downloads only the parts of an update bundle it actually needs.

```mermaid
stateDiagram-v2
    [*] --> RunningA
    RunningA --> Downloading : rollout assigned
    Downloading --> Verifying : payload received
    Verifying --> RunningA : rejected, keep slot A
    Verifying --> Installing : signature and hash valid
    Installing --> PendingBoot : slot B written, marked trial
    PendingBoot --> TrialBoot : reboot into slot B
    TrialBoot --> Committed : health checks pass
    TrialBoot --> RolledBack : crash, watchdog, or attempts exhausted
    RolledBack --> RunningA : bootloader selects slot A
    Committed --> [*]
```

**Boot counting.** The bootloader keeps a per-slot counter of remaining boot attempts. The agent sets a small number of attempts when it schedules a trial boot. Each boot decrements the counter. Only an explicit "mark good" operation from user space (after health checks) resets or clears it. When the counter reaches zero, the bootloader selects the other slot. U-Boot-based systems typically implement this with boot-count variables and an alternate boot command, and systemd-boot supports boot counting through entry-name counters. Details are bootloader-specific, so check the documentation for your version.

#### Rootfs Image Updates with libostree

The open-source libostree project (previously known as OSTree) provides a Git-like, content-addressed filesystem and deployment mechanism for atomic, versioned, and incremental system updates. It stores only changed files, so it avoids doubling the storage footprint of A/B partitions. One vendor comparison notes that the main downside is that it can be complex to set up.

#### Container and Component Updates

Application stacks (ROS 2 nodes, perception services, fleet agents) are commonly shipped as OCI container images or as managed components. Advantages:

- Layer reuse gives automatic delta behavior.
- Independent release cadence per service.
- Digest pinning gives immutable, verifiable references.

A managed-component example is AWS IoT Greengrass. Its deployment failure-handling policy for configuration deployments can be set to roll back or do nothing, and the documented default is roll back. Components can also be notified before they are stopped and can defer the update, which is useful for letting a robot finish a task first. Container updates do not replace OS-level updates. The kernel, drivers, and container runtime still need a system-level mechanism.

#### Package-Based In-Place Updates (apt, opkg)

Package managers modify a live filesystem non-atomically. A power loss mid-transaction can leave a robot in a broken state. For fleets, prefer image-based or snapshot-based approaches. If package updates are unavoidable, wrap them in filesystem snapshots with a rollback path.

#### MCU Bootloader Updates

Microcontroller bootloaders such as MCUboot typically hold two image slots and support test-then-confirm semantics. A new image is booted in a trial state and reverts on the next reset unless the application confirms it. For constrained devices the IETF SUIT work provides a standardized pattern. RFC 9019 defines a firmware update architecture for IoT devices (published April 2021), and the SUIT manifest is a transport-agnostic way of describing and protecting firmware updates. The companion information model is RFC 9124. The CBOR-based manifest format specification had reached the RFC Editor queue according to the IETF datatracker listing consulted, and the companion status-report draft was also queued. [Unverified] whether an RFC number has been assigned since, so check the datatracker before citing.

#### Strategy Comparison

| Strategy | Atomic? | Storage cost | Rollback | Best fit |
| --- | --- | --- | --- | --- |
| A/B rootfs (RAUC, SWUpdate, Mender) | Yes (slot switch) | About 2x rootfs | Automatic via boot counting | Linux robots with enough flash |
| libostree-based | Yes (deployment switch) | Deduplicated, lower | Previous deployment | Larger fleets that want deltas, can tolerate setup complexity |
| Containers / components | Per service | Image layers | Previous image digest | Application-level releases |
| Package manager in-place | No | Low | Needs snapshots | Avoid for field robots |
| MCU dual-slot (MCUboot, SUIT-style) | Yes (swap or execute-in-place) | 2 image slots | Revert if unconfirmed | Microcontrollers, motor drives |
| Recovery-partition update | Partly | Small recovery image | Re-flash from recovery | Cost-sensitive devices |

### Security Architecture

#### Threat Model

| Threat | Description | Mitigation |
| --- | --- | --- |
| Tampered payload | Image modified in transit or at rest | Signed manifest binding payload hash and size, verified boot |
| Downgrade / rollback attack | Attacker serves an old vulnerable but validly signed version | Monotonic sequence numbers, hardware anti-rollback counters |
| Replay / freeze attack | Stale metadata is replayed so devices never see new updates | Metadata expiry, short-lived timestamp role, trusted time source |
| Mix-and-match | Valid parts from different releases combined | Manifest binds all component hashes together |
| Compromised signing key | Online key stolen | Role separation, offline root keys, thresholds, rotation and revocation |
| Compromised mirror or CDN | Untrusted distribution path | End-to-end signatures, device-side verification |
| Wrong-target install | Image for different hardware revision | Hardware ID or compatibility string inside signed manifest |
| Update denial of service | Endless retries, storage exhaustion, bandwidth drain | Size limits, backoff with jitter, rate limits, abort criteria |
| Build pipeline compromise | Malicious code is signed legitimately | Reproducible builds, provenance attestations, SBOM, review gates |

#### Trust Principles from TUF and Uptane

Uptane borrows concepts from The Update Framework (TUF). The principles worth adopting even if you do not adopt the full standard:

1. **Role separation.** Different keys sign different things (root of trust, target images, snapshots of metadata, timestamps). Compromise of one online key must not allow arbitrary installs.
2. **Offline root keys with thresholds.** Root keys are rarely used and kept offline, and delegations require multiple signatures.
3. **Expiring metadata.** Signed metadata becomes invalid after a deadline so frozen mirrors cannot hide new releases.
4. **Dual-source verification.** Uptane requires a Director repository and an Image repository whose metadata must agree. Custom metadata in each must match when checked against each other.
5. **Trusted time.** Uptane includes a time server, since devices that lose power often have unreliable clocks and expiry checks depend on time. Robots should use a signed time attestation or a secure RTC.

#### On-Device Verification Chain

```mermaid
flowchart TD
    A[ROM / hardware root of trust] --> B[Verified bootloader]
    B --> C[Verified kernel and initramfs]
    C --> D[Verified rootfs, e.g. dm-verity]
    D --> E[Update agent]
    E --> F{Verify manifest signature}
    F -- invalid --> X[Reject and report]
    F -- valid --> G{Check hardware ID, sequence, expiry}
    G -- fail --> X
    G -- pass --> H[Download and verify payload hash]
    H --> I[Write to inactive slot]
    I --> J[Trial boot with anti-rollback counter check]
```

Verified boot protects the installed system at every boot, and the update-time verification protects the install. Both are needed. Anti-rollback protection should be anchored in hardware where possible (one-time-programmable fuses, monotonic counters, or a secure element), because a version number stored only on a writable partition can be reset by an attacker with write access.

### Reference Implementation Sketch: Pull-Based Agent

The following Python skeleton illustrates the control flow of an A/B pull agent. It is illustrative and not production-ready. It omits key rotation, delegated roles, resumable downloads, retries, and bootloader-specific calls.

**Example**

```python
"""Minimal pull-based OTA agent skeleton (illustrative only)."""
import hashlib
import json
import urllib.request
from pathlib import Path

from cryptography.exceptions import InvalidSignature  # noqa: F401  (raised by verify)
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

STATE = Path("/data/ota/state.json")
SLOT_DEV = {"A": "/dev/mmcblk0p2", "B": "/dev/mmcblk0p3"}
HARDWARE_ID = "amr-compute-v2"


def load_state() -> dict:
    if STATE.exists():
        return json.loads(STATE.read_text())
    return {"sequence": 0, "active": "A", "pending": None}


def save_state(state: dict) -> None:
    tmp = STATE.with_suffix(".tmp")
    tmp.write_text(json.dumps(state))
    tmp.replace(STATE)  # atomic rename on the same filesystem


def verify_manifest(raw: bytes, sig: bytes, root_pubkey: bytes) -> dict:
    # Raises InvalidSignature on failure. A real system verifies a delegated
    # key chain (root -> targets) with thresholds, not one static key.
    Ed25519PublicKey.from_public_bytes(root_pubkey).verify(sig, raw)
    return json.loads(raw)


def check_policy(m: dict, state: dict, trusted_now: float) -> None:
    if m["hardware_id"] != HARDWARE_ID:
        raise ValueError("manifest targets different hardware")
    if m["sequence"] <= state["sequence"]:
        raise ValueError("rollback or replay rejected")
    if trusted_now > m["expires_at"]:
        raise ValueError("manifest expired")


def write_verified(url: str, dev: str, sha256: str, size: int) -> None:
    h, written = hashlib.sha256(), 0
    with urllib.request.urlopen(url, timeout=60) as resp, open(dev, "wb") as out:
        while chunk := resp.read(1 << 20):
            written += len(chunk)
            if written > size:
                raise ValueError("payload larger than declared size")
            h.update(chunk)
            out.write(chunk)
        out.flush()
    if written != size or h.hexdigest() != sha256:
        raise ValueError("payload size or hash mismatch")  # slot stays unbootable-by-policy


def other(slot: str) -> str:
    return "B" if slot == "A" else "A"


def apply_update(fetch, root_pubkey: bytes) -> None:
    state = load_state()
    m = verify_manifest(fetch("manifest.json"), fetch("manifest.sig"), root_pubkey)
    check_policy(m, state, trusted_time())
    require_safe_to_update()                 # docked, battery ok, no active mission
    target = other(state["active"])
    write_verified(m["url"], SLOT_DEV[target], m["sha256"], m["size"])
    set_next_boot(target, tries=3)           # bootloader-specific trial boot
    state.update(pending=target, pending_sequence=m["sequence"])
    save_state(state)
    reboot()


def confirm_after_boot() -> None:
    state = load_state()
    if state.get("pending") != current_slot():
        return
    if health_checks_pass(timeout_s=300):
        mark_good(current_slot())            # clear the bootloader's trial state
        state.update(active=current_slot(),
                     sequence=state["pending_sequence"], pending=None)
        save_state(state)
        report("committed")
    else:
        report("health_check_failed")        # do NOT mark good: bootloader falls back
```

Platform-specific helpers not shown: `trusted_time`, `require_safe_to_update`, `set_next_boot`, `reboot`, `current_slot`, `mark_good`, `health_checks_pass`, `report`.

**Key Points**

- The sequence number advances only after commit, so an update that rolled back can be retried.
- The agent never marks a slot good by itself during install. Only the post-boot health gate does.
- Writing directly into the inactive slot while hashing avoids needing staging space, and a failed verification leaves the active slot untouched.
- The updater itself needs a hardened, minimal design and its own rollback story, since a broken agent can block all future updates.

### A/B Configuration Example with RAUC

RAUC is an open-source update client for embedded Linux A/B systems. The following shows the shape of its configuration. The syntax is based on RAUC's documented configuration format and was not re-fetched in this session, so confirm it against the RAUC version in your build layer.

```ini
# /etc/rauc/system.conf
[system]
compatible=amr-compute-v2
bootloader=uboot
data-directory=/data/rauc

[keyring]
path=/etc/rauc/ca.cert.pem

[slot.rootfs.0]
device=/dev/mmcblk0p2
type=ext4
bootname=A

[slot.rootfs.1]
device=/dev/mmcblk0p3
type=ext4
bootname=B
```

```ini
# manifest.raucm (bundle manifest)
[update]
compatible=amr-compute-v2
version=2026.10.1

[bundle]
format=verity

[image.rootfs]
filename=rootfs.ext4
```

```bash
# On the device
rauc install /data/incoming/amr-2026.10.1.raucb   # writes the inactive slot
reboot
# After post-boot health checks pass:
rauc status mark-good
rauc status                                       # inspect slot state
```

The `compatible` string plays the role of the hardware ID in the signed manifest. A bundle built for a different compatible value is rejected.

### Open-Source and Managed Solutions

| Solution | Scope | Notes |
| --- | --- | --- |
| Mender | Client and server for embedded Linux A/B | Widely used A/B solution |
| RAUC | Lightweight A/B client | Supports HTTP streaming and adaptive updates |
| SWUpdate | Flexible update agent for embedded Linux | A/B and other schemes |
| libostree-based stacks (for example Torizon) | Content-addressed OS deployments | Deltas, higher setup complexity |
| balena | Container-centric device fleets | Application and OS management |
| AWS IoT Jobs and Greengrass | Cloud-managed job orchestration and component deployment | Rollout, abort, retry, timeout configuration |
| SUIT (IETF) | Manifest and architecture for constrained devices | Standards track, transport-agnostic |
| Uptane | Multi-ECU secure update framework | Designed for ground vehicles |

Update systems differ in how much data a client must download for a given change. A vendor-run comparison of Mender, RAUC (with casync and adaptive modes), SWUpdate, and an OSTree-based system showed large differences in transferred size, but the benchmark came from a vendor of one of the compared systems and depends on image content, so run your own measurements on your own images.

Selection questions to settle before choosing:

1. Do you control the bootloader and image build (Yocto, Buildroot, Nix)? If not, container or component-level updates may be the only layer you can change.
2. Do you need delta updates over metered links?
3. Do you need multi-processor coordination?
4. Do you need offline or air-gapped operation?
5. Which parts must be self-hosted for regulatory or customer reasons?

### Rollout Orchestration

Orchestration decides which devices receive an update, how quickly, and when to stop.

#### Rings and Cohorts

Typical progression: **lab and hardware-in-the-loop**, then **internal robots**, then **canary** (small, diverse real sites), then **early adopters**, then **general availability**. Stratify cohorts across hardware revisions, sites, and workload types, since a defect in one configuration may not appear in a homogeneous canary.

#### Rate Control, Abort, Timeout, Retry

AWS IoT Jobs shows the standard control surface. A rollout configuration can use a constant rate (a maximum number of targets notified per minute) or an exponential rate that increases as thresholds are met. An abort configuration cancels the rollout when failure criteria are met, and the documentation example shows evaluation not starting until a minimum number of devices have completed executions. A timeout configuration bounds how long an execution may stay in progress, from 1 minute to 7 days. The documentation also advises adding an abort configuration when using retries, to avoid cost from repeated failing retries. Scheduling and maintenance-window options exist for starting or ending rollouts at chosen times. For dynamic thing groups, the AWS CLI reference recommends continuous jobs over snapshot jobs, and the rollout rate controls only the devices already in the group at job creation.

**Example** (illustrative values, adapt to your fleet)

```bash
aws iot create-job \
  --job-id ota-2026-10-001 \
  --targets arn:aws:iot:REGION:ACCOUNT_ID:thinggroup/amr-prod-canary \
  --document file://job.json \
  --target-selection SNAPSHOT \
  --job-executions-rollout-config file://rollout.json \
  --abort-config file://abort.json \
  --timeout-config inProgressTimeoutInMinutes=60 \
  --presigned-url-config roleArn=arn:aws:iam::ACCOUNT_ID:role/iot-job-s3-read,expiresInSec=3600
```

```json
{
  "operation": "ota-update",
  "hardware_id": "amr-compute-v2",
  "sequence": 2026100101,
  "manifest_url": "${aws:iot:s3-presigned-url:https://s3.amazonaws.com/BUCKET/releases/2026.10.1/manifest.json}",
  "manifest_sig_url": "${aws:iot:s3-presigned-url:https://s3.amazonaws.com/BUCKET/releases/2026.10.1/manifest.sig}",
  "preconditions": { "min_battery_percent": 40, "robot_state": "docked" }
}
```

```json
{
  "exponentialRate": {
    "baseRatePerMinute": 5,
    "incrementFactor": 2.0,
    "rateIncreaseCriteria": { "numberOfSucceededThings": 10 }
  }
}
```

```json
{
  "criteriaList": [
    { "failureType": "FAILED",    "action": "CANCEL", "thresholdPercentage": 10.0, "minNumberOfExecutedThings": 20 },
    { "failureType": "TIMED_OUT", "action": "CANCEL", "thresholdPercentage": 20.0, "minNumberOfExecutedThings": 20 }
  ]
}
```

The job document fields (`hardware_id`, `sequence`, `preconditions`) are application-defined, not AWS fields. The cloud cannot know a robot's physical state, so the **agent must enforce preconditions locally** and report a rejection when they are unmet.

#### Canary Sizing

If a defect affects a fraction $p$ of devices independently, the probability that a canary of $n$ devices contains at least one affected device is:

$$P_{detect} = 1 - (1 - p)^{n}$$

Solving for the canary size needed to reach a target detection probability $P$:

$$n \ge \frac{\ln(1 - P)}{\ln(1 - p)}$$

For $P = 0.95$: if $p = 0.05$ (5% of devices affected), $n \ge 59$. If $p = 0.01$ (1% affected), $n \ge 299$.

[Inference] This assumes independent failures. Real defects cluster by hardware revision, site conditions, or workload, so stratified canaries (at least a few devices from every segment) matter more than the raw count. A defect that appears only after days of operation also needs a soak period, not just a large canary.

For exponentially widening rollouts, cohort size grows as $n_k = n_0 f^{k}$ for growth factor $f$. The number of stages to cover $N$ devices is approximately:

$$k^{*} \approx \lceil \log_f (N / n_0) \rceil$$

For $N = 10000$, $n_0 = 10$, $f = 2$, that is about 10 stages. This is a conceptual model. Specific services define their own rate-increase semantics (for example thresholds on notified or succeeded devices), so consult the service's documentation.

#### Health Gates Between Stages

Do not widen a rollout on a timer alone. Widen when explicit signals pass:

- Update success rate above a threshold.
- Rollback and crash-loop rate below a threshold.
- Boot-to-ready time within the expected range.
- Task success metrics (mission completion, localization quality, collision or protective-stop rates) not regressed against control robots.
- Fleet capacity still adequate, so a ring never takes too many robots offline at once.

### Robot-Specific Design Considerations

| Concern | Guidance |
| --- | --- |
| **Safety state** | Enforce update preconditions locally: stationary, docked or parked, no payload in an unsafe state, safety functions in a known state. Never reboot a moving robot because a job arrived. |
| **Safety-related software** | Changes to safety-rated functions may trigger re-validation under the applicable functional-safety framework (examples include families such as ISO 13849 and IEC 61508, depending on the product). Confirm with your safety engineer, since applicability varies. |
| **Power** | Require a minimum battery level and, ideally, charging, and prefer docked windows so a trial reboot cannot strand a robot mid-aisle. |
| **Fleet capacity** | Orchestrate per zone or per site so enough robots stay in service, and stagger by mission schedule. |
| **Mixed versions** | During rollout, old and new robots coexist. Keep fleet-manager APIs and inter-robot messages compatible across at least N and N-1 versions, and version schemas explicitly. |
| **ROS 2 stack** | Distribution and message definition changes can break compatibility between nodes and across robots. Treat the interface (message and service definitions, parameters, DDS settings) as a versioned contract. |
| **Multi-processor ordering** | Update subordinate controllers and their host in a defined order with a compatibility matrix. A new host driver may need a new MCU firmware and vice versa. |
| **Calibration and maps** | Keep them on the persistent data partition, preserved across slot switches, with schema versioning. |
| **Offline operation** | Tolerate weeks of disconnection and stale metadata policies. Queue reports and apply updates when connectivity returns. |
| **Bandwidth** | Cache on-site, use deltas or chunked downloads, schedule large transfers off-shift. |
| **Recovery** | Keep a recovery path (golden image, recovery partition, hardware watchdog) so a robot never requires a site visit for a failed update. |

#### Data and Schema Migrations

Rollback restores code, not data. If the new version migrated the persistent data format, the old version may no longer read it. Use the **expand and contract** pattern:

1. **Expand.** Release N writes data readable by both N-1 and N.
2. **Migrate.** Release N+1 starts relying on the new format only after N is fully deployed and committed.
3. **Contract.** Remove the old format in a later release.

Never combine an irreversible data migration with the first release of new code.

### Bandwidth and Delta Updates

Total transfer for a release across $N$ devices is $B = N \cdot s$, where $s$ is the per-device payload size. A delta strategy reduces $s$ to $\rho \, s_{full}$ with a ratio $\rho < 1$.

$$B_{delta} = N \cdot \rho \cdot s_{full}$$

Delta techniques include binary diffs, chunk-based content-addressed downloads (as in RAUC's adaptive mode and casync), static deltas in OSTree-style systems, and layered container images. The Uptane standard describes delta images as containing only the changed code or data, with the delta algorithm and delta image metadata carried in the signed custom metadata.

Trade-offs:

- Deltas require the device to be at a known base version, so keep a full-image fallback.
- They add client complexity and verification steps. Verify the reconstructed image against a full-image hash.
- Delta generation per base version multiplies build and storage work in a heterogeneous fleet.
- RAUC-style HTTP streaming reduces the need for local staging space.

### Observability and Reporting

Track at minimum:

| Metric | Why it matters |
| --- | --- |
| Version distribution across the fleet | Know what is actually running, find stragglers |
| Update success, failure, rejection, and rollback rates by cohort | Drive abort and promotion decisions |
| Time from notification to commit | Detects slow or stuck devices |
| Boot-to-health-gate duration and trial-boot count | Early signal of regressions |
| Crash-loop and watchdog reset counts after update | Catches defects that pass minimal health checks |
| Download failures, resume counts, bytes transferred | Network cost and reliability |
| Time-to-patch for critical vulnerabilities | Security and regulatory posture |

The SUIT working group's drafts include a secure method for an IoT device to report on firmware update status, which reflects that status reports themselves should be authenticated rather than trusted blindly.

**Defining "healthy" for the commit gate.** A reasonable health gate for a robot checks:

- Core services and nodes started and stayed up for a soak period.
- Sensors and actuators enumerate and pass a self-test in a safe mode.
- Connectivity to the fleet backend is restored.
- No immediate crash loop, kernel error storm, or watchdog trigger.

Keep the gate cheap and deterministic. Heavy validation belongs in pre-release testing.

### Choosing an Architecture by Device Class

| Device class | Example | Suggested pattern |
| --- | --- | --- |
| Microcontroller (RTOS) | Motor drive, battery management, safety MCU | Dual-slot bootloader with test and confirm, signed images, manifest standard where practical, updated through the host or a gateway |
| Embedded Linux module | i.MX or Jetson-class compute board | A/B rootfs (Mender, RAUC, SWUpdate) plus containers or components for applications |
| x86 industrial PC | AMR main computer | A/B or image-based OS deployments, containerized workloads, verified boot |
| Multi-processor robot | Main compute plus several controllers | Uptane-style primary and subordinate coordination, compatibility manifests |
| Intermittently connected or air-gapped site | Mines, ships, secure facilities | Signed offline bundles plus local update server, long metadata validity windows with explicit policy |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Single-slot in-place updates | Bricked robots after power loss | A/B, OSTree, or recovery partition |
| Auto-committing without a health gate | A broken update becomes permanent | Explicit post-boot confirmation |
| Trusting the transport (TLS only) | One compromised CDN or mirror can push malicious updates | Sign payloads and metadata, verify on device |
| No anti-rollback | Attackers re-install vulnerable versions | Monotonic counters, sequence numbers |
| One online key signs everything | One breach compromises the fleet | Role separation, offline root, thresholds |
| No metadata expiry or trusted time | Freeze attacks hide updates | Expiry plus secure time |
| Time-based rollout widening only | Defects reach the whole fleet before they surface | Health-gated stages with abort criteria |
| Homogeneous canary | Misses hardware-specific defects | Stratify by revision and site |
| Updating while operating | Safety incidents, mission failures | Local precondition enforcement |
| Irreversible data migration with new code | Rollback cannot read data | Expand and contract |
| Updater cannot update itself | Bug fixes blocked fleet-wide | Small stable agent, tested self-update path, rollback for the agent |
| Retries without abort limits | Cost and load storms | Backoff with jitter, abort criteria |
| No inventory of installed versions | Cannot prove compliance or target fixes | Version reporting on every check-in |

### Hands-On Lab

1. Build or obtain a Linux image with an A/B partition layout and boot-count support for your board (or a QEMU target).
2. Install a client (RAUC, SWUpdate, or Mender) and produce a signed update bundle for version 1.1.
3. Install the bundle to the inactive slot, reboot, and confirm only after a scripted health check.
4. Inject failures: corrupt the payload, kill power mid-write, make the health check fail, and verify the device falls back each time.
5. Craft a bundle with a lower sequence number and confirm the agent rejects it as a rollback.
6. Expire the metadata and confirm rejection (using a controllable trusted time source).
7. Set up a two-ring rollout (canary, general) in your orchestrator with abort thresholds, then deliberately ship a failing build to the canary and watch the abort trigger.
8. Add precondition enforcement (battery and docked state) to the agent and verify an update request is deferred while the simulated robot is "moving."

### Verification Notes

Items checked against sources during preparation:

- Uptane purpose, repository roles (Director and Image), ECU and vehicle version manifests, time server, delta image handling, and the existence of v1.2.0 of the standard.
- IETF SUIT: RFC 9019 (April 2021), RFC 9124 information model, manifest and report drafts' status in the datatracker listing consulted.
- A/B support across Mender, RAUC, and SWUpdate, RAUC's streaming and adaptive features, and libostree's description, from conference session descriptions.
- AWS IoT Jobs rollout, abort, timeout, retry, and scheduling configuration concepts, including the 1-minute-to-7-day timeout bound.
- Greengrass failure-handling policy values and default, and component update notification behavior.
- CRA application dates and update-related obligations, from law-firm and industry summaries.

**Not verified in this session; confirm before relying on them:**

- Exact RAUC configuration and manifest syntax shown, and the `verity` bundle format key.
- Details of U-Boot boot-count variables, systemd-boot boot counting, and MCUboot semantics (based on established documentation, not re-fetched).
- AWS `create-job` field names and the presigned-URL placeholder syntax (the concepts were verified in the documentation, but the exact JSON field names are from prior knowledge).
- Whether the SUIT manifest has since been published as an RFC.
- The precise CRA minimum support-period wording (sources differ), and whether your product is in scope.
- Applicability of specific functional-safety standards to your robot category.
- The canary and rollout formulas are simplified models and have not been validated against any specific orchestrator.

**Conclusion**

A robust OTA architecture rests on a few invariants: updates are **signed and verified on the device**, installation is **atomic or recoverable**, a new version is **committed only after it proves healthy**, rollouts are **staged and automatically abortable**, and the whole path respects **robot safety state**. A/B slots, image-based deployments, containers, and MCU dual-slot bootloaders are building blocks you combine per device class, wrapped by an orchestrator that treats fleet health as the gate for each stage. Standards and frameworks (TUF, Uptane, SUIT) provide proven trust models, and regulation such as the CRA makes a mature update capability a compliance matter as well as an engineering one.

**Next Steps**

- Pick a reference stack for your primary device class and complete the lab, including every failure-injection case.
- Define your health gate and your rollout abort thresholds with data from pre-production robots.
- Write the key-management plan: root key ceremony, role keys, rotation, and revocation.
- Add update precondition enforcement tied to your robot safety state.
- Review CRA applicability and update-support commitments with your compliance team.

**Related Topics**

- Secure boot, measured boot, and hardware roots of trust (TPM, secure elements, OTP fuses)
- The Update Framework (TUF) and Uptane metadata roles in depth
- IETF SUIT manifests and firmware encryption
- MCUboot and microcontroller update flows
- Yocto, Buildroot, and Nix image build pipelines for update-ready images
- Container supply-chain security (image signing, SBOMs, provenance attestations)
- Delta update algorithms (bsdiff, xdelta, casync, OSTree static deltas)
- Fleet device management protocols (LwM2M, MQTT-based device shadows and jobs)
- Release engineering for ROS 2 systems and compatibility testing
- Hardware-in-the-loop and simulation-based release gating
- Incident response and emergency patch procedures for fielded fleets