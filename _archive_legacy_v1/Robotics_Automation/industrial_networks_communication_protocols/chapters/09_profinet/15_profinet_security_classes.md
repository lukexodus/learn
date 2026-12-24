## PROFINET Security Classes


### Overview

**PROFINET Security Classes** are PROFIBUS & PROFINET International (PI) definitions that classify how much protection a PROFINET component or engineering tool provides. There are three hierarchical classes, each building on the one before:

- **Security Class 1 (robustness):** hardening of configuration and discovery services. It adds no cryptographic protection of network traffic.
- **Security Class 2 (integrity and authenticity):** cryptographic protection of PROFINET communication relations, plus confidentiality of record data.
- **Security Class 3 (confidentiality):** everything in Class 2, plus confidentiality of cyclic real-time data and alarms.

The concepts are based on IEC 62443, the standard for industrial security. A summary of the class model: Class 1 changes configuration handling for SNMP and DCP and mandates signed GSD files, while Classes 2 and 3 add built-in cryptographic protection so endpoints can establish secure Application Relations. [profinet](https://profinet.co.uk/profinet-security/)[hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

**Key Points**

- Classes are cumulative. A Class 3 component satisfies the Class 2 and Class 1 requirements.
- Class 1 is about **not being trivially reconfigurable or spoofable**. Classes 2 and 3 are about **not being readable or forgeable on the wire**.
- Secure communication is realized per **Application Relation (AR)**: the two endpoints authenticate each other with certificates, and the Communication Relations inside the AR are protected with symmetric cryptography.
- PROFINET Security is one building block of defense in depth. Segmentation, firewalls, patching and operational processes remain necessary.
- Details such as message formats, field names and record indices belong to the PI specification. Where this reference goes beyond the cited sources, it is tagged.

---

### Why Classic PROFINET Needs Security Extensions

Classic PROFINET IO was designed for closed, physically protected networks. On an unprotected segment an attacker can:

| Attack | Mechanism | Class that counters it |
| --- | --- | --- |
| Device renaming or IP reassignment | Forged DCP Set requests change the NameOfStation or IP suite of a device, making the controller lose it | Class 1 (DCP read-only), Class 2 (authenticated ARs) |
| Reconnaissance | DCP Identify multicast and SNMP queries enumerate devices | Class 1 (hardening), partly Class 2 |
| Injection of forged cyclic frames | Spoofed RT frames with valid frame IDs and plausible counters | Class 2 |
| Manipulation of parameters | Modified record writes during AR setup | Class 2 |
| Replay | Recorded frames resent later | Class 2 (security sequence counters) |
| Eavesdropping on process data | Passive capture of cyclic IO data | Class 3 |
| Tampered device description files | Modified GSDML file leads to a wrong configuration | Class 1 (GSD signing) |

Classic industrial Ethernet protocols lacked integrated protection mechanisms, and cell protection (separating the automation network) was long the main countermeasure, but concepts that go beyond it are increasingly needed. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

---

### The Three Classes in Detail

#### Security Class 1: Robustness

Class 1 generally provides for sealing off the system from the outside, segmentation of the production network, access protection, and other defense-in-depth measures, and it also requires that the integrity and authenticity of GSD files can be ensured, for example by manufacturers digitally signing them. The Class 1 changes include the ability to change SNMP default strings, setting DCP commands to read-only, and signing GSD files, and they were introduced in PROFINET specification V2.4 MU1 in April 2020. [profinews](https://profinews.com/2020/10/profinet-security-easy-and-affordable/)[profinet](https://profinet.co.uk/profinet-security/)

| Class 1 feature | Purpose | Engineering consequence |
| --- | --- | --- |
| **DCP read-only mode** | Device refuses DCP Set requests (name, IP, factory reset, and similar), still answers Identify and Get | Names and IPs must be assigned by another path before locking, or through an authorized mechanism [Unverified exact list of DCP options affected, see the specification] |
| **SNMP configurability** | Community strings and SNMP access can be configured instead of fixed defaults | Network management tools must be provisioned with the configured credentials |
| **GSD (GSDML) signing** | Vendor signs the device description so engineering tools can detect tampering | Engineering tools verify the signature on import. Unsigned files are typically flagged [Inference, tool behavior varies] |
| **Guideline measures** | Zone concept, access control, firewall placement, disabling unused services | Organizational and design measures outside the protocol |

PI set up infrastructure for signing GSDs to move Class 1 into concrete implementation. [profinews](https://profinews.com/2023/11/the-profinet-security-specification-makes-concrete-progress/)

**Limitation:** Class 1 does not protect frames on the network. A device in read-only DCP mode can still receive forged cyclic frames or forged acyclic requests if an attacker has access to the segment.

#### Security Class 2: Integrity and Authenticity

Class 2 protects the communication relations of a secure AR:

- **Mutual authentication** of the two endpoints using public-key certificates, performed while the secure AR is set up
- **Integrity and authenticity protection** for cyclic and acyclic communication
- **Confidentiality for record data services** (parameters, diagnostic reads and writes)
- **Role-based access control** on services invoked through the secure AR
- A defined **security configuration management** concept including certificate management

Security Class 2 offers integrity protection for cyclic and acyclic communication and confidentiality for record data services. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

Cyclic IO data in Class 2 travel in clear text but are authenticated, so an attacker on the wire can read them but cannot modify, replay or inject them undetected.

#### Security Class 3: Confidentiality

Security Class 3 additionally offers confidentiality for cyclic real-time communication and acyclic alarm messages. The target scenario is one in which company secrets could be derived by reading cyclic IO data. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)[profinet](https://us.profinet.com/security-classes-profinet/)

Class 3 costs more than Class 2 because every cyclic frame must be encrypted and decrypted within the update time, which matters especially on devices with fast cycles [Inference, depends on hardware acceleration].

#### Comparison

| Aspect | Class 1 | Class 2 | Class 3 |
| --- | --- | --- | --- |
| Theme | Robustness | Integrity and authenticity | Confidentiality |
| Cryptography on the wire | None | Yes | Yes |
| Endpoint authentication (certificates) | No | Yes | Yes |
| Integrity of cyclic RT frames | No | Yes | Yes |
| Integrity of acyclic and alarm traffic | No | Yes | Yes |
| Confidentiality of record data | No | Yes | Yes |
| Confidentiality of cyclic RT data | No | No | Yes |
| Confidentiality of alarms | No | No | Yes |
| Role-based access control on services | No | Yes | Yes |
| Signed GSD files | Yes | Yes | Yes |
| DCP read-only, SNMP hardening | Yes | Yes | Yes |
| Certificate management required | No | Yes | Yes |
| Typical processing cost | Negligible | Moderate | Highest |

---

### Class Hierarchy Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="12">
<title>PROFINET Security Classes Hierarchy (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold">PROFINET Security Classes Hierarchy (svg_diagram)</text>
<rect x="30" y="40" width="660" height="280" rx="12" fill="#e6f4ea" stroke="#333" />
<text x="50" y="62" font-weight="bold">Security Class 3: Confidentiality</text>
<text x="50" y="80">+ encrypted cyclic RT data, encrypted alarms</text>
<rect x="70" y="100" width="580" height="200" rx="12" fill="#fff4e0" stroke="#333" />
<text x="90" y="122" font-weight="bold">Security Class 2: Integrity + Authenticity</text>
<text x="90" y="140">+ secure AR, certificates (EAP-TLS), AEAD protection, role-based access,</text>
<text x="90" y="156"> confidential record data, security configuration management</text>
<rect x="110" y="176" width="500" height="104" rx="12" fill="#e8f0fe" stroke="#333" />
<text x="130" y="198" font-weight="bold">Security Class 1: Robustness</text>
<text x="130" y="216">DCP read-only mode, SNMP hardening, signed GSD files,</text>
<text x="130" y="232">zone concept, access protection (defense in depth)</text>
<text x="130" y="256" font-size="11">Baseline: standard PROFINET IO (no protocol-level security)</text>
</svg>

---

### Secure Application Relation

#### Concepts

- **Secure AR:** an AR between two endpoints that both support at least Security Class 2. The Controller AR and the Supervisor AR can be turned into secure ARs. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)
- **Security Association (SA):** the shared security context that holds keys and security sequence counters for replay detection, with a one-to-one relation between SAs and secure ARs, established during AR setup and kept alive as long as the AR exists. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)
- **Independent protection per CR:** multiple Communication Relations within a secure AR must be protected independently, and plain TLS cannot meet PROFINET real-time requirements, which is why PROFINET Security has its own design. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

#### Cryptographic Building Blocks

| Function | Mechanism |
| --- | --- |
| Endpoint authentication and session key establishment | EAP-TLS, which wraps TLS inside the Extensible Authentication Protocol |
| Protection of data in the AR | Authenticated Encryption with Associated Data (AEAD) algorithms, for example AES-GCM or ChaCha20-Poly1305 with 256-bit key strength |
| Replay detection | Security sequence counters inside the Security Association |
| Identity | X.509 public-key certificates [Inference on the certificate format, TLS practice and PI descriptions point to X.509] |

EAP-TLS was chosen because it is widely established (it is part of IEEE 802.1X), works on Layer 2 without needing IP sockets, and EAP can accommodate other authentication methods later. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

#### Secure AR Establishment Sequence

The four steps are: [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

1. The Controller sends an unprotected initial connect request over RSI/RPC that states a secure AR is wanted, lists the cryptographic algorithms to use, and carries the first EAP-TLS message. The Device answers with an unprotected connect response carrying its EAP-TLS reply. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)
2. The EAP-TLS handshake continues through dedicated RSI/RPC requests and responses. When it completes, both sides hold a shared secret used to initialize the SA keys and protection takes effect. The Controller acts as EAP authenticator and TLS server, and the Device as EAP supplicant and TLS client. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)
3. The connect request and response are repeated under cryptographic protection, letting the Device verify afterwards the integrity of the first request and of the algorithm selection. Then the SA is fully established. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)
4. The classic AR setup and parameterization continues, but with the RSI/RPC exchanges now protected. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

```mermaid
sequenceDiagram
    participant C as IO Controller (EAP authenticator, TLS server)
    participant D as IO Device (EAP supplicant, TLS client)
    C->>D: Initial Connect Request (plain): secure AR, algorithm list, first EAP-TLS message
    D-->>C: Connect Response (plain): accepts algorithms, EAP-TLS reply
    C->>D: EAP-TLS request (RSI/RPC)
    D-->>C: EAP-TLS response (RSI/RPC)
    Note over C,D: Certificates verified in both directions, shared secret derived, SA keys initialized
    C->>D: Connect Request repeated (protected)
    D-->>C: Connect Response (protected), integrity of first request confirmed
    C->>D: Parameter writes, Parameter End (protected)
    D-->>C: Responses, Application Ready (protected)
    C->>D: Cyclic RT frames (authenticated, encrypted in Class 3)
    D->>C: Cyclic RT frames (authenticated, encrypted in Class 3)
```

The double connect exchange is a downgrade defence: the first round is unprotected, so repeating it under protection lets the device detect tampering with the requested security parameters.

---

### Seamless Key Renewal

Long-lived ARs (potentially years) must never be interrupted, yet cryptographic keys cannot be used forever.

**Why keys must be renewed** (security sequence counters have a limited range and must never overflow within a key's lifetime, and the strength of protection degrades as a single key is used extensively.) [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

An illustration of the hard limit, assuming a hypothetical counter of $b$ bits and one protected frame per cycle in one direction:

$$T_{exhaust} = 2^{b} \times T_{update}$$

For an illustrative $b = 32$ and $T_{update} = 1\ ms$:

$$T_{exhaust} = 2^{32} \times 0.001\ s \approx 4.29 \times 10^{6}\ s \approx 49.7\ \text{days}$$

The real counter width and key lifetime limits are set by the specification and the chosen algorithm [Unverified, the numbers above only demonstrate the order of magnitude].

**Design of the renewal procedure** (it is asymmetric, with the initiator of the AR deciding when to renew, and lock-step, with announcements and confirmations. It uses generous grace periods so hardware and software parts need not synchronize strictly, and all coordination information travels in a field already present in every protected message, so no extra network traffic occurs.) [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

The four steps in two phases: [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

| Phase | Step | Action |
| --- | --- | --- |
| Preparation | 1. Announcement | Initiator announces a pending renewal, the responder schedules the key computation |
| Preparation | 2. Confirmation | Responder has computed and installed the new key and signals readiness |
| Activation | 3. Switch initiator to responder | Initiator starts sending with the new key. On the first such message the responder activates the new key for receiving |
| Activation | 4. Switch responder to initiator | Responder starts sending with the new key. On the first such message the initiator activates the new key for receiving, which completes the process |

```mermaid
stateDiagram-v2
    [*] --> ActiveKeyN
    ActiveKeyN --> Announced: Initiator announces renewal
    Announced --> Confirmed: Responder installs key N+1 and confirms
    Confirmed --> InitiatorSwitched: Initiator sends with key N+1
    InitiatorSwitched --> ResponderSwitched: Responder sends with key N+1
    ResponderSwitched --> ActiveKeyN1: Old key retired for receiving
    ActiveKeyN1 --> [*]
```

---

### Certificates and Security Configuration Management

Secure ARs depend on each endpoint holding an identity credential and the trust anchors needed to validate its peer. The PROFINET Certificate Management covers initial provisioning of certificates as well as their renewal, updating and revocation, and key generation can be done by devices or by external sources such as tools. [profinews](https://profinews.com/2020/10/profinet-security-easy-and-affordable/)

Practical lifecycle for a plant:

1. **Decide the trust model.** Typically a plant or vendor certificate authority (CA), with trust anchors distributed to devices and controllers [Inference, actual PKI layout is a project decision within the specification's options].
2. **Provision device identities.** Devices carry a manufacturer identity from production, and the plant may add an operational identity [Unverified, see the current PI security specification for the exact certificate roles].
3. **Assign roles and access rights.** Map engineering stations, controllers and diagnostic tools to roles used by the role-based access control of secure ARs.
4. **Distribute configuration.** Use the security configuration management defined by PI to install trust anchors and policy.
5. **Renew and revoke.** Plan certificate expiry monitoring and a replacement path when a device is decommissioned or a key is compromised.
6. **Back up and document.** Include security configuration in the plant backup and the device replacement procedure.

**Device replacement** becomes a security process, not only a naming process: a replacement device needs a valid identity and the correct trust configuration before it can establish a secure AR [Inference].

---

### Effect on Network Design and Performance

Secure frames carry additional security metadata (for example a sequence counter and an authentication tag). The extra bytes per frame raise the link load slightly:

$$U' = U + \frac{1}{R}\sum_{k}\frac{\Delta B_{sec,k}}{T_{update,k}}$$

where $\Delta B_{sec,k}$ is the added security overhead in bits for frame $k$, $R$ is the link rate and $T_{update,k}$ its update time. The exact overhead size depends on the specification and the algorithm [Unverified]. For typical frame sizes the effect on bandwidth is modest, and the more important cost is processing:

| Concern | Consequence |
| --- | --- |
| Cryptographic processing per cyclic frame | Devices and controllers may need hardware acceleration to keep short update times. Studies of the cost of protecting cyclic RT are cited in the literature (a range of papers evaluates MAC algorithm performance, real-time protection layer overhead and switch latency of secured PROFINET) |
| Controller capacity | Each secure AR maintains state (keys, counters, EAP-TLS context), so the maximum number of secure ARs may be lower than the number of plain ARs [Inference, verify in controller data sheets] |
| Startup time | The EAP-TLS handshake and certificate validation add work per AR. A full-plant restart with many devices can take longer than a plain one [Inference] |
| Key renewal | Renewal is designed to add no network messages and to avoid stalls, but the computation load must still be scheduled |
| Diagnostics | Encrypted cyclic data (Class 3) cannot be read with a passive capture, so troubleshooting relies on device diagnostics or on keys made available to analysis tools [Inference, tool support varies] |
| Time-critical modes (IRT) | Interaction with isochronous scheduling depends on the implementation and specification version [Unverified] |

---

### Mapping to IEC 62443

IEC 62443 is the basis for PI's security concepts. The mapping below is a conceptual orientation, not a compliance statement. [profinet](https://profinet.co.uk/profinet-security/)

| IEC 62443 element | Relation to PROFINET Security Classes |
| --- | --- |
| Foundational requirement: Identification and Authentication Control | Certificate-based endpoint authentication (Classes 2 and 3) |
| Foundational requirement: Use Control | Role-based access control on services of a secure AR |
| Foundational requirement: System Integrity | Integrity protection of frames, signed GSD files |
| Foundational requirement: Data Confidentiality | Record data confidentiality (Class 2), cyclic and alarm confidentiality (Class 3) |
| Foundational requirement: Restricted Data Flow | Zones and conduits, segmentation (Class 1 guideline) |
| IEC 62443-3-3 | System-level requirements the plant must meet, where PROFINET Security is one contributing mechanism |
| IEC 62443-4-2 | Component-level technical requirements a device implementation contributes to |
| IEC 62443-4-1 | Secure development lifecycle of the manufacturer |

The mapping of PROFINET Security to IEC 62443 is also intended as support for users. [profinews](https://profinews.com/2021/12/next-steps-in-profinet-security/)

---

### Specification and Product Status

| Date or version | Event |
| --- | --- |
| Since 2006 | PI's PROFINET Security Guideline describes technical and procedural measures for manufacturers and users |
| 2019 | White paper "Security Extensions for PROFINET" proposes the three classes |
| V2.4 MU1 (April 2020) | Class 1 changes introduced into the specification |
| 2021 to 2023 | Basic elements of Classes 2 and 3 defined, including crypto-algorithms and certificate handling, with PI preparing certification alongside |
| V2.4 MU6 | Published with comprehensive definitions for Security Class 2 and 3 |

Product availability, certification programs and the exact specification revision required by a given component change over time, so read the current PI documents and the vendor's declaration for each product [Unverified, product-specific]. As of the 2023 overview paper, implementations were not publicly available (the authors noted a lack of publicly available implementations and named real-world prototyping as a key next step), and later availability should be checked with vendors. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)

---

### Deployment Guidance

#### Choosing a Class

| Situation | Reasonable target |
| --- | --- |
| Existing plant, mostly legacy devices, physically protected cell | Class 1 measures plus strict segmentation |
| New plant, connectivity across zones, integrity requirements from IEC 62443-3-3 | Class 2 where components support it |
| Cyclic data expose recipes, know-how or otherwise sensitive process information | Class 3 for the affected ARs |
| Fast motion or isochronous applications | Evaluate whether devices sustain encryption at the required cycle before choosing Class 3 [Inference] |
| Mixed fleet | Secure ARs only where both endpoints support the class, others remain plain and rely on network protection |

Because a secure AR needs both endpoints at Class 2 or higher, the weakest device in a relationship determines what can be achieved for that relationship.

#### Rollout Steps

1. **Inventory** devices, controllers, engineering tools and their declared security class (from data sheets and GSDML declarations).
2. **Apply Class 1 baseline everywhere:** verify signed GSD files, set DCP to read-only after commissioning, change SNMP defaults, disable unused services.
3. **Segment** the network into zones and conduits, and limit engineering access.
4. **Design the PKI and role model** before enabling secure ARs.
5. **Pilot** on a non-critical cell: measure startup time, controller load, update-time margins and diagnostic workflows.
6. **Roll out** by cell, with monitoring for AR aborts and certificate expiry.
7. **Operate:** rotate or renew certificates, review access rights, keep firmware updated, and rehearse device replacement.

```mermaid
flowchart TD
    A[Inventory devices and declared security class] --> B[Apply Class 1 baseline: signed GSD, DCP read-only, SNMP hardening]
    B --> C[Segment network into zones and conduits]
    C --> D{Both endpoints support Class 2 or higher?}
    D -- No --> E[Keep plain AR, rely on segmentation and monitoring]
    D -- Yes --> F{Cyclic data confidential?}
    F -- No --> G[Secure AR at Class 2]
    F -- Yes --> H[Secure AR at Class 3, check cycle time and hardware support]
    G --> I[Provision certificates and roles]
    H --> I
    I --> J[Pilot, measure, roll out]
    J --> K[Operate: renew certificates, review access, rehearse replacement]
```

---

### Conceptual Sketch: Checking Device Security Posture

The script below is an *illustration* of how an audit tool could evaluate a device inventory against a target class. It does not use real PROFINET security records, and the field names are hypothetical.

```python
#!/usr/bin/env python3
"""
Illustrative security posture check for a PROFINET device inventory.
Field names are hypothetical; real data come from GSDML declarations,
vendor data sheets and the PI security specification.
"""
from dataclasses import dataclass


@dataclass
class DeviceInfo:
    name: str
    declared_class: int        # 0 = none, 1, 2 or 3
    gsd_signed: bool
    dcp_read_only: bool
    snmp_default_changed: bool
    cert_days_left: int | None  # None when the device has no certificate


def check(device: DeviceInfo, target_class: int):
    findings = []
    if target_class >= 1:
        if device.declared_class < 1:
            findings.append("does not declare Security Class 1")
        if not device.gsd_signed:
            findings.append("GSD file not signed")
        if not device.dcp_read_only:
            findings.append("DCP not in read-only mode")
        if not device.snmp_default_changed:
            findings.append("SNMP default credentials unchanged")
    if target_class >= 2:
        if device.declared_class < 2:
            findings.append("cannot host a secure AR (class below 2)")
        if device.cert_days_left is None:
            findings.append("no operational certificate installed")
        elif device.cert_days_left < 30:
            findings.append(f"certificate expires in {device.cert_days_left} days")
    if target_class >= 3 and device.declared_class < 3:
        findings.append("cannot encrypt cyclic data (class below 3)")
    return findings


if __name__ == "__main__":
    inventory = [
        DeviceInfo("plc-1", 3, True, True, True, 200),
        DeviceInfo("io-7", 1, True, True, False, None),
        DeviceInfo("drive-3", 2, True, False, True, 12),
    ]
    for dev in inventory:
        result = check(dev, target_class=2)
        status = "OK" if not result else "; ".join(result)
        print(f"{dev.name}: {status}")
```

---

### Common Problems and Troubleshooting

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| Secure AR will not establish, plain AR works | One endpoint below Class 2, missing or expired certificate, untrusted CA, algorithm mismatch | Check declared class, certificate validity and trust anchors on both sides |
| Device cannot be renamed by the engineering tool | DCP read-only mode is active (Class 1) | Use the authorized procedure to unlock or reset before changing the name [Inference, procedure is device-specific] |
| Device not found by legacy scanning tools | Hardened discovery and SNMP settings | Provision the scanner with the new credentials, or allow authorized discovery only |
| GSD import warning about signature | File modified, or signing certificate not trusted by the tool | Obtain the file again from the vendor and verify its integrity |
| AR aborts after long uptime | Renewal problem, certificate expiry, or counter and key handling defect | Inspect diagnosis, certificate dates and firmware versions, and contact the vendor |
| Update time cannot be met after enabling security | Crypto processing load on the device or controller | Increase the update time, reduce the number of secure ARs per interface, or use hardware with crypto acceleration |
| Cannot read cyclic values in a capture | Class 3 encryption | Use device or controller diagnostics, or an approved analysis method |
| Startup slower after enabling security | EAP-TLS handshakes for many ARs at once | Stagger startup, check controller limits, review certificate chain length |

---

### Limits of PROFINET Security

- It protects PROFINET communication between endpoints. It does not protect the endpoints from compromise (malware on an engineering station, insecure firmware, stolen private keys).
- The extensions target attackers who can inject, manipulate or read messages on the network, and they are one building block since holistic security needs further measures outside the specification. [hs-offenburg](https://ivesk.hs-offenburg.de/fileadmin/Einrichtungen/ivesk/files/1_paper_indin2023_authors-version.pdf)
- It does not replace segmentation, firewalls, patch management, monitoring or physical security.
- It secures PROFINET frames but not other traffic on the same network (HTTP, OPC UA, engineering protocols), which need their own protection.
- **Safety and security are separate.** PROFIsafe detects accidental faults and protects the safety layer against many communication errors, but it is not a security mechanism. Secure ARs and PROFIsafe can be used together.
- Availability is not guaranteed by encryption. A denial-of-service flood or a cable cut still disrupts communication.

---

### Conclusion

PROFINET Security Classes organize protection in three cumulative steps. Class 1 hardens the ecosystem with read-only DCP, configurable SNMP and signed GSD files. Class 2 adds secure Application Relations with certificate-based mutual authentication (EAP-TLS), authenticated encryption, replay protection, role-based access and confidential record data. Class 3 also encrypts cyclic real-time data and alarms. Secure ARs use a Security Association per AR and a lock-step key renewal that runs without extra network traffic or interruption. In practice the achievable class is set by the weakest endpoint of each relationship, and successful deployment depends on a certificate lifecycle, a role model, performance validation and the surrounding zone concept, all mapped to IEC 62443 requirements.

**Related Topics**

- PROFINET Certificate Management and PKI Design
- EAP-TLS and IEEE 802.1X Port-Based Network Access Control
- AEAD Algorithms (AES-GCM, ChaCha20-Poly1305) and Usage Limits
- IEC 62443 Zones, Conduits and Security Levels
- DCP Attacks and Mitigations
- Signed GSDML Files and Engineering Tool Verification
- Role-Based Access Control in Secure Application Relations
- Security Configuration Management and Device Replacement
- Performance of Cryptographic Protection in Cyclic Real-Time Communication
- PROFIsafe and Security Interplay
- Network Segmentation and Firewalls for Industrial Ethernet
- Security Monitoring and Intrusion Detection for PROFINET