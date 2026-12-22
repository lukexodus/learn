## Security with SROS2


### Overview

SROS2 (Secure ROS 2) is the set of tools and conventions that applies **DDS-Security**, the OMG Data Distribution Service security specification, to ROS 2 graphs. It provides:

- **Authentication**: every participant proves its identity with an X.509 certificate chained to a trusted Certificate Authority (CA).
- **Access control**: signed permission documents define which topics, services, and actions a participant may publish, subscribe, request, or reply to.
- **Cryptography**: discovery and data traffic can be signed or encrypted and authenticated (AES-GCM).

Terms used throughout:

- **DDS (Data Distribution Service)**: the publish/subscribe middleware standard underlying most ROS 2 RMW (ROS Middleware) implementations.
- **RMW**: the abstraction layer between ROS 2 client libraries and a concrete middleware.
- **Participant**: a DDS domain member. In ROS 2, one participant exists per process context, so all nodes in one process share it.
- **Enclave**: the SROS2 name for a security identity (a keystore directory with credentials) that a process adopts. One enclave maps to one DDS participant.
- **Keystore**: a directory tree holding CA certificates, enclave keys, and signed governance/permission documents.
- **Governance**: a signed XML document with domain-wide security rules (what is protected and how).
- **Permissions**: a signed XML document, per enclave, with that participant's allowed publish/subscribe grants.

SROS2 secures the **communication layer**. It does not secure the host, the build pipeline, or application logic.

### Threat Model

| Threat | Addressed by SROS2? | Mechanism / note |
| --- | --- | --- |
| Eavesdropping on topics, services, parameters | Yes | Payload encryption; optional RTPS-level encryption |
| Rogue node joining the graph (no credentials) | Yes | Join access control with `allow_unauthenticated_participants=false` |
| Spoofing a legitimate node | Yes | Certificate-based authentication; private key must stay secret |
| Tampering with messages in transit | Yes | GCM authentication tags (SIGN or ENCRYPT protection kinds) |
| Authenticated node accessing unauthorized topics | Yes | Signed permissions enforced by access-control plugin |
| Discovery metadata leakage (graph structure) | Partly | Requires discovery protection and RTPS protection configured on |
| Compromised process holding valid credentials | No | The attacker inherits that enclave's grants. Mitigate with least privilege and enclave separation |
| Compromised host / root access to keystore | No | Keys are readable by the process owner. Use OS isolation, TPM/HSM where supported |
| Denial of service (flooding, malformed packets) | No (largely) | Use network segmentation, rate limiting, firewalls |
| Supply-chain attacks on packages | No | Out of scope for SROS2 |
| Safety hazards (collisions, runaway motion) | No | SROS2 is not a functional-safety mechanism |

**Design principle:** treat SROS2 as one layer in defense in depth, alongside network segmentation, OS hardening, signed software, and independent safety systems.

### Architecture

DDS-Security defines pluggable service plugins. SROS2 configures them through file paths handed to the RMW at participant creation.

| Plugin (DDS-Security) | Role | SROS2 artifact |
| --- | --- | --- |
| Authentication (`DDS:Auth:PKI-DH`) | Validates identity certificates; establishes shared secrets via Diffie-Hellman | `identity_ca.cert.pem`, `cert.pem`, `key.pem` |
| Access Control (`DDS:Access:Permissions`) | Checks joins and endpoint creation against signed documents | `governance.p7s`, `permissions.p7s`, `permissions_ca.cert.pem` |
| Cryptographic (`DDS:Crypto:AES-GCM-GMAC`) | Encrypts and authenticates data and discovery | Session keys derived at runtime |
| Logging / Data Tagging | Optional | Not commonly used in ROS 2 [Unverified] |

The `.p7s` files are S/MIME-signed XML documents. Signature verification against the permissions CA is what makes the policy tamper-evident.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" font-family="Helvetica, Arial, sans-serif">
<title>SROS2 Trust Model (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">SROS2 Trust Model (svg_diagram)</text>
<rect x="15" y="50" width="270" height="330" rx="8" fill="#fff6e9" stroke="#c9822b" stroke-width="1.5" />
<text x="150" y="72" font-size="13" font-weight="bold" text-anchor="middle" fill="#7a4a0d">Provisioning host (offline)</text>
<rect x="30" y="88" width="240" height="46" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="150" y="108" font-size="11" text-anchor="middle" fill="#111111">Identity CA (private key)</text>
<text x="150" y="124" font-size="10" text-anchor="middle" fill="#333333">signs enclave cert.pem</text>
<rect x="30" y="144" width="240" height="46" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="150" y="164" font-size="11" text-anchor="middle" fill="#111111">Permissions CA (private key)</text>
<text x="150" y="180" font-size="10" text-anchor="middle" fill="#333333">signs governance + permissions</text>
<rect x="30" y="200" width="240" height="46" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="150" y="220" font-size="11" text-anchor="middle" fill="#111111">policy.xml (least privilege)</text>
<text x="150" y="236" font-size="10" text-anchor="middle" fill="#333333">reviewed in version control</text>
<rect x="30" y="256" width="240" height="46" rx="5" fill="#ffffff" stroke="#c9822b" />
<text x="150" y="276" font-size="11" text-anchor="middle" fill="#111111">governance.xml</text>
<text x="150" y="292" font-size="10" text-anchor="middle" fill="#333333">domain-wide protection rules</text>
<text x="150" y="335" font-size="10" text-anchor="middle" fill="#7a4a0d">CA private keys never</text>
<text x="150" y="350" font-size="10" text-anchor="middle" fill="#7a4a0d">leave this host</text>
<rect x="400" y="50" width="230" height="150" rx="8" fill="#effaf0" stroke="#2f8f46" stroke-width="1.5" />
<text x="515" y="72" font-size="13" font-weight="bold" text-anchor="middle" fill="#1b5e2c">Robot A: /factory/arm</text>
<text x="515" y="98" font-size="10" text-anchor="middle" fill="#111111">cert.pem + key.pem</text>
<text x="515" y="116" font-size="10" text-anchor="middle" fill="#111111">identity_ca.cert.pem</text>
<text x="515" y="134" font-size="10" text-anchor="middle" fill="#111111">permissions_ca.cert.pem</text>
<text x="515" y="152" font-size="10" text-anchor="middle" fill="#111111">governance.p7s</text>
<text x="515" y="170" font-size="10" text-anchor="middle" fill="#111111">permissions.p7s</text>
<text x="515" y="190" font-size="10" font-weight="bold" text-anchor="middle" fill="#1b5e2c">1 enclave = 1 DDS participant</text>
<rect x="400" y="230" width="230" height="150" rx="8" fill="#eef4ff" stroke="#3b6bbf" stroke-width="1.5" />
<text x="515" y="252" font-size="13" font-weight="bold" text-anchor="middle" fill="#1d3f7a">Robot B: /factory/vision</text>
<text x="515" y="278" font-size="10" text-anchor="middle" fill="#111111">cert.pem + key.pem</text>
<text x="515" y="296" font-size="10" text-anchor="middle" fill="#111111">identity_ca.cert.pem</text>
<text x="515" y="314" font-size="10" text-anchor="middle" fill="#111111">permissions_ca.cert.pem</text>
<text x="515" y="332" font-size="10" text-anchor="middle" fill="#111111">governance.p7s</text>
<text x="515" y="350" font-size="10" text-anchor="middle" fill="#111111">permissions.p7s</text>
<text x="515" y="370" font-size="10" font-weight="bold" text-anchor="middle" fill="#1d3f7a">only its own grants</text>
<line x1="285" y1="125" x2="400" y2="125" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="285" y1="305" x2="400" y2="305" stroke="#333333" stroke-width="1.5" marker-end="url(#a1)" />
<text x="342" y="115" font-size="9" text-anchor="middle" fill="#333333">per-enclave</text>
<text x="342" y="295" font-size="9" text-anchor="middle" fill="#333333">bundle</text>
<line x1="630" y1="125" x2="730" y2="125" stroke="#333333" stroke-width="1.5" marker-start="url(#a1)" marker-end="url(#a1)" />
<line x1="630" y1="305" x2="730" y2="305" stroke="#333333" stroke-width="1.5" marker-start="url(#a1)" marker-end="url(#a1)" />
<rect x="730" y="95" width="160" height="240" rx="8" fill="#f5f5f5" stroke="#777777" stroke-width="1.5" />
<text x="810" y="120" font-size="12" font-weight="bold" text-anchor="middle" fill="#111111">DDS network</text>
<text x="810" y="150" font-size="10" text-anchor="middle" fill="#333333">1. mutual PKI</text>
<text x="810" y="166" font-size="10" text-anchor="middle" fill="#333333">authentication</text>
<text x="810" y="196" font-size="10" text-anchor="middle" fill="#333333">2. permissions check</text>
<text x="810" y="212" font-size="10" text-anchor="middle" fill="#333333">(join + endpoints)</text>
<text x="810" y="242" font-size="10" text-anchor="middle" fill="#333333">3. key exchange</text>
<text x="810" y="272" font-size="10" text-anchor="middle" fill="#333333">4. AES-GCM protected</text>
<text x="810" y="288" font-size="10" text-anchor="middle" fill="#333333">data and discovery</text>
<text x="450" y="430" font-size="11" text-anchor="middle" fill="#333333">Robots hold only their own enclave plus public certificates; CA private keys stay on the provisioning host.</text>
<text x="450" y="450" font-size="11" text-anchor="middle" fill="#333333">By default SROS2 uses a single CA for both the identity and permissions roles.</text>
</svg>

#### RMW support

| RMW | DDS-Security via SROS2 | Notes |
| --- | --- | --- |
| `rmw_fastrtps_cpp` / `rmw_fastrtps_dynamic_cpp` | Supported | Security plugins ship with Fast DDS in ROS binary packages |
| `rmw_cyclonedds_cpp` | Supported | Cyclone DDS must be built with security enabled; verify your distribution's binaries [Unverified per distribution] |
| `rmw_connextdds` | Supported with vendor plugins | Typically needs RTI Connext Security Plugins under separate licensing [Unverified licensing details] |
| `rmw_zenoh_cpp` | Different mechanism | Not DDS-based. Security uses Zenoh's TLS/mTLS and access-control configuration rather than the SROS2 keystore. Verify the current release documentation [Unverified] |

Check which RMW you actually run with `echo "$RMW_IMPLEMENTATION"` (empty means the distribution default) and confirm security support for that specific implementation and version before designing around it.

### Cryptographic Foundations

**Key agreement.** During the PKI-DH handshake, each participant contributes an ephemeral Diffie-Hellman value. With elliptic-curve Diffie-Hellman over a curve with generator $G$, private scalars $d_A, d_B$ and public points $Q_A = d_A G$, $Q_B = d_B G$, both sides compute the same shared secret:

$$S = d_A Q_B = d_B Q_A = d_A d_B G$$

A key-derivation function turns $S$ and handshake-derived inputs into a shared-secret object used by the cryptographic plugin to protect the key exchange that follows:

$$K = \mathrm{KDF}(S,\ \text{handshake context})$$

**Authenticated encryption.** Payload protection uses AES in Galois/Counter Mode (GCM). For session key $K$, initialization vector $IV$, plaintext $P$, and authenticated-but-unencrypted header data $AAD$, the cipher yields ciphertext $C$ and an authentication tag $T$:

$$(C,\ T) = \mathrm{AES\text{-}GCM}_K(IV,\ P,\ AAD)$$

Receivers recompute the tag and reject the message if it does not match, which provides integrity as well as confidentiality. The `SIGN` protection kind authenticates without encrypting (tag only), and `ENCRYPT` provides both.

**Identity keys.** SROS2 generates elliptic-curve keys (NIST P-256 / `prime256v1`) by default [Unverified for all versions; inspect with `openssl ec -in key.pem -noout -text`].

### Keystore and CLI Workflow

#### Keystore layout

A keystore typically looks like the following. Exact layout may vary by distribution, so inspect your generated tree.

```text
keystore/
├── public/
│   ├── ca.cert.pem
│   ├── identity_ca.cert.pem      (symlink or copy of ca.cert.pem)
│   └── permissions_ca.cert.pem   (symlink or copy of ca.cert.pem)
├── private/
│   ├── ca.key.pem                <-- NEVER deploy to robots
│   ├── identity_ca.key.pem
│   └── permissions_ca.key.pem
└── enclaves/
    ├── governance.xml
    ├── governance.p7s
    └── factory/
        └── arm_controller/
            ├── cert.pem
            ├── key.pem
            ├── identity_ca.cert.pem
            ├── permissions_ca.cert.pem
            ├── governance.p7s
            ├── permissions.xml
            └── permissions.p7s
```

#### Core commands

| Command | Purpose |
| --- | --- |
| `ros2 security create_keystore <dir>` | Create CA keys/certs and a default governance document |
| `ros2 security create_enclave <dir> <enclave>` | Create a key pair and certificate for an enclave, signed by the identity CA |
| `ros2 security create_permission <dir> <enclave> <policy.xml>` | Compile a policy into `permissions.xml`, then sign it into `permissions.p7s` |
| `ros2 security generate_policy <policy.xml>` | Infer a policy from a running (typically unsecured) graph as a starting point |
| `ros2 security list_enclaves <dir>` | List enclaves in a keystore |

Older distributions used `create_key` and `generate_artifacts`. Run `ros2 security -h` to see the verbs your installation provides.

**Example**

```bash
# 1. Provisioning host (offline, trusted)
export ROS_SECURITY_KEYSTORE=~/sros2_demo/keystore
ros2 security create_keystore "$ROS_SECURITY_KEYSTORE"

# 2. One enclave per security identity
ros2 security create_enclave "$ROS_SECURITY_KEYSTORE" /factory/arm_controller
ros2 security create_enclave "$ROS_SECURITY_KEYSTORE" /factory/vision

# 3. Compile the policy into signed permissions for an enclave
ros2 security create_permission "$ROS_SECURITY_KEYSTORE" /factory/arm_controller policy.xml
ros2 security create_permission "$ROS_SECURITY_KEYSTORE" /factory/vision policy.xml
```

Each `create_permission` call selects the `<enclave path="...">` element in the policy file that matches the enclave argument.

### Enclaves

An enclave is selected at process start with the `--enclave` ROS argument:

```bash
ros2 run demo_nodes_cpp talker --ros-args --enclave /factory/arm_controller
```

The enclave path maps directly to a directory under `<keystore>/enclaves/`. Key behaviors:

- **One participant per process context.** Nodes composed into one process (component containers) share one enclave and therefore one set of grants.
- **Granularity is the enclave, not the node.** DDS permissions attach to participants. When a policy lists several `<profile>` elements inside one enclave, the resulting `permissions.xml` grants the **union** of their rules to the whole enclave. A node inside that enclave can use any grant intended for a sibling node.
- **Separate processes can share an enclave** if they intentionally share credentials, but then a compromise of one process exposes the shared key.

**Design rule:** create separate enclaves along trust boundaries (teleoperation, perception, motion control, diagnostics), not per node by default, and avoid co-locating high-privilege and low-privilege nodes in one process.

### Policy Authoring

SROS2 policy files are a compact, ROS-aware XML format. `create_permission` expands them into DDS permissions, including DDS topic-name prefixes for topics, services, and actions, and adds ROS-internal grants that nodes need (such as `rosout`, parameter events, and parameter services).

```xml
<?xml version="1.0" encoding="UTF-8"?>
<policy version="0.2.0"
        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
        xsi:noNamespaceSchemaLocation="http://design.ros2.org/policy/0.2.0/policy.xsd">
  <enclaves>

    <enclave path="/factory/arm_controller">
      <profiles>
        <profile ns="/" node="arm_controller">
          <topics publish="ALLOW">
            <topic>joint_states</topic>
          </topics>
          <topics subscribe="ALLOW">
            <topic>joint_commands</topic>
          </topics>
          <services reply="ALLOW">
            <service>get_status</service>
          </services>
          <actions execute="ALLOW">
            <action>follow_trajectory</action>
          </actions>
        </profile>
      </profiles>
    </enclave>

    <enclave path="/factory/vision">
      <profiles>
        <profile ns="/" node="camera_driver">
          <topics publish="ALLOW">
            <topic>image_raw</topic>
          </topics>
        </profile>
        <profile ns="/" node="detector">
          <topics subscribe="ALLOW">
            <topic>image_raw</topic>
          </topics>
          <topics publish="ALLOW">
            <topic>detections</topic>
          </topics>
          <services request="ALLOW">
            <service>get_status</service>
          </services>
        </profile>
      </profiles>
    </enclave>

  </enclaves>
</policy>
```

**Policy semantics**

| Element / attribute | Meaning |
| --- | --- |
| `<enclave path>` | The enclave these grants belong to |
| `<profile ns node>` | Grouping of grants by node; all profiles in an enclave merge into the same permissions |
| `<topics publish/subscribe>` | Allow publishing or subscribing to the listed topic names |
| `<services request/reply>` | Allow calling or serving the listed services |
| `<actions call/execute>` | Allow acting as an action client or action server |

Anything not allowed is denied, because the generated permissions use a default of `DENY`.

**Bootstrapping a policy.** Run the system once in an unsecured, representative configuration, then capture the observed graph:

```bash
ros2 security generate_policy bootstrap_policy.xml
```

Treat the output as a draft only. It reflects what happened to be running, so it can over-grant (debug nodes, CLI tools) or under-grant (code paths not exercised). Review every line, remove tool and debugging grants, and keep the reviewed file in version control with code-review gates and a schema check (`xmllint --noout --schema policy.xsd policy.xml`, using the XSD shipped with the `sros2` package).

**Topic-name conventions.** Names in the policy are ROS names, so relative names resolve against the profile's namespace and node. Remapping a topic at launch changes the name the participant actually uses, and it must then match a grant. Verify with the actual remapped name.

### Governance

Governance defines domain-wide rules. Defaults produced by `create_keystore` may differ across SROS2 versions, so inspect `governance.xml` rather than assuming.

| Governance setting | Effect | Production guidance |
| --- | --- | --- |
| `allow_unauthenticated_participants` | Whether unauthenticated peers may join | `false` |
| `enable_join_access_control` | Check a joining participant against its permissions | `true` |
| `rtps_protection_kind` | Protect whole RTPS messages (hides submessage structure) | `ENCRYPT` where overhead is acceptable |
| `discovery_protection_kind` | Protect discovery traffic | `ENCRYPT` or `SIGN` |
| `liveliness_protection_kind` | Protect liveliness (heartbeat) messages | `ENCRYPT` or `SIGN` |
| `metadata_protection_kind` (topic) | Protect submessage metadata for a topic | `ENCRYPT` |
| `data_protection_kind` (topic) | Protect payloads for a topic | `ENCRYPT` |
| `enable_read_access_control` / `enable_write_access_control` | Enforce subscribe / publish permissions | `true` |
| `enable_discovery_protection`, `enable_liveliness_protection` (topic) | Protect topic-level discovery/liveliness | `true` |

An illustrative hardened governance document (domain range and values are examples; align them with your `ROS_DOMAIN_ID` usage):

```xml
<?xml version="1.0" encoding="UTF-8"?>
<dds xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
     xsi:noNamespaceSchemaLocation="http://www.omg.org/spec/DDS-SECURITY/20170801/omg_shared_ca_domain_governance.xsd">
  <domain_access_rules>
    <domain_rule>
      <domains>
        <id_range><min>0</min><max>230</max></id_range>
      </domains>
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

After editing `governance.xml`, re-sign it with the permissions CA:

```bash
cd "$ROS_SECURITY_KEYSTORE"
openssl smime -sign -text \
  -in enclaves/governance.xml \
  -out enclaves/governance.p7s \
  -signer public/permissions_ca.cert.pem \
  -inkey private/permissions_ca.key.pem
```

Each enclave then needs the updated `governance.p7s` (copy or symlink, depending on the layout your version generates). Re-running enclave or permission creation may also overwrite governance artifacts in some versions [Unverified], so rebuild keystores from a scripted, repeatable pipeline and diff the result.

### Enabling Security at Runtime

| Environment variable | Values | Meaning |
| --- | --- | --- |
| `ROS_SECURITY_KEYSTORE` | Path | Root of the keystore (or a deployed subset containing the needed enclaves and public certificates) |
| `ROS_SECURITY_ENABLE` | `true` / `false` | Turn security on |
| `ROS_SECURITY_STRATEGY` | `Enforce` / `Permissive` | `Enforce`: fail to start if security artifacts cannot be loaded. `Permissive`: fall back to an unsecured participant |

**Production rule:** always use `Enforce`. `Permissive` mode can silently produce an unsecured process on a missing file or typo, which defeats the purpose.

**Example**

```bash
export ROS_SECURITY_KEYSTORE=/etc/robot/keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce

ros2 run demo_nodes_cpp talker   --ros-args --enclave /factory/arm_controller
ros2 run demo_nodes_cpp listener --ros-args --enclave /factory/vision
```

**Output** (illustrative; exact log text varies by RMW and version). If the permissions file does not grant the topic, the participant is denied at endpoint creation, along the lines of:

```text
[ERROR] [talker]: failed to create publisher: security access control denied topic 'rt/chatter'
```

and a process whose enclave directory is missing or invalid under `Enforce` exits at startup with a security-initialization error rather than running unsecured.

**Common pitfall: CLI tools and the daemon.** `ros2 topic list` and similar commands use the ROS 2 daemon, which inherits the environment of the shell that started it. A daemon started without the security variables is an unsecured participant and cannot see protected endpoints. Stop it (`ros2 daemon stop`), export the security variables, and retry, or pass `--no-daemon`. A CLI tool also needs an enclave with matching permissions to participate, so grant tool enclaves narrowly and only on operator machines.

### Launch Files and Containers

#### Python launch

```python
# launch/secured_cell.launch.py
from launch import LaunchDescription
from launch.actions import SetEnvironmentVariable
from launch_ros.actions import Node


def generate_launch_description():
    return LaunchDescription([
        SetEnvironmentVariable('ROS_SECURITY_KEYSTORE', '/etc/robot/keystore'),
        SetEnvironmentVariable('ROS_SECURITY_ENABLE', 'true'),
        SetEnvironmentVariable('ROS_SECURITY_STRATEGY', 'Enforce'),
        Node(
            package='demo_nodes_cpp',
            executable='talker',
            name='arm_controller',
            ros_arguments=['--enclave', '/factory/arm_controller'],
            output='screen',
        ),
        Node(
            package='demo_nodes_cpp',
            executable='listener',
            name='detector',
            ros_arguments=['--enclave', '/factory/vision'],
            output='screen',
        ),
    ])
```

`SetEnvironmentVariable` applies to the launch context for everything started after it. Place it before the nodes it should affect.

#### Containers

Mount only the enclaves a container needs, read-only, and run as a non-root user.

```yaml
# docker-compose.yml (fragment)
services:
  arm_controller:
    image: registry.example.com/robot/arm:1.4.2
    user: "1001:1001"
    environment:
      ROS_SECURITY_KEYSTORE: /keystore
      ROS_SECURITY_ENABLE: "true"
      ROS_SECURITY_STRATEGY: Enforce
    volumes:
      - ./deploy/arm/keystore:/keystore:ro
    command: >
      ros2 run my_pkg arm_controller
      --ros-args --enclave /factory/arm_controller
```

Use container secret mechanisms (Docker/Kubernetes secrets, or a mounted tmpfs populated at boot) rather than baking keys into images. Images are widely copied and cached, and keys baked into layers persist in them.

### Fleet Provisioning and Operations

```mermaid
flowchart TD
    A[Policy change in version control] --> B[CI: schema validation and review gate]
    B --> C[Provisioning host: offline CA keys]
    C --> D[create_enclave and create_permission per enclave]
    D --> E[Package per-robot bundle: own enclaves + public certs only]
    E --> F[Sign and ship bundle over authenticated channel]
    F --> G[Robot: read-only mount at /etc/robot/keystore]
    G --> H[Start with ROS_SECURITY_STRATEGY=Enforce]
    H --> I[Monitor certificate and permissions expiry]
    I -->|renewal window| C
```

#### Provisioning rules

- **Keep CA private keys offline** (an air-gapped machine, an HSM, or a tightly controlled signing service). Robots receive `public/` and their own `enclaves/<name>/` only.
- **Unique credentials per device** where practical (for example `/fleet/robot_0042/arm`), so one stolen robot can be isolated without re-keying the fleet. This increases keystore count, so automate generation.
- **Restrict file permissions:** `chmod 700` on keystore directories and `chmod 600` on `key.pem`, owned by the service account.
- **Hardware-backed keys.** Some DDS implementations accept PKCS#11 URIs for private keys so keys can live in a TPM or HSM [Unverified: support varies by vendor and version]. Evaluate before relying on it.

#### Lifecycle management

| Concern | Practice |
| --- | --- |
| Certificate expiry | Inspect with `openssl x509 -in cert.pem -noout -dates`. Default validity is long-lived [Unverified exact default]; choose shorter validity for production and track the dates in monitoring |
| Permissions validity | `permissions.xml` carries its own validity window; expired permissions cause join failures. Alert well before expiry |
| Time synchronization | Certificate validity is time-based. Run NTP/PTP on all hosts. A robot with a wrong clock fails authentication and appears simply as "not connecting" |
| Revocation | Certificate revocation list support is limited across DDS Security implementations [Unverified]. Rely on short-lived certificates and re-issuance, and treat a compromised enclave as requiring new CA-signed credentials and removal of trust where needed |
| Rotation | Issue new enclave credentials and permissions, deploy, restart processes (credentials load at participant creation), then retire old material |
| CA rotation | Plan it as a staged migration where robots temporarily trust both CAs, if your RMW supports that. Otherwise schedule a coordinated downtime |
| Policy changes | Treat a permissions update as a release: review, sign, deploy, and restart affected processes |

#### Multi-host requirements

- All hosts in one security domain must trust the same identity CA and permissions CA, and use compatible governance for the domain ID.
- `ROS_DOMAIN_ID` must match across hosts and be covered by governance.
- On networks that block multicast, configure unicast peers (`ROS_STATIC_PEERS` and `ROS_AUTOMATIC_DISCOVERY_RANGE`, available in recent distributions, or the vendor-specific discovery configuration). Security does not replace discovery configuration.

### Authentication and Access-Control Handshake

```mermaid
sequenceDiagram
    participant A as Participant A
    participant B as Participant B
    A->>B: Discovery announcement (participant data + identity token)
    B->>A: Discovery announcement (participant data + identity token)
    A->>B: Handshake request (challenge, DH public value, cert chain)
    B->>A: Handshake reply (signed challenge, DH public value)
    A->>B: Handshake final (signature confirming shared secret)
    Note over A,B: Both validate peer cert chain against identity CA
    A->>B: Exchange permissions tokens
    Note over A,B: Each validates peer permissions against permissions CA and governance
    A->>B: Participant crypto tokens (secure volatile channel)
    B->>A: Participant crypto tokens
    A->>B: Endpoint match: check write grant for topic
    B->>A: Endpoint match: check read grant for topic
    A->>B: AES-GCM protected data
```

If any step fails, such as an untrusted certificate chain, expired validity, or a topic missing from the grants, the peer or endpoint is not matched and no data flows. Failures show up as "not connecting" or "no matching subscribers", not as application errors.

### Verification and Testing

#### Static verification

```bash
cd "$ROS_SECURITY_KEYSTORE"

# Identity certificate chains to the identity CA
openssl verify -CAfile public/identity_ca.cert.pem enclaves/factory/arm_controller/cert.pem

# Inspect subject, issuer, validity
openssl x509 -in enclaves/factory/arm_controller/cert.pem -noout -subject -issuer -dates

# Governance / permissions signatures verify against the permissions CA
openssl smime -verify -in enclaves/governance.p7s \
  -CAfile public/permissions_ca.cert.pem -out /dev/null
openssl smime -verify -in enclaves/factory/arm_controller/permissions.p7s \
  -CAfile public/permissions_ca.cert.pem -out /dev/null
```

#### Dynamic verification

| Test | Expected result |
| --- | --- |
| Start a node with no security variables on the same domain | It cannot discover or exchange data with secured nodes (when `allow_unauthenticated_participants=false`) |
| Start a node with credentials from a different CA | Authentication failure; no data exchange |
| Publish on a topic absent from the node's grants | Endpoint creation denied |
| Start with `Enforce` and a deliberately wrong keystore path | Process refuses to start |
| Start with an enclave whose certificate has expired | Authentication failure |
| Capture traffic (for example with Wireshark) on the DDS network | Protected RTPS shows security submessages and no readable payload; plain topic names and payloads indicate protection is not active |

Automate the negative tests above in CI with `launch_testing` and short timeouts, since security regressions are silent when the system simply "works" unsecured.

### Performance and Scalability

Overhead has three sources:

1. **Per-message cryptography.** AES-GCM is typically fast on hardware with AES acceleration, so steady-state throughput impact is often modest for moderate message rates [Inference]. Large, high-rate streams (images, point clouds) amplify the cost.
2. **Participant handshakes.** Authentication and key exchange happen between each pair of matched participants, so discovery cost grows roughly quadratically with participant count. Large fleets on one DDS domain suffer slow start-up and discovery bursts.
3. **Larger discovery messages.** Security tokens enlarge discovery traffic.

Mitigations:

- Reduce the participant count: use composition, and avoid short-lived CLI participants in production.
- Partition systems with separate domain IDs or discovery configuration per cell or robot.
- Keep latency-critical control loops out of DDS entirely. The real-time loop should live inside the `ros2_control` process, with DDS carrying only commands and state at modest rates.
- Measure before and after enabling security using representative message sizes and rates (for example with `ros2_tracing` or a performance-test harness), and record latency percentiles, not only means. No universal overhead figure applies [Unverified benchmarks].

### Limitations and Known Gaps

- **Granularity:** per participant (enclave), not per node, so process and enclave design is the security design.
- **Parameters and services** are protected through their underlying topics, so service and action permissions must be explicit, and a parameter-server grant is a powerful capability.
- **Insider and credential-theft risk** remains: a stolen valid enclave grants its full permissions.
- **No built-in revocation workflow** comparable to a full PKI deployment (see lifecycle notes).
- **Vendor differences:** governance attribute support, error messages, hardware-key support, and defaults differ across Fast DDS, Cyclone DDS, and Connext.
- **Not a safety function:** a secure channel does not guarantee safe behavior, and security faults can themselves halt communication. Design safe states for communication loss.
- **DoS** is largely out of scope and must be handled at the network layer.

### Architectural Decision Points

**1. One enclave per node, per process, or per subsystem?**

*Recommendation:* one enclave per **process** aligned with a trust boundary (for example teleoperation, perception, motion control). Per-node enclaves are meaningless inside a composed process, and one enclave for the whole robot defeats least privilege.

**2. Shared fleet credentials or unique credentials per robot?**

*Recommendation:* unique credentials per robot with scripted generation. It localizes compromise and makes revocation by re-issuance practical, at the cost of a provisioning pipeline.

**3. Single CA or separate identity and permissions CAs?**

*Recommendation:* separate them in production. Identity issuance (frequent, per-device) and permissions signing (policy-controlled) have different owners and risk profiles. The default single-CA setup is convenient but concentrates trust.

**4. How strict should governance be?**

*Recommendation:* `allow_unauthenticated_participants=false`, join and read/write access control on, and `ENCRYPT` for data and metadata. Add RTPS-level and discovery protection where the threat model includes topology leakage, and accept the measured overhead.

**5. `Enforce` or `Permissive`?**

*Recommendation:* `Enforce` everywhere outside early development.

**6. SROS2 on the robot-local network only, or also across sites?**

*Recommendation:* use SROS2 within a site or cell, and use an authenticated, encrypted tunnel (VPN) between sites rather than extending a DDS domain across the WAN. Bridge only the topics that must cross, through a hardened gateway process with a narrowly scoped enclave.

**7. Where do keys live?**

*Recommendation:* use hardware-backed storage if your RMW and platform support it, otherwise OS-protected files with minimal access. In both cases keep CA private keys off the robot.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Nodes start but never see each other | Mismatched CA, expired cert or permissions, wrong domain, unauthenticated peer rejected | `openssl verify`, `openssl x509 -dates`, `ROS_DOMAIN_ID`, governance domain range |
| Process exits immediately under `Enforce` | Missing or unreadable enclave directory/files | `ROS_SECURITY_KEYSTORE`, enclave path spelling, file permissions and ownership |
| Authentication fails intermittently on some hosts | Clock skew | NTP/PTP sync; compare `date -u` across hosts |
| Publisher or subscriber creation denied | Topic not granted, or remapped name differs from policy | Compare the real topic name to the policy; regenerate permissions; restart the process |
| Service or action calls hang | Missing `request`/`reply` or `call`/`execute` grants (both request and reply topics are involved) | Policy `<services>` and `<actions>` entries on both sides |
| `ros2 topic list` empty or incomplete | Daemon started without security variables | `ros2 daemon stop`, export variables, retry or use `--no-daemon` |
| CLI tool cannot echo a topic | Tool's enclave lacks subscribe grant | Use a dedicated, narrowly granted operator enclave |
| Parameter commands fail | Parameter services not granted, or tool enclave not permitted | Check generated permissions for parameter service grants |
| Works unsecured, fails secured, no clear error | Verbose logs disabled | Raise RMW/DDS log verbosity; behavior and message text vary by vendor |
| Governance edit has no effect | `governance.p7s` not re-signed or not redistributed to enclaves | Re-sign with permissions CA; verify with `openssl smime -verify`; restart processes |

**Key Points**

- SROS2 applies DDS-Security (authentication, access control, cryptography) to ROS 2 through a keystore of certificates and signed governance/permissions documents.
- The **enclave** (one per process participant) is the unit of identity and authorization, and permissions are the union of all profiles within it.
- Always use `ROS_SECURITY_STRATEGY=Enforce` in production and verify with negative tests that unsecured or foreign peers are rejected.
- Governance determines how much is protected (discovery, liveliness, data, metadata). Generated defaults vary by version, so review and sign your own.
- Operational maturity decides real security: offline CA keys, per-device credentials, expiry monitoring, time sync, and scripted re-provisioning.
- RMW support differs. `rmw_zenoh_cpp` uses a different security mechanism from SROS2's DDS-Security model.
- SROS2 secures communication only. Host hardening, network segmentation, and independent safety systems are separate requirements.

**Conclusion**

Production-grade ROS 2 security comes from treating SROS2 as a managed identity-and-policy system. Enclaves follow trust boundaries, policies are least-privilege and reviewed like code, credentials are generated and rotated by an automated pipeline, and the runtime refuses to start unsecured. Combined with network segmentation and independent safety layers, it makes a compromised or misconfigured component unable to silently read or command the rest of the robot system.

**Related Topics**

- DDS-Security specification internals (plugin SPI, token formats, protection kinds)
- Certificate authority design, PKI automation, and HSM/TPM-backed key storage
- Zenoh security configuration (TLS/mTLS, access-control rules) for `rmw_zenoh_cpp`
- Network segmentation, VPN/WireGuard, and DDS discovery configuration across sites
- Secure OTA updates and signed software supply chain for robot fleets
- Container and Kubernetes secret management for ROS 2 workloads
- `launch_testing` for automated security regression tests
- Functional safety (IEC 61508, ISO 13849, ISO 10218) and its separation from cybersecurity (IEC 62443)
- ROS 2 tracing and performance benchmarking of secured communication