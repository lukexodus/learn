## Encrypting DDS Communication

### Overview

Encrypting DDS communication protects the confidentiality and integrity of ROS 2 message traffic against eavesdropping and tampering, implemented through the DDS Security specification's **Cryptographic Plugin**. This operates beneath the topic/service abstraction, encrypting RTPS (Real-Time Publish-Subscribe) protocol payloads and, depending on configuration, discovery and metadata traffic as well.

### Key Points

- Encryption is one of several **protection kinds** configurable per-topic and domain-wide via the governance file, ranging from no protection through signing-only to full encryption.
- The default cryptographic transformation uses **AES-GCM** for authenticated encryption, providing both confidentiality and integrity in a single operation, combined with asymmetric key exchange during the authentication handshake to establish shared session keys.
- Encryption can be applied selectively to **discovery metadata**, **liveliness** messages, and **user data** independently, allowing fine-grained trade-offs between security posture and performance overhead per traffic category.
- Encryption overhead is real but generally modest for typical robotics message sizes; the more significant cost driver is usually message frequency rather than per-message payload size for small control/state messages.

### Protection Kinds

DDS Security defines a protection kind hierarchy applicable to different traffic categories:

| Protection Kind | Confidentiality | Integrity | Relative Cost |
| --- | --- | --- | --- |
| `NONE` | No | No | None |
| `SIGN` | No | Yes (via digital signature) | Low |
| `ENCRYPT` | Yes | Yes (AES-GCM provides both) | Moderate |

These apply independently to several distinct protection categories:

```mermaid
flowchart TD
    A[DDS Security Protection Categories] --> B[discovery_protection_kind]
    A --> C[liveliness_protection_kind]
    A --> D[rtps_protection_kind - overall RTPS message protection]
    A --> E[metadata_protection_kind - per-topic]
    A --> F[data_protection_kind - per-topic payload]
```

### Governance-Level Encryption Configuration

The governance file sets domain-wide and per-topic protection defaults:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<dds xmlns="http://www.eprosima.com">
  <domain_access_rules>
    <domain_rule>
      <domains><id>0</id></domains>
      <allow_unauthenticated_participants>false</allow_unauthenticated_participants>
      <enable_join_access_control>true</enable_join_access_control>
      <discovery_protection_kind>ENCRYPT</discovery_protection_kind>
      <liveliness_protection_kind>SIGN</liveliness_protection_kind>
      <rtps_protection_kind>SIGN</rtps_protection_kind>

      <topic_access_rules>
        <!-- High-sensitivity topic: full encryption -->
        <topic_rule>
          <topic_expression>rt/robot1/camera/*</topic_expression>
          <metadata_protection_kind>ENCRYPT</metadata_protection_kind>
          <data_protection_kind>ENCRYPT</data_protection_kind>
        </topic_rule>

        <!-- High-frequency, low-sensitivity topic: signing only -->
        <topic_rule>
          <topic_expression>rt/robot1/odom</topic_expression>
          <metadata_protection_kind>SIGN</metadata_protection_kind>
          <data_protection_kind>SIGN</data_protection_kind>
        </topic_rule>

        <!-- Default catch-all -->
        <topic_rule>
          <topic_expression>*</topic_expression>
          <metadata_protection_kind>ENCRYPT</metadata_protection_kind>
          <data_protection_kind>ENCRYPT</data_protection_kind>
        </topic_rule>
      </topic_access_rules>
    </domain_rule>
  </domain_access_rules>
</dds>
```

Topic rules are evaluated against topic expressions, allowing specific high-value or sensitive topics (e.g. camera feeds, authentication-adjacent control topics) to receive stronger protection than high-frequency, less sensitive telemetry where the performance cost of full encryption may not be justified.

### Key Exchange and Session Establishment

Encryption keys are not manually configured — they are established automatically during the DDS Security **authentication handshake**, which uses the participants' X.509 certificates to perform a Diffie-Hellman-based key exchange, deriving shared symmetric session keys used by the cryptographic plugin for subsequent AES-GCM encryption/decryption.

```mermaid
sequenceDiagram
    participant A as Participant A
    participant B as Participant B
    A->>B: Authentication Request (certificate)
    B->>A: Authentication Reply (certificate)
    A->>B: Diffie-Hellman key exchange material
    B->>A: Diffie-Hellman key exchange material
    Note over A,B: Both derive shared session key
    A->>B: Encrypted RTPS traffic (AES-GCM)
    B->>A: Encrypted RTPS traffic (AES-GCM)
```

This process occurs transparently at the DDS layer during discovery; application code has no direct interaction with key material.

### Discovery Protection

`discovery_protection_kind` encrypts the discovery metadata itself (participant announcements, endpoint information exchanged during the SPDP/SEDP discovery phases), preventing an eavesdropper from even learning what topics/participants exist on the network without authenticating first — a meaningfully stronger posture than only encrypting user data while leaving discovery traffic in the clear.

### Liveliness Protection

`liveliness_protection_kind` protects the periodic liveliness assertion messages DDS participants exchange to detect peer failure, preventing tampering with these signals (which could otherwise be exploited to trigger false failure detection or mask an actual participant failure).

### Per-Message Overhead

Enabling `ENCRYPT` on the data protection kind adds, per message:

- AES-GCM encryption computation on the publisher side
- An authentication tag and initialization vector appended to the payload (fixed overhead per message, largely independent of payload size)
- Corresponding decryption and tag verification on the subscriber side

[Inference] For typical small robotics control messages (a few hundred bytes or less, at moderate rates), the relative overhead of encryption is dominated more by the fixed per-message cryptographic operation cost than by payload size scaling, meaning very high-frequency, small-payload topics (e.g. high-rate IMU data) may see proportionally more overhead than large, lower-frequency payloads (e.g. periodic map updates) under the same protection kind.

### Selective Encryption Strategy

A common practical pattern balances security against real-time performance needs by tiering protection kinds:

```mermaid
flowchart TD
    A{Topic Sensitivity & Frequency} -->|High sensitivity, low/moderate frequency| B[ENCRYPT]
    A -->|Low sensitivity, high frequency| C[SIGN or NONE]
    A -->|Control-critical, tampering-sensitive, moderate frequency| D[ENCRYPT or SIGN]

    B --> B1[Camera feeds, credentials-adjacent topics, sensitive telemetry]
    C --> C1[High-rate IMU, odometry in trusted local network segments]
    D --> D1[cmd_vel, safety-relevant commands]
```

### Verifying Encryption Is Active

DDS implementations typically expose logging that confirms which protection kinds are actually negotiated and applied per participant/topic:

```bash
# Fast DDS example: enable security-related logging
export FASTDDS_DEFAULT_PROFILES_FILE=security_profile.xml
export FASTRTPS_DEFAULT_LOG_CATEGORY=SECURITY

ros2 run my_robot_pkg driver_node
```

Network-level inspection (e.g. Wireshark on the relevant interface) can also confirm that captured RTPS payloads are opaque ciphertext rather than plaintext ROS message content, providing independent verification beyond trusting configuration alone.

### Interaction with Governance and Permissions

Encryption (via governance's protection kinds) and access control (via permission files) are complementary but distinct: a topic can be both encrypted (preventing eavesdropping) and access-controlled (preventing unauthorized identities from publishing/subscribing at all), and typically both are configured together as part of a coherent security posture rather than relying on either alone.

```mermaid
flowchart LR
    A[Governance File] -->|defines protection kinds| B[Encrypted/Signed RTPS Traffic]
    C[Permissions File] -->|defines who may access| D[Authorized Publish/Subscribe]
    B --> E[Full Security Posture]
    D --> E
```

### Common Issues

- **Participants fail to establish encrypted communication**: certificate/CA mismatch preventing the Diffie-Hellman handshake from completing — verify both participants' certificates were signed by the same Identity CA in the shared keystore.
- **Unexpectedly high CPU usage after enabling encryption fleet-wide**: uniformly applying `ENCRYPT` to all topics regardless of frequency/sensitivity; selectively downgrade high-frequency, low-sensitivity topics to `SIGN` or `NONE` per the governance file's per-topic rules.
- **Encryption appears configured but captured traffic is still plaintext**: governance file not actually loaded/applied (check `ROS_SECURITY_KEYSTORE` path and `ROS_SECURITY_ENABLE`), or `ROS_SECURITY_STRATEGY=Permissive` silently falling back to unsecured communication due to a configuration error elsewhere.
- **Interoperability failure between different DDS vendor implementations**: not all DDS Security plugin implementations are guaranteed fully interoperable across vendors for every configuration combination; verify compatibility when a fleet mixes DDS implementations under the same security domain.

**Related Topics**

- SROS2 Security Concepts and the overall DDS Security plugin architecture
- Access Control and Permissions as the complementary authorization layer
- Governance file authoring and per-topic protection kind tuning
- Authentication handshake internals and certificate/key management
- Real-Time Control Considerations as they relate to cryptographic overhead budgeting