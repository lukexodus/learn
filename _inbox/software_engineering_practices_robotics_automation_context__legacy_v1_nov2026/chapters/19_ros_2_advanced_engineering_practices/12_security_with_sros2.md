## Security with SROS2


### Overview

SROS2 (Secure ROS 2) is the set of tools, conventions, and middleware integrations that bring authentication, access control, and encryption to ROS 2 graphs. It is built on the **DDS-Security** specification from the OMG. ROS 2 nodes communicate over DDS (or a DDS-like RMW layer), so securing the ROS 2 graph means securing the underlying DDS participants.

SROS2 provides:

- **Authentication**: only participants holding a certificate signed by a trusted Identity CA may join the graph.
- **Access control**: a signed permissions document declares which topics, services, and actions each participant may publish, subscribe, call, or serve.
- **Cryptography**: discovery traffic, metadata, and data payloads can be signed or encrypted.
- **Tooling**: the `ros2 security` CLI verbs and the `sros2` package generate keystores, enclaves, and signed artifacts.

**Key Points**

- Security is implemented in the RMW and DDS layer, not in your application code. Nodes need no code changes to run secured.
- Security is enabled through environment variables and a keystore directory on disk.
- Each security identity is called an **enclave**. All nodes in one process (one ROS context, one DDS participant) share one enclave.
- Behavior and CLI details vary across ROS 2 distributions and RMW implementations, so verify against your target distribution's documentation.

### Threat Model

| Threat | Mitigation | Covered by SROS2 |
| --- | --- | --- |
| Rogue node joins the network and publishes commands | PKI-based authentication (Identity CA) | Yes |
| Authenticated node accesses topics it should not | Signed permissions (Permissions CA), default `DENY` | Yes |
| Eavesdropping on the LAN or Wi-Fi | Payload and discovery encryption (AES-GCM) | Yes |
| Tampering or replay of messages | Message authentication codes (GMAC) | Yes |
| Compromised host with a valid private key | Not preventable by SROS2 | No |
| Physical access to the robot, key extraction | Disk encryption, secure boot, TPM/HSM | No (system-level) |
| Supply-chain compromise of dependencies | SBOMs, signed packages, CI scanning | No |
| Denial of service by flooding | Network segmentation, rate limiting | Partial |

**Key Points**

- SROS2 secures the communication plane only. A complete robotics security posture also needs OS hardening, network segmentation, secrets management, and update integrity.
- A node holding a valid enclave key is trusted to the extent its permissions allow. Least-privilege policy design is the main defense against a compromised node.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>SROS2 Layered Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">SROS2 Layered Architecture (svg_diagram)</text>
<rect x="30" y="50" width="440" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="250" y="82" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Application nodes (rclcpp / rclpy)</text>
<rect x="30" y="118" width="440" height="52" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="250" y="150" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">rcl: reads ROS_SECURITY_* env and --enclave</text>
<rect x="30" y="186" width="440" height="52" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="250" y="218" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">rmw implementation (Fast DDS / Cyclone DDS / Connext)</text>
<rect x="30" y="254" width="440" height="136" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="250" y="278" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">DDS-Security plugins</text>
<text x="250" y="304" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Authentication: PKI-DH (X.509, ECDSA)</text>
<text x="250" y="326" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Access Control: signed governance + permissions</text>
<text x="250" y="348" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Cryptography: AES-GCM / GMAC</text>
<text x="250" y="370" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Logging and Data Tagging (optional)</text>
<rect x="520" y="118" width="210" height="272" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="625" y="142" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Keystore (on disk)</text>
<text x="625" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">public/ CA certificates</text>
<text x="625" y="194" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">private/ CA keys (offline)</text>
<text x="625" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">enclaves/ per-enclave files:</text>
<text x="625" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">cert.pem, key.pem</text>
<text x="625" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">governance.p7s</text>
<text x="625" y="284" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">permissions.p7s</text>
<line x1="520" y1="210" x2="470" y2="150" stroke="#15803d" stroke-width="2" />
<line x1="520" y1="300" x2="470" y2="320" stroke="#15803d" stroke-width="2" />
</svg>

The runtime path works as follows:

1. A process starts with `ROS_SECURITY_ENABLE=true` and a keystore path.
2. `rcl` resolves the node's enclave (from `--enclave` or the default) and locates its directory in the keystore.
3. The RMW passes the file paths for the CA certificates, enclave certificate, private key, governance, and permissions to the DDS participant as security QoS properties.
4. During discovery, DDS participants run the authentication handshake, validate each other's certificates, verify signed permissions, and derive shared keys for encryption.

### Core Concepts

**Certificate Authorities**

| Authority | Purpose |
| --- | --- |
| Identity CA | Signs enclave certificates. Establishes who a participant is. |
| Permissions CA | Signs governance and permissions documents. Establishes what a participant may do. |

In a default SROS2 keystore, a single CA key pair is used for both roles. Separate CAs can be used in production for separation of duties, but verify the tooling support in your target release.

**Governance Document**

The governance document (`governance.xml`, signed to `governance.p7s`) applies domain-wide rules to all participants:

- Whether unauthenticated participants are allowed
- Whether join access control is enforced
- The protection level (`NONE`, `SIGN`, or `ENCRYPT`) for RTPS messages, discovery, liveliness, metadata, and data

**Permissions Document**

The permissions document (`permissions.xml`, signed to `permissions.p7s`) is per-enclave. It grants specific publish, subscribe, and related rights on DDS topics, with a `default` of `DENY`.

**Enclave**

An enclave is a security identity: a certificate, a private key, and the signed permissions bound to that certificate's subject name. It is named by a path-like string such as `/robot1/navigation`.

**Key Points**

- Security is applied per DDS participant, so all nodes in one process, including composable nodes in one container, share the same enclave and the same permissions.
- To give two components different privileges, run them in separate processes with separate enclaves.

### Keystore Layout

A generated keystore has roughly this structure (exact file names and symlink structure vary by `sros2` and ROS 2 release):

```text
sros2_keystore/
├── public/
│   ├── ca.cert.pem
│   ├── identity_ca.cert.pem
│   └── permissions_ca.cert.pem
├── private/
│   ├── ca.key.pem
│   ├── identity_ca.key.pem
│   └── permissions_ca.key.pem
└── enclaves/
    ├── governance.xml
    ├── governance.p7s
    └── robot1/
        └── navigation/
            ├── cert.pem
            ├── key.pem
            ├── identity_ca.cert.pem
            ├── permissions_ca.cert.pem
            ├── governance.p7s
            ├── permissions.xml
            └── permissions.p7s
```

**Key Points**

- The `private/` directory holds CA keys. Keep it offline or on a build/provisioning host and never deploy it to robots.
- A robot needs only the `public/` material and the `key.pem` and `cert.pem` of its own enclaves, so distribute per-enclave directories rather than the whole keystore.

### Environment Variables

| Variable | Purpose |
| --- | --- |
| `ROS_SECURITY_ENABLE` | `true` turns security on. Default is off. |
| `ROS_SECURITY_STRATEGY` | `Enforce` fails if security artifacts are missing or invalid. `Permissive` falls back to unsecured. |
| `ROS_SECURITY_KEYSTORE` | Path to the keystore root. |
| `ROS_SECURITY_ENCLAVE_OVERRIDE` | Overrides the enclave for a process (useful for CLI tools). |

Older distributions used different variable names, such as `ROS_SECURITY_ROOT_DIRECTORY` and `ROS_SECURITY_NODE_DIRECTORY`, so check your distribution's documentation.

**Key Points**

- Always use `Enforce` in production. `Permissive` can silently run a node unsecured if the keystore path is wrong, which is a common misconfiguration.

### Provisioning Workflow

```mermaid
flowchart TD
    A[Create keystore: CA keys and certificates] --> B[Define policy XML per enclave]
    B --> C[Create enclave: key pair and CA-signed certificate]
    C --> D[Create permission: compile policy to permissions.xml and sign to .p7s]
    D --> E[Sign governance.xml to governance.p7s]
    E --> F[Distribute public/ and per-enclave files to robot]
    F --> G[Set ROS_SECURITY_* env vars]
    G --> H[Launch nodes with --enclave]
    H --> I[Validate: authorized nodes communicate, unauthorized are rejected]
```

### CLI Walkthrough

**Example**

```bash
# 1. Create the keystore (CA keys, certificates, signed default governance)
ros2 security create_keystore ~/sros2_keystore

# 2. Create an enclave for each security identity
ros2 security create_enclave ~/sros2_keystore /talker_listener/talker
ros2 security create_enclave ~/sros2_keystore /talker_listener/listener

# 3. Write or generate a policy file, then compile and sign permissions
ros2 security create_permission ~/sros2_keystore /talker_listener/talker talker_policy.xml
ros2 security create_permission ~/sros2_keystore /talker_listener/listener listener_policy.xml

# 4. Run with security enabled
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce

ros2 run demo_nodes_cpp talker   --ros-args --enclave /talker_listener/talker
ros2 run demo_nodes_cpp listener --ros-args --enclave /talker_listener/listener
```

Other verbs include:

- `generate_policy`: builds a policy file by introspecting a running graph
- `generate_artifacts`: creates enclaves and permissions in bulk from policy files
- `list_enclaves`: lists enclaves in a keystore

Verb availability varies across releases, so run `ros2 security --help`.

**Bulk generation example**

```bash
ros2 security generate_artifacts \
  -k ~/sros2_keystore \
  -e /robot1/navigation /robot1/perception \
  -p policies/navigation.policy.xml policies/perception.policy.xml
```

### Policy Authoring

The SROS2 policy format is a high-level XML schema that `create_permission` compiles into the lower-level DDS-Security `permissions.xml`.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<policy version="0.2.0"
        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
        xsi:noNamespaceSchemaLocation="http://design.ros2.org/schemas/policy.xsd">
  <enclaves>
    <enclave path="/robot1/navigation">
      <profiles>
        <profile ns="/robot1" node="nav_controller">
          <topics publish="ALLOW">
            <topic>cmd_vel</topic>
            <topic>rosout</topic>
          </topics>
          <topics subscribe="ALLOW">
            <topic>scan</topic>
            <topic>odom</topic>
            <topic>parameter_events</topic>
          </topics>
          <services reply="ALLOW">
            <service>nav_controller/get_parameters</service>
            <service>nav_controller/set_parameters</service>
          </services>
          <actions call="ALLOW">
            <action>navigate_to_pose</action>
          </actions>
        </profile>
      </profiles>
    </enclave>
  </enclaves>
</policy>
```

This is a trimmed illustration. A real node needs permissions for its implicit infrastructure, including `rosout`, `parameter_events`, and the parameter services. Running `ros2 security generate_policy` against a live graph produces a complete starting point.

**Policy design principles**

- Grant only the topics, services, and actions each enclave needs (least privilege).
- Treat command topics such as `cmd_vel` as privileged. Only the controller enclave should publish them.
- Review generated policies rather than accepting them blindly, because introspection captures whatever the graph does, including unintended access.
- Keep policy XML in version control and treat it as code.

### DDS Topic Name Mapping

The compiled `permissions.xml` uses DDS-level names, which differ from ROS names:

| ROS entity | DDS topic name |
| --- | --- |
| Topic `/chatter` | `rt/chatter` |
| Service request for `/add_two_ints` | `rq/add_two_ints/Request` (also the `Reply` counterpart `rr/...`) |
| Action goal service | `rq/.../_action/send_goalRequest` |

The policy compiler handles this mapping. Knowing it is useful when you inspect or debug the compiled permissions.

### Governance Customization

The default governance generated by `create_keystore` is typically a reasonable baseline. A representative structure is shown below, but this is illustrative and defaults vary by release.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<dds xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
     xsi:noNamespaceSchemaLocation="http://www.omg.org/spec/DDS-Security/20170801/omg_shared_ca_domain_governance.xsd">
  <domain_access_rules>
    <domain_rule>
      <domains><id>0</id></domains>
      <allow_unauthenticated_participants>false</allow_unauthenticated_participants>
      <enable_join_access_control>true</enable_join_access_control>
      <rtps_protection_kind>ENCRYPT</rtps_protection_kind>
      <discovery_protection_kind>ENCRYPT</discovery_protection_kind>
      <liveliness_protection_kind>ENCRYPT</liveliness_protection_kind>
      <topic_access_rules>
        <topic_rule>
          <topic_expression>*</topic_expression>
          <enable_discovery_protection>true</enable_discovery_protection>
          <enable_liveliness_protection>true</enable_liveliness_protection>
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

After editing `governance.xml`, it must be re-signed (producing `governance.p7s`) using the Permissions CA, and re-distributed. Participants refuse unsigned or incorrectly signed governance files.

Relaxing protection per topic (for example `SIGN` rather than `ENCRYPT` for high-rate sensor streams) is possible with finer `topic_rule` expressions. [Inference] This may reduce CPU overhead on constrained hardware, but you should benchmark on your own platform.

### Cryptographic Primitives

| Function | Typical mechanism |
| --- | --- |
| Identity certificates | X.509 with ECDSA (prime256v1 / P-256) |
| Key agreement | Diffie-Hellman handshake (DDS `PKI-DH` authentication plugin) |
| Payload protection | AES-GCM (encrypt and authenticate) or GMAC (authenticate only) |
| Document signing | S/MIME signatures (`.p7s`) over governance and permissions |

The exact key sizes, cipher suites, and supported curves depend on the DDS vendor and `sros2` release.

### RMW Implementation Support

| RMW | SROS2 support |
| --- | --- |
| `rmw_fastrtps_cpp` | Supported through Fast DDS security plugins |
| `rmw_cyclonedds_cpp` | Supported through Cyclone DDS security plugins (build or package must include them) |
| `rmw_connextdds` | Supported through RTI Connext security libraries (separate licensing and installation) |
| `rmw_zenoh_cpp` | Uses a separate transport-level mechanism (TLS/mTLS via Zenoh configuration), not DDS-Security. [Unverified] Details may differ by release. |

Confirm that your chosen RMW build includes security support before designing around SROS2. If it does not, the node fails in `Enforce` mode.

### Launch and Deployment Integration

**Python launch file**

```python
from launch import LaunchDescription
from launch.actions import SetEnvironmentVariable
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        SetEnvironmentVariable('ROS_SECURITY_KEYSTORE', '/opt/robot/keystore'),
        SetEnvironmentVariable('ROS_SECURITY_ENABLE', 'true'),
        SetEnvironmentVariable('ROS_SECURITY_STRATEGY', 'Enforce'),
        Node(
            package='demo_nodes_cpp',
            executable='talker',
            name='talker',
            ros_arguments=['--enclave', '/talker_listener/talker'],
            output='screen',
        ),
        Node(
            package='demo_nodes_cpp',
            executable='listener',
            name='listener',
            ros_arguments=['--enclave', '/talker_listener/listener'],
            output='screen',
        ),
    ])
```

**Containerized deployment**

```bash
docker run --rm --network host \
  -v /secure/robot1/enclaves:/keystore/enclaves:ro \
  -v /secure/robot1/public:/keystore/public:ro \
  -e ROS_SECURITY_KEYSTORE=/keystore \
  -e ROS_SECURITY_ENABLE=true \
  -e ROS_SECURITY_STRATEGY=Enforce \
  my_robot_image:latest \
  ros2 run demo_nodes_cpp talker --ros-args --enclave /talker_listener/talker
```

**Key Points**

- Mount keystores read-only, and mount only the enclaves a container needs.
- Never bake `private/` CA keys or enclave keys into container images.
- In Kubernetes, store enclave material in Secrets and mount it as files.

### Provisioning Automation

A provisioning script for a robot fleet, run on a trusted build host:

```python
#!/usr/bin/env python3
"""Generate per-robot keystore artifacts from policy files."""
import subprocess
import sys
from pathlib import Path

ROBOTS = ["robot1", "robot2"]
COMPONENTS = ["navigation", "perception"]
POLICY_DIR = Path("policies")
OUT_DIR = Path("keystores")


def run(cmd):
    print("+", " ".join(cmd))
    subprocess.run(cmd, check=True)


def main():
    for robot in ROBOTS:
        keystore = OUT_DIR / robot
        run(["ros2", "security", "create_keystore", str(keystore)])
        enclaves = [f"/{robot}/{c}" for c in COMPONENTS]
        policies = [str(POLICY_DIR / f"{c}.policy.xml") for c in COMPONENTS]
        run([
            "ros2", "security", "generate_artifacts",
            "-k", str(keystore),
            "-e", *enclaves,
            "-p", *policies,
        ])
    print("Provisioning complete. Keep each keystore's private/ directory offline.")


if __name__ == "__main__":
    sys.exit(main())
```

Per-robot keystores mean that compromising one robot does not expose the identity of another. Alternatively, a single shared CA can sign all robots' enclaves if you need cross-robot communication, so the model you choose depends on whether robots must talk to each other.

### Validation and Testing

**Example**

```bash
# Terminal A: secured talker
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run demo_nodes_cpp talker --ros-args --enclave /talker_listener/talker

# Terminal B: unsecured listener (should receive nothing)
unset ROS_SECURITY_ENABLE
ros2 run demo_nodes_cpp listener

# Terminal C: secured listener with correct enclave (should receive messages)
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
ros2 run demo_nodes_cpp listener --ros-args --enclave /talker_listener/listener
```

**Output**

- Terminal B prints nothing, because the unsecured participant cannot authenticate or decrypt.
- Terminal C prints received messages, because the enclave's permissions allow subscribing to `chatter`.

Behavior may vary by RMW and release. Always confirm in your own environment.

**Additional validation techniques**

- **Negative tests**: remove the `subscribe` permission for `chatter` from the listener policy, regenerate, and confirm the listener receives nothing.
- **Packet capture**: with `ENCRYPT` protection, a capture of RTPS traffic should not expose readable payloads.
- **CI checks**: lint policy XML against its schema and run a smoke test with `Enforce` to catch missing permissions early.
- **Expiry audit**: schedule checks on certificate and permissions `not_after` dates.

### CLI Introspection Under Security

Tools like `ros2 topic list` and `ros2 topic echo` are themselves ROS nodes. In an enforced environment:

- They need a valid enclave and permissions, or they will not see the secured graph. You can point them at an enclave with `ROS_SECURITY_ENCLAVE_OVERRIDE`.
- The ROS 2 daemon inherits the environment of the shell that started it, so stale daemons may run without security. Use `ros2 daemon stop` and restart it, or pass `--no-daemon`.

```bash
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
export ROS_SECURITY_ENCLAVE_OVERRIDE=/ops/introspection
ros2 daemon stop
ros2 topic list --no-daemon
```

Create a dedicated, narrowly scoped introspection enclave for operators. Do not reuse a robot component's enclave.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Node exits with an enclave or keystore error | Wrong `ROS_SECURITY_KEYSTORE` path or enclave name mismatch | Confirm the enclave directory exists under `enclaves/` and the name matches `--enclave` exactly |
| Node runs but peers do not see it | Different CA, expired certificate, or permissions mismatch | Check certificate validity dates and that both sides share the same Identity and Permissions CA |
| Node runs unsecured unexpectedly | `Permissive` strategy with a bad path | Use `Enforce` |
| Publisher or subscriber silently fails to match | Missing permission for the topic (including implicit ones like `rosout` or parameter services) | Compare the compiled `permissions.xml` against actual topic names, using the `rt/` mapping |
| Handshake or signature error | Governance or permissions edited without re-signing | Re-run signing and redeploy `.p7s` files |
| `ros2 topic list` shows nothing | CLI runs unsecured or the daemon is stale | Restart the daemon with the correct environment |
| Security options ignored | RMW build lacks security plugins | Verify the RMW package, or rebuild with security support |

### Best Practices

- Use one enclave per logical component or process, scoped to least privilege.
- Always run with `ROS_SECURITY_STRATEGY=Enforce` in production.
- Keep CA private keys offline and rotate on a defined schedule.
- Keep policies in version control and regenerate artifacts through an automated, reviewed pipeline.
- Deploy per-robot key material with read-only mounts and restrictive file permissions (for example `chmod 600` on `key.pem`).
- Combine SROS2 with network controls, such as VLANs, firewalls, and VPN or WireGuard tunnels for fleet traffic, because SROS2 does not cover everything.
- Plan certificate lifetime and rotation before deployment, since expiry on a deployed robot is an operational outage.
- [Inference] Measure latency, CPU, and discovery time with security on, particularly for high-rate or large messages, and tune protection levels per topic if needed.

### Limitations

- Per-process, not per-node, granularity: all nodes in a process share an enclave.
- Operational overhead from key and policy lifecycle management.
- Partial DoS protection only.
- Support and defaults differ across DDS vendors and ROS 2 distributions.
- No built-in revocation mechanism is described in the standard SROS2 workflow. [Unverified] Check your release for CRL support, and otherwise rely on short certificate lifetimes and re-provisioning.

**Conclusion**

SROS2 gives ROS 2 systems a standards-based security layer using DDS-Security. Authentication through an Identity CA, authorization through signed permissions, and encryption through AES-GCM make up its core. Deploying it well is mostly a matter of lifecycle discipline: reproducible provisioning, least-privilege policies, `Enforce` mode, protected private keys, and validation through negative tests.

**Related Topics**

- DDS-Security specification internals (plugin SPI, handshake sequence)
- Certificate lifecycle management and rotation strategies for robot fleets
- Hardware-backed key storage (TPM, HSM, secure elements) for enclave keys
- Network hardening for ROS 2 (VLANs, DDS discovery server, firewalls, VPN)
- Zenoh-based ROS 2 transport security (`rmw_zenoh`, TLS/mTLS)
- Secure ROS 2 deployment in Docker and Kubernetes
- Policy-as-code and CI validation pipelines for SROS2 artifacts
- Secure OTA updates and software supply-chain integrity for robots
- Performance benchmarking of encrypted DDS traffic