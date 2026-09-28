## SROS2 Security Concepts


### Overview

SROS2 (Secure ROS 2) is the security layer built on top of ROS 2's DDS middleware, providing authentication, encryption, and access control for ROS 2 communication. It leverages the **DDS Security specification** (a standard extension to DDS) rather than implementing a bespoke security mechanism, meaning SROS2's guarantees are backed by established, independently specified cryptographic and access-control standards.

### Key Points

- SROS2 secures communication through four DDS Security plugin categories: **authentication**, **access control**, **cryptography**, and **logging**, each independently configurable.
- Security is certificate-based (X.509 public-key infrastructure), requiring a keystore containing per-participant identity and permission certificates, generated via the `sros2` command-line tooling.
- Access control is governed by **XML permission files** specifying exactly which topics/services/actions a given node identity may publish, subscribe, call, or provide.
- SROS2 is **opt-in and node-transparent** — enabling it does not require changing application code, only generating keystores/certificates and setting environment variables that activate the underlying DDS Security plugins.

### DDS Security Plugin Architecture

```mermaid
flowchart TD
    A[DDS Security Framework] --> B[Authentication Plugin]
    A --> C[Access Control Plugin]
    A --> D[Cryptographic Plugin]
    A --> E[Logging Plugin]

    B --> B1[Verifies participant identity via X.509 certificates]
    C --> C1[Enforces permissions: allowed topics/services per identity]
    D --> D1[Encrypts/signs RTPS message payloads]
    E --> E1[Records security-relevant events - auth failures, permission denials]
```

### Public Key Infrastructure Model

SROS2 relies on a Certificate Authority (CA) structure: a root CA signs certificates for individual node/participant identities, and DDS Security validates these certificates during discovery to authenticate peers before allowing communication to proceed.

```mermaid
flowchart TD
    A[Identity CA] -->|signs| B[Robot Node 1 Identity Cert]
    A -->|signs| C[Robot Node 2 Identity Cert]
    D[Permissions CA] -->|signs| E[Robot Node 1 Permissions File]
    D -->|signs| F[Robot Node 2 Permissions File]
    B --> G[Mutual Authentication During Discovery]
    C --> G
```

### Keystore Generation

The `sros2` package provides CLI tooling to bootstrap a keystore and generate per-node identities:

```bash
# Create a new keystore (generates Identity CA and Permissions CA)
ros2 security create_keystore ~/sros2_keystore

# Generate identity/key material for a specific node/enclave
ros2 security create_key ~/sros2_keystore /robot1/driver_node

# Generate a permissions file from an XML policy template
ros2 security create_permission ~/sros2_keystore /robot1/driver_node policy.xml
```

The resulting keystore directory contains per-enclave certificates, private keys, and governance/permissions files organized by the ROS 2 **enclave** concept (a named security identity, typically mapped to a node or namespace).

### Governance File

A single **governance file**, signed by the Permissions CA and shared across the whole security domain, defines domain-wide security policy defaults:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<dds xmlns="http://www.eprosima.com">
  <domain_access_rules>
    <domain_rule>
      <domains><id>0</id></domains>
      <allow_unauthenticated_participants>false</allow_unauthenticated_participants>
      <enable_join_access_control>true</enable_join_access_control>
      <discovery_protection_kind>ENCRYPT</discovery_protection_kind>
      <liveliness_protection_kind>ENCRYPT</liveliness_protection_kind>
      <rtps_protection_kind>ENCRYPT</rtps_protection_kind>
      <topic_access_rules>
        <topic_rule>
          <topic_expression>*</topic_expression>
          <enable_discovery_protection>true</enable_discovery_protection>
          <enable_read_access_control>true</enable_read_access_control>
          <enable_write_access_control>true</enable_write_access_control>
          <metadata_protection_kind>ENCRYPT</metadata_protection_kind>
          <data_protection_kind>ENCRYPT</data_protection_kind>
        </topic_rule>
      </topic_access_rules>
    </domain_rule>
  </domain_access_rules>
</dds>
```

Key governance settings determine baseline protection kinds applied across the domain unless overridden per-topic:

| Protection Kind | Meaning |
| --- | --- |
| `NONE` | No cryptographic protection |
| `SIGN` | Data integrity/authenticity via signature, not confidentiality |
| `ENCRYPT` | Full encryption, providing both integrity and confidentiality |

### Permissions Files

Per-identity XML permission files define fine-grained, allow-listed access to specific topics/services/actions:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<dds>
  <permissions>
    <grant name="robot1_driver_node">
      <subject_name>CN=/robot1/driver_node</subject_name>
      <validity>
        <not_before>2026-01-01T00:00:00</not_before>
        <not_after>2027-01-01T00:00:00</not_after>
      </validity>
      <allow_rule>
        <domains><id>0</id></domains>
        <publish>
          <topics><topic>rt/robot1/odom</topic></topics>
        </publish>
        <subscribe>
          <topics><topic>rt/robot1/cmd_vel</topic></topics>
        </subscribe>
      </allow_rule>
      <default>DENY</default>
    </grant>
  </permissions>
</dds>
```

The `<default>DENY</default>` element enforces a **default-deny** posture: any topic/service not explicitly allow-listed is inaccessible to that identity, following the principle of least privilege.

### Enabling SROS2 at Runtime

Activation is controlled via environment variables pointing to the keystore and enabling security enforcement, requiring no source-code changes to existing nodes:

```bash
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce

ros2 run my_robot_pkg driver_node
```

| Environment Variable | Purpose |
| --- | --- |
| `ROS_SECURITY_KEYSTORE` | Path to the keystore directory containing certificates/permissions |
| `ROS_SECURITY_ENABLE` | Master toggle for DDS Security activation |
| `ROS_SECURITY_STRATEGY` | `Enforce` (fail closed if security material is missing/invalid) or `Permissive` (fall back to unsecured communication with a warning if security material is unavailable) |

[Inference] `Permissive` mode is generally intended as a migration aid for incrementally securing an existing fleet rather than a recommended production posture, since it allows silent fallback to unsecured communication if security material is misconfigured or missing for a given participant.

### Enclaves

An **enclave** is SROS2's unit of security identity — typically, though not strictly required to be, one enclave per node or per logical group of nodes sharing the same trust level (e.g. one enclave per robot namespace). Multiple nodes can share a single enclave's identity if they are trusted to the same degree and don't require independently distinguishable permissions.

```mermaid
flowchart TD
    A[Keystore] --> B[Enclave: /robot1]
    A --> C[Enclave: /robot2]
    A --> D[Enclave: /fleet_manager]
    B --> B1[driver_node, localization_node share this identity]
    C --> C1[driver_node, localization_node share this identity]
```

### Performance and Operational Considerations

Enabling DDS Security introduces cryptographic overhead — encryption/decryption of message payloads and signature verification during discovery — with a measurable but generally modest CPU and latency cost depending on message size/frequency and chosen protection kinds.

[Inference] The performance cost of SROS2 is highly dependent on the specific protection kinds selected (e.g. `ENCRYPT` on high-frequency, large-payload topics costs more than `SIGN`-only or leaving low-sensitivity topics at `NONE`), so governance/permission files are often tuned per-topic to balance security posture against real-time performance requirements rather than applying maximum protection uniformly.

### Common Issues

- **Nodes fail to discover each other after enabling security**: certificate/permission mismatch, expired validity windows in permission files, or a governance file not matching the domain ID in use — check DDS Security plugin logs (often verbose and diagnostic when authentication/access-control failures occur).
- **Permission denied for a topic the node should have access to**: the XML permission file's `allow_rule` topic expression doesn't match the actual RTPS topic name (note the `rt/` prefix convention used internally for ROS 2 topics in DDS) — verify exact naming.
- **`Permissive` mode masking a real misconfiguration**: since permissive mode silently falls back to unsecured communication, a certificate/permission error can go unnoticed; use `Enforce` mode during testing to surface security configuration errors explicitly.
- **High latency/CPU load after enabling full encryption**: consider selectively reducing protection kind (e.g. `SIGN` instead of `ENCRYPT`) for high-frequency, less-sensitive topics rather than applying maximum protection domain-wide.

**Related Topics**

- DDS Security specification internals (authentication handshake, key exchange)
- Access control policy design and least-privilege permission file authoring
- SROS2 keystore management and certificate rotation/expiry handling
- Namespacing Strategies for Robot Fleets as it relates to enclave organization
- Performance tuning of DDS Security protection kinds for real-time topics