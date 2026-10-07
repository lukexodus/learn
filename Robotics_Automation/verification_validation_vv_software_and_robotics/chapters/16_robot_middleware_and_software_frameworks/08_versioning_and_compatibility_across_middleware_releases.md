## Versioning and Compatibility Across Middleware Releases

### Overview

Versioning and compatibility management addresses how robot software systems remain correct and interoperable as their underlying middleware (e.g., ROS 2 distributions, DDS implementations, message/interface definitions) evolves over time. Because a robot system typically depends on multiple independently-versioned layers — the middleware framework itself, third-party packages, and custom application code — version mismatches are a persistent and often underestimated source of integration failure. For Verification & Validation (V&V), versioning is not merely a configuration-management housekeeping concern: an undetected incompatibility between middleware versions can silently alter message semantics, timing behavior, or QoS defaults in ways that invalidate previously-passed test results.

### Categories of Compatibility

**API Compatibility**

Whether code written against one middleware version compiles and links correctly against another — governed by whether the middleware follows semantic versioning (breaking changes only in major version increments) and how rigorously that convention is enforced in practice.

**ABI (Application Binary Interface) Compatibility**

Whether pre-compiled binaries built against one middleware version can run correctly against a different version without recompilation — particularly relevant for systems mixing pre-built vendor binaries with custom-compiled code, since ABI breakage can cause failures that do not appear at compile time at all.

**Wire/Protocol Compatibility**

Whether nodes running different middleware versions (or different DDS vendor implementations) can successfully discover each other and exchange messages over the network — distinct from API/ABI compatibility, since two nodes could each compile and run correctly in isolation while being unable to communicate with each other.

**Message/Interface Definition Compatibility**

Whether a message, service, or action type definition can evolve (e.g., adding a field) while remaining compatible with nodes built against the older definition — governed by the middleware's serialization format and its support (or lack thereof) for schema evolution.

```mermaid
flowchart TD
    subgraph Layers["Compatibility Layers"]
        API["API Compatibility - Source Code Level"]
        ABI["ABI Compatibility - Binary Level"]
        WIRE["Wire Protocol Compatibility - Network Level"]
        MSG["Message Definition Compatibility - Schema Level"]
    end
    API -.->|Independent Concern| ABI
    ABI -.->|Independent Concern| WIRE
    WIRE -.->|Independent Concern| MSG
```

**Key Points**

- These four compatibility categories are largely independent: a system can be fully API-compatible (code compiles fine after an upgrade) while being wire-incompatible (nodes on the new version cannot talk to nodes on the old version) — assuming compatibility in one category implies compatibility in another is a common and consequential mistake.

### Common Sources of Middleware Version Incompatibility

- **Mixed-version deployments**: some nodes upgraded to a new middleware/distribution version while others remain on an older version, common during staged rollouts or when different teams control different subsystems.
- **DDS vendor mismatches**: different nodes using different underlying DDS implementations (even nominally supporting the "same" middleware version) may exhibit subtle discovery or QoS-default differences.
- **QoS default changes between releases**: a middleware update that changes a default QoS policy can silently alter delivery behavior for any topic that relied on the previous default rather than explicitly specifying it.
- **Deprecated or removed APIs**: a middleware major-version upgrade may remove previously available APIs, requiring application code changes that are easy to miss if the upgrade is treated as "routine."
- **Message definition drift**: independently maintained packages defining overlapping or evolving message types, where a field addition, rename, or type change in one package's release breaks a consumer still expecting the prior definition.
- **Transitive dependency version conflicts**: a middleware package depending on a specific version of a shared library, conflicting with another package's dependency on a different version of the same library.

### Semantic Versioning as a (Partial) Mitigation

Many middleware ecosystems adopt semantic versioning (MAJOR.MINOR.PATCH), where major version increments signal breaking changes, minor increments signal backward-compatible additions, and patch increments signal backward-compatible fixes.

[Inference] While semantic versioning provides a useful signal for anticipating the *likelihood* of breaking changes, it does not substitute for actual compatibility verification, since a "minor" version bump can still introduce an unintended breaking change (a bug in the versioning discipline itself, or a genuinely ambiguous case of whether a change is breaking), and wire-protocol or QoS-default compatibility is not always covered by the same versioning scheme as the API.

### V&V Strategies for Version and Compatibility Management

**Pinned Dependency Verification**

Explicitly pin and document the exact versions of middleware, DDS implementation, and all message/interface packages used in a validated system configuration; treat any deviation from this pinned set as requiring re-validation rather than assuming compatibility.

**Compatibility Matrix Testing**

For systems that must support mixed-version deployments (e.g., during a staged fleet upgrade), explicitly test the specific version combinations that will occur in practice — old-node-talks-to-new-node and vice versa — rather than only testing homogeneous-version configurations.

| Test Scenario | What It Verifies |
| --- | --- |
| All nodes on Version N | Baseline nominal-configuration correctness |
| All nodes on Version N+1 | Post-upgrade nominal-configuration correctness |
| Mixed N / N+1 during rollout | Wire-protocol and message-definition compatibility during transition |
| Node using DDS Vendor A talking to node using DDS Vendor B | Cross-vendor interoperability |

**Message Schema Evolution Testing**

When a message/interface definition changes, explicitly test that: (1) new-definition publishers can still be read by old-definition subscribers (or that the incompatibility is deliberate and documented), and (2) added fields have sensible defaults so that old data (recorded before the change) can still be processed by new code, where backward compatibility is a requirement.

**Regression Testing Against Recorded Data**

Replay previously recorded message traffic (e.g., bag files captured on an older middleware version) against updated software to detect deserialization or semantic-interpretation regressions introduced by the version change.

**Upgrade Rollback Planning and Testing**

Verify that a middleware version upgrade can be rolled back cleanly if a critical incompatibility is discovered post-deployment, including verifying that any persisted state (recorded configuration, logged data) remains usable after rollback.

**Explicit QoS Specification**

Avoid relying on default QoS values, since defaults are a documented source of behavior change across middleware releases; explicitly specifying QoS policies in application code insulates the system from default-value changes introduced by a middleware upgrade.

[Unverified] The specific compatibility guarantees and versioning policies differ meaningfully between middleware ecosystems and even between major versions of the same ecosystem, so any compatibility claim in this domain should be verified against the current official documentation and release notes for the specific middleware version pairing in question, rather than assumed from general versioning principles alone.

### Conclusion

Middleware versioning is a cross-cutting V&V concern precisely because a version change can silently alter behavior at any of several independent layers (API, ABI, wire protocol, message schema) without triggering an obvious build or startup failure. A validated system configuration should be treated as validated for a specific, pinned set of middleware and dependency versions — any change to that set, however minor it appears, warrants deliberate re-validation rather than an assumption of continued compatibility.

**Next Steps**

- Semantic Versioning Practices in Robotics Middleware Ecosystems
- Message/Interface Schema Evolution and Backward Compatibility Design
- Mixed-Version Fleet Upgrade Strategies and Testing
- Dependency Pinning and Reproducible Build Environments for Robotics
- Cross-Vendor DDS Interoperability Testing