## Device Identity, Provisioning, and Lifecycle Management


### Overview

In an Industrial IoT (IIoT) deployment, every sensor, PLC, gateway, drive, and edge node must be *uniquely identified*, *cryptographically authenticated*, *securely configured*, and *managed from manufacture to retirement*. Three related disciplines cover this:

- **Device identity** answers "who or what is this device, and can it prove it?" It is built from an identifier, a credential (usually a private key plus an X.509 certificate), and attributes (model, owner, location, firmware state).
- **Provisioning** is the process of giving a device its identity, credentials, configuration, and trust anchors, and of enrolling it with the right platform and owner.
- **Lifecycle management** governs the device from manufacturing through onboarding, operation, update, credential renewal, revocation, ownership transfer, and decommissioning.

Industrial CPS differ from consumer IoT in ways that shape every design decision. Devices live **15 to 30 years**, run **safety-relevant control loops**, often sit in **air-gapped or intermittently connected** networks, and mix **modern and legacy (brownfield)** hardware. Operators schedule changes around maintenance windows, and a firmware update can trigger safety recertification.

**Key Points**

- Identity must be **bound to hardware** where possible (secure element, TPM, or a DICE-based root of trust) so that credentials cannot be cloned.
- Use **two-stage identity**: a long-lived, manufacturer-issued identity that proves origin, and a short-lived, owner-issued identity used for operations.
- Prefer **automated, standards-based enrollment** (EST, BRSKI, FDO, LwM2M bootstrap, OPC UA GDS) over manual certificate handling.
- Treat **credential renewal, revocation, and decommissioning** as design requirements from the start. Provisioning is only the first step.
- Legacy devices that cannot hold credentials need a **gateway that acts as an identity proxy**, with the limits of that approach documented.

### Core Concepts

#### Identifier, Credential, and Attribute

| Term | Definition | Industrial Example |
| --- | --- | --- |
| **Identifier** | A name unique within a scope | Serial number, `urn:example:device:plc-0042`, a SPIFFE-style URI |
| **Credential** | Secret or key material proving a claim to an identifier | EC private key plus X.509 certificate, pre-shared key (PSK) |
| **Attribute** | Metadata describing the device | Vendor, model, hardware revision, firmware version, zone, owner |
| **Authentication** | Verifying that the device controls the credential | TLS client authentication, challenge-response |
| **Authorization** | Deciding what the authenticated device may do | Topic access control list, OPC UA node permissions |
| **Attestation** | Evidence about the device's state or origin | TPM quote, signed measurement, manufacturer certificate |

**Refresher, X.509 and PKI:** a Public Key Infrastructure (PKI) uses a hierarchy of Certificate Authorities (CAs). Each CA signs certificates that bind a public key to an identity. A verifier trusts a certificate if it chains to a trust anchor (a root certificate it already holds) and has not expired or been revoked. X.509 is the certificate format standardized in RFC 5280.

#### Identifier Design

Identifiers should be **globally unique, stable for the life of the device, and free of secrets**. A random identifier avoids leaking structure, while a structured identifier supports inventory and routing. Many deployments use both: an immutable hardware identity, and a mutable, human-meaningful asset tag stored as an attribute in a registry.

Collision risk for $n$ identifiers drawn randomly from a space of size $N$ follows the birthday approximation:

$$p \approx 1 - e^{-n^{2}/(2N)}$$

**Example:** with 128-bit random identifiers, $N = 2^{128} \approx 3.4 \times 10^{38}$. For $n = 10^{9}$ devices, $n^{2}/(2N) \approx 1.5 \times 10^{-21}$, which is negligible. With sequentially assigned or poorly generated 32-bit serial numbers, $N \approx 4.3 \times 10^{9}$. For $n = 10^{5}$ randomly assigned values, $n^{2}/(2N) \approx 1.16$ and $p \approx 0.69$, so collisions are likely. Never use short random serials as unique identities.

#### Hardware Roots of Trust

| Mechanism | What It Provides | Typical Use |
| --- | --- | --- |
| **Secure element (SE)** | Tamper-resistant key storage and signing; keys are generated on-chip and are non-exportable | Constrained sensors, gateways |
| **TPM 2.0** | Key hierarchy, endorsement key, attestation, measured boot, sealed storage | Industrial PCs, edge servers, gateways |
| **HSM** | High-assurance key operations for CAs and signing services | Factory and owner CA infrastructure |
| **Trusted execution environment (TEE)** | Isolated execution on the main processor | Application processors, edge nodes |
| **DICE** (Device Identifier Composition Engine) | Layered key derivation from a Unique Device Secret and firmware measurements, so identity changes if firmware changes | Microcontrollers without a TPM |
| **PUF** (Physically Unclonable Function) | A device-unique secret derived from silicon variation | Low-cost key derivation |

[Inference] DICE and PUF-based designs suit very low-cost devices, but their assurance level depends on the specific implementation and should be evaluated per product.

### Standards and Frameworks

| Standard or Spec | Relevance |
| --- | --- |
| **IEEE 802.1AR** (Secure Device Identity) | Defines **IDevID** (factory-installed) and **LDevID** (locally significant, owner-issued) device identifiers |
| **RFC 5280** | X.509 certificate and CRL profile |
| **RFC 6960** | Online Certificate Status Protocol (OCSP) |
| **RFC 7030** | Enrollment over Secure Transport (EST) |
| **RFC 8995 / RFC 8366** | BRSKI (Bootstrapping Remote Secure Key Infrastructure) and its voucher format |
| **RFC 4210 / RFC 9483** | Certificate Management Protocol (CMP) and its Lightweight CMP Profile |
| **RFC 8555** | ACME, automated certificate issuance |
| **FIDO Device Onboard (FDO)** | Zero-touch onboarding with ownership vouchers and rendezvous servers |
| **OMA LwM2M** | Device management with a bootstrap interface |
| **OPC UA Part 12 (GDS)** | Global Discovery Server and certificate management for OPC UA applications |
| **RFC 9019 / RFC 9124 (SUIT)** | Firmware update architecture and manifest information model for IoT |
| **RFC 9334 (RATS)** | Remote attestation architecture |
| **IEC 62443** | Industrial security: 62443-4-1 (secure development lifecycle), 62443-4-2 (component requirements, including identification, authentication, and authenticator management), 62443-3-3 (system requirements) |
| **NIST IR 8259 / 8259A** | Manufacturer baseline for IoT device cybersecurity, including device identification and software update |
| **ETSI EN 303 645** | Consumer IoT baseline, widely referenced for "no universal default passwords" |
| **EU Cyber Resilience Act (CRA)** | Cybersecurity obligations for products with digital elements, including vulnerability handling and update support. [Unverified] Application dates are phased, so check the current official timeline. |

### The Two-Stage Identity Model

The IDevID/LDevID pattern separates "who made this device" from "who operates it now."

- **IDevID** is installed at manufacture. It chains to the manufacturer's CA, is long-lived, and is typically used only for onboarding. It lets an owner verify that the device is genuine and was built by a known vendor.
- **LDevID** is issued by the **owner's** CA after onboarding. It is short-lived, rotatable, and used for day-to-day authentication to brokers, controllers, and services. It can be revoked or replaced without involving the manufacturer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, sans-serif" font-size="13">
<title>Two-Stage Device Identity: IDevID and LDevID (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Two-Stage Device Identity: IDevID and LDevID (svg_diagram)</text>

<text x="170" y="62" text-anchor="middle" font-weight="bold" fill="`#111111`">Manufacturer PKI</text>

<rect x="40" y="75" width="260" height="55" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="170" y="108" text-anchor="middle" fill="`#111111`">Manufacturer Root CA</text>

<rect x="40" y="165" width="260" height="55" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="170" y="198" text-anchor="middle" fill="`#111111`">Manufacturer Issuing CA</text>

<rect x="40" y="255" width="260" height="55" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="170" y="278" text-anchor="middle" fill="`#111111`">IDevID certificate</text>

<text x="170" y="297" text-anchor="middle" font-size="11" fill="`#111111`">long-lived, proves origin</text>

<line x1="170" y1="130" x2="170" y2="165" stroke="`#333333`" stroke-width="2" marker-end="url(#ar)" />

<line x1="170" y1="220" x2="170" y2="255" stroke="`#333333`" stroke-width="2" marker-end="url(#ar)" />

<text x="730" y="62" text-anchor="middle" font-weight="bold" fill="`#111111`">Owner PKI</text>

<rect x="600" y="75" width="260" height="55" rx="8" fill="`#dcfce7`" stroke="`#14532d`" />

<text x="730" y="108" text-anchor="middle" fill="`#111111`">Owner Root CA</text>

<rect x="600" y="165" width="260" height="55" rx="8" fill="`#dcfce7`" stroke="`#14532d`" />

<text x="730" y="198" text-anchor="middle" fill="`#111111`">Owner Issuing CA / Registrar</text>

<rect x="600" y="255" width="260" height="55" rx="8" fill="`#dcfce7`" stroke="`#14532d`" />

<text x="730" y="278" text-anchor="middle" fill="`#111111`">LDevID certificate</text>

<text x="730" y="297" text-anchor="middle" font-size="11" fill="`#111111`">short-lived, used for operations</text>

<line x1="730" y1="130" x2="730" y2="165" stroke="`#333333`" stroke-width="2" marker-end="url(#ar)" />

<line x1="730" y1="220" x2="730" y2="255" stroke="`#333333`" stroke-width="2" marker-end="url(#ar)" />

<rect x="340" y="150" width="220" height="210" rx="10" fill="#f3f4f6" stroke="#333333" />
<text x="450" y="175" text-anchor="middle" font-weight="bold" fill="#111111">Device</text>
<text x="450" y="195" text-anchor="middle" font-size="11" fill="#111111">(secure element / TPM / DICE)</text>
<rect x="355" y="212" width="190" height="42" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="450" y="230" text-anchor="middle" font-size="12" fill="#111111">IDevID key + cert</text>
<text x="450" y="246" text-anchor="middle" font-size="10" fill="#111111">installed at factory</text>
<rect x="355" y="270" width="190" height="42" rx="6" fill="#dcfce7" stroke="#14532d" />
<text x="450" y="288" text-anchor="middle" font-size="12" fill="#111111">LDevID key + cert</text>
<text x="450" y="304" text-anchor="middle" font-size="10" fill="#111111">issued after onboarding</text>
<text x="450" y="340" text-anchor="middle" font-size="10" fill="#111111">private keys non-exportable</text>
<line x1="300" y1="282" x2="340" y2="233" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="600" y1="282" x2="560" y2="291" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />

<text x="450" y="395" text-anchor="middle" fill="`#111111`">Onboarding: the owner verifies the IDevID chain, then issues an LDevID.</text>

<text x="450" y="418" text-anchor="middle" fill="`#111111`">Operations use the LDevID, which the owner can renew or revoke independently.</text>

<text x="450" y="441" text-anchor="middle" fill="`#111111`">The factory-installed IDevID is retained for re-onboarding after a reset.</text>

</svg>

### Provisioning

#### Provisioning Stages

| Stage | Where | What Happens |
| --- | --- | --- |
| **1. Manufacturing-time identity injection** | Factory or contract manufacturer | Key pair generated inside the secure element, IDevID issued, device recorded in the manufacturer's inventory |
| **2. Supply-chain handoff** | Logistics | Ownership information or voucher is exchanged; the device is shipped in a "bootstrap-only" state |
| **3. Onboarding (bootstrapping)** | Customer site | The device discovers its owner's registrar or management service and mutual trust is established |
| **4. Enrollment** | Customer site | The device obtains an operational certificate (LDevID) and trust anchors |
| **5. Configuration** | Customer site or platform | Network settings, topics, access policies, and application configuration are delivered |
| **6. Registration** | Platform | The device appears in the device registry with state, attributes, and a digital twin |

#### Onboarding Mechanisms Compared

| Mechanism | Trust Basis | Strengths | Limitations |
| --- | --- | --- | --- |
| **Pre-shared key (PSK) per device** | Secret injected at manufacture | Simple, works on constrained hardware | Key distribution burden, no non-repudiation, hard to rotate |
| **Shared fleet secret** | One secret across all devices | Trivial to deploy | One compromise exposes the whole fleet. Avoid. |
| **Manual certificate installation** | Operator uploads credentials | No special infrastructure | Does not scale, error-prone, risk of key exposure |
| **Claim certificate (fleet provisioning)** | Shared bootstrap credential with narrow permissions, exchanged for a unique identity | Works with identical firmware images | The claim credential is a weak link; restrict it and limit its lifetime |
| **EST (RFC 7030)** | Existing certificate (IDevID) or shared secret authenticates a CSR | Mature, widely supported in industrial PKI products | Needs HTTPS and a certificate parser on the device |
| **BRSKI (RFC 8995)** | IDevID and a manufacturer-signed voucher from MASA | Zero-touch, strong supply-chain binding | Requires manufacturer cloud connectivity (MASA), heavier stack |
| **FDO** | Ownership voucher chain and rendezvous server | Zero-touch, supports ownership transfer, supports late binding | Requires voucher management by supply chain parties |
| **LwM2M bootstrap** | Bootstrap server delivers credentials and server addresses | Designed for constrained devices | Bootstrap credentials still need a secure origin |
| **OPC UA GDS push or pull** | GDS acts as CA or certificate manager for OPC UA applications | Native to OPC UA | Scope limited to OPC UA applications |
| **Cloud DPS (AWS IoT fleet provisioning, Azure DPS, others)** | X.509, TPM, or symmetric-key attestation | Managed service, integrates with registry | Platform-specific. [Unverified] Feature details change, so check current provider documentation. |

**Rule of thumb:** choose the strongest mechanism the device class can support, and avoid any scheme in which one leaked secret compromises many devices.

#### Zero-Touch Onboarding Flow (BRSKI-Style)

A short refresher on the roles: the **pledge** is the new device, the **registrar** is the owner's onboarding service, and the **MASA** (Manufacturer Authorized Signing Authority) is the manufacturer's service that signs a **voucher** stating that this specific registrar may own this specific pledge.

```mermaid
sequenceDiagram
    participant P as Pledge (new device)
    participant R as Owner Registrar
    participant M as Manufacturer MASA
    participant C as Owner Issuing CA
    P->>R: TLS connect, present IDevID
    R->>R: Validate IDevID chain against manufacturer trust anchor
    R->>M: Voucher request (pledge serial, registrar identity, nonce)
    M->>M: Check device record and ownership policy
    M-->>R: Signed voucher
    R-->>P: Voucher
    P->>P: Verify voucher signature, pin registrar trust anchor
    P->>R: Enrollment request (CSR) over EST
    R->>C: Forward CSR
    C-->>R: LDevID certificate
    R-->>P: LDevID plus owner trust anchors
    P->>P: Store LDevID, switch to operational identity
```

The key idea is **mutual verification**. The registrar learns that the device is genuine through the IDevID, and the device learns that the registrar is its legitimate owner through the voucher. Neither relies on a shared secret.

### Lifecycle Management

#### Lifecycle State Model

```mermaid
stateDiagram-v2
    [*] --> Manufactured
    Manufactured --> IdentityInjected: IDevID installed
    IdentityInjected --> InStock: shipped or stored
    InStock --> Onboarding: powered on at site
    Onboarding --> Active: LDevID issued and registered
    Onboarding --> InStock: onboarding failed or aborted
    Active --> Updating: update scheduled
    Updating --> Active: update verified
    Updating --> Active: rollback on failure
    Active --> Renewing: certificate renewal window
    Renewing --> Active: new LDevID installed
    Active --> Quarantined: anomaly or compromise suspected
    Quarantined --> Active: cleared by operator
    Quarantined --> Revoked: compromise confirmed
    Active --> Suspended: maintenance or ownership change
    Suspended --> Onboarding: re-onboard under new owner
    Active --> Decommissioning: end of service
    Revoked --> Decommissioning
    Decommissioning --> Retired: keys destroyed and registry updated
    Retired --> [*]
```

| Phase | Core Activities | Identity and Security Actions |
| --- | --- | --- |
| **Design and manufacture** | Select secure hardware, define identity scheme, build secure update support | Key generation in hardware, factory CA, secure-by-design review per IEC 62443-4-1 |
| **Provisioning and onboarding** | Discover owner, mutual authentication, enroll | IDevID verification, voucher, LDevID issuance |
| **Operation and monitoring** | Telemetry, health checks, policy enforcement | Mutual TLS, least-privilege authorization, anomaly detection |
| **Update and patch** | Firmware, configuration, and trust-anchor updates | Signed manifests, anti-rollback counters, staged rollout |
| **Credential renewal** | Replace expiring certificates and keys | Automated renewal (EST re-enroll, CMP, ACME) before expiry |
| **Incident response** | Isolate, investigate, remediate | Quarantine, revocation, re-provisioning |
| **Ownership transfer or resale** | Move device to a new owner or site | Wipe owner credentials, invalidate old registrations, re-onboard |
| **Decommissioning** | Remove from service | Revoke LDevID, erase keys and data, update registry and asset records |

#### Credential Renewal

Short-lived certificates reduce the damage from key theft and reduce reliance on revocation lists, but they raise the importance of reliable renewal. If a certificate has lifetime $L$ and the device renews at a fraction $\rho$ of its lifetime, the **renewal window** (the time available to complete renewal before expiry) is:

$$W = (1 - \rho)\,L$$

**Example:** with $L = 90$ days and $\rho = 2/3$, the window is $W = 30$ days. The window must exceed the longest expected CA outage plus the longest period a device may be offline or powered down. For devices that sit in storage or in a seasonal plant, a longer $L$ or a re-onboarding path from the IDevID is needed.

Average renewal request rate for a fleet of $N$ devices, if renewals are spread evenly over the period $\rho L$:

$$\lambda \approx \frac{N}{\rho L}$$

**Example:** $N = 50{,}000$ devices and $\rho L = 60$ days $= 5.184 \times 10^{6}$ s gives $\lambda \approx 0.0096$ requests per second on average. Devices provisioned in a batch will renew in a batch, so apply **random jitter** to the renewal time to avoid a thundering-herd spike at the CA.

#### Revocation

| Approach | How It Works | Industrial Considerations |
| --- | --- | --- |
| **CRL** (Certificate Revocation List) | Periodically published list of revoked serial numbers | Works offline if distributed locally. List size grows with revocations, roughly tens of bytes per entry. A 1% revocation rate on 100,000 devices is about 1,000 entries, on the order of tens of kilobytes. |
| **OCSP / OCSP stapling** | Real-time status query, or status delivered with the handshake | Requires reachability to the responder. Stapling reduces load. |
| **Short-lived certificates** | Certificates expire quickly, so revocation is mostly unnecessary | Needs reliable automated renewal and sound device clocks |
| **Registry-based deny list** | The broker or gateway checks the device registry on connection | Simple, works with any credential type, but depends on the registry being available |

In air-gapped OT networks, CRLs or registry-based deny lists distributed over the local network are usually more practical than internet-facing OCSP.

#### Secure Update as Part of Identity

Firmware updates and identity are linked. A device that accepts unsigned or rollback-able images can lose its identity guarantees, because an attacker can install firmware that exports keys. Requirements for update integrity:

1. **Signed manifests** verified against a trust anchor in immutable storage.
2. **Anti-rollback** via a monotonically increasing sequence number.
3. **Vendor and class matching** so an image for one device model is rejected by another.
4. **Dual-bank (A/B) images** with automatic rollback on failed boot.
5. **Staged rollout** with canary groups and a kill switch.

The exposure of a faulty update when a canary fraction $c$ of a fleet of $N$ devices is updated first is $E = cN$ devices. With $N = 10{,}000$ and $c = 1\%$, a faulty update affects about 100 devices before a halt, rather than the whole fleet.

A simplified, illustrative update manifest (this is a readable sketch, not the actual SUIT CBOR encoding):

```json
{
  "manifest_version": 1,
  "sequence_number": 412,
  "vendor_id": "example-vendor",
  "class_id": "plc-gateway-rev-b",
  "component": "application-firmware",
  "image": {
    "uri": "https://updates.plant.example/fw/plc-gw-2.8.1.bin",
    "size": 1843200,
    "digest": { "alg": "sha-256", "value": "<hex digest>" }
  },
  "conditions": {
    "min_current_version": "2.6.0",
    "require_maintenance_window": true
  },
  "signature": { "alg": "ES256", "kid": "fw-signing-2026-q3", "value": "<base64>" }
}
```

### Implementation Examples

#### Building a Two-Level Owner PKI with OpenSSL

This builds a demonstration CA hierarchy. A production CA root key belongs in an HSM and should stay offline. Command behavior can vary with the OpenSSL version (the examples assume 1.1.1 or later).

```bash
# Root CA (offline in production)
openssl ecparam -name prime256v1 -genkey -noout -out root.key
openssl req -x509 -new -key root.key -sha256 -days 7300 \
  -subj "/O=PlantOwner/CN=Plant Root CA" \
  -addext "basicConstraints=critical,CA:TRUE" \
  -addext "keyUsage=critical,keyCertSign,cRLSign" \
  -out root.crt

# Issuing CA
openssl req -new -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes \
  -keyout owner-ica.key -subj "/O=PlantOwner/CN=Plant Issuing CA" \
  -out owner-ica.csr

cat > ica.ext <<'EOF'
basicConstraints=critical,CA:TRUE,pathlen:0
keyUsage=critical,keyCertSign,cRLSign
EOF

openssl x509 -req -in owner-ica.csr -CA root.crt -CAkey root.key \
  -CAcreateserial -days 3650 -sha256 -extfile ica.ext -out owner-ica.crt

# Device certificate (the CSR comes from the device)
cat > dev.ext <<'EOF'
basicConstraints=CA:FALSE
keyUsage=critical,digitalSignature
extendedKeyUsage=clientAuth
subjectAltName=URI:urn:example:device:plc-0042
EOF

openssl x509 -req -in dev.csr -CA owner-ica.crt -CAkey owner-ica.key \
  -CAcreateserial -days 90 -sha256 -extfile dev.ext -out dev.crt

# Verify the chain
openssl verify -CAfile root.crt -untrusted owner-ica.crt dev.crt
```

**Output**

```text
dev.crt: OK
```

#### Device-Side CSR Generation and EST Enrollment

This Python sketch shows the *shape* of enrollment. In production the private key should be generated and held inside a secure element or TPM, and the CSR signed by that hardware. The sketch generates a software key for illustration only. API details vary by library version, and the `cryptography` package is assumed at version 42 or later.

```python
import base64
import requests
from cryptography import x509
from cryptography.x509.oid import NameOID
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.hazmat.primitives.serialization import pkcs7


def make_csr(device_id: str, org: str):
    """Create an EC key pair and a CSR carrying the device identifier."""
    key = ec.generate_private_key(ec.SECP256R1())
    csr = (
        x509.CertificateSigningRequestBuilder()
        .subject_name(x509.Name([
            x509.NameAttribute(NameOID.ORGANIZATION_NAME, org),
            x509.NameAttribute(NameOID.COMMON_NAME, device_id),
        ]))
        .add_extension(
            x509.SubjectAlternativeName([
                x509.UniformResourceIdentifier(f"urn:example:device:{device_id}")
            ]),
            critical=False,
        )
        .sign(key, hashes.SHA256())
    )
    return key, csr


def est_simple_enroll(est_base_url, csr, idevid_cert, idevid_key, ca_bundle):
    """POST a PKCS#10 CSR to an EST server, authenticating with the IDevID."""
    der = csr.public_bytes(serialization.Encoding.DER)
    resp = requests.post(
        f"{est_base_url}/.well-known/est/simpleenroll",
        data=base64.b64encode(der),
        headers={
            "Content-Type": "application/pkcs10",
            "Content-Transfer-Encoding": "base64",
        },
        cert=(idevid_cert, idevid_key),   # TLS client authentication
        verify=ca_bundle,                 # pin the owner's trust anchor
        timeout=30,
    )
    resp.raise_for_status()
    # EST returns a base64-encoded PKCS#7 "certs-only" structure
    certs = pkcs7.load_der_pkcs7_certificates(base64.b64decode(resp.content))
    return certs[0]   # the issued LDevID (chain order may vary by server)


if __name__ == "__main__":
    key, csr = make_csr("plc-0042", "PlantOwner")
    ldevid = est_simple_enroll(
        "https://registrar.plant.example",
        csr, "idevid.pem", "idevid.key", "owner-ca-bundle.pem",
    )
    print(ldevid.subject.rfc4514_string())
```

#### Renewal Scheduler with Jitter

```python
import random
from datetime import datetime, timezone
from cryptography import x509


def renewal_time(cert: x509.Certificate,
                 low: float = 0.60, high: float = 0.75) -> datetime:
    """Pick a jittered renewal moment between low and high of the lifetime."""
    nb = cert.not_valid_before_utc
    na = cert.not_valid_after_utc
    fraction = random.uniform(low, high)
    return nb + (na - nb) * fraction


def renewal_due(cert: x509.Certificate, scheduled: datetime) -> bool:
    return datetime.now(timezone.utc) >= scheduled
```

Devices without a battery-backed real-time clock may have wrong time at boot, causing certificate validation to fail or to pass incorrectly. Use a trusted time source (for example secure NTP or a signed time token from the gateway) before relying on validity periods.

#### Mutual-TLS Connection with the Operational Identity

```python
import paho.mqtt.client as mqtt

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="plc-0042")
client.tls_set(
    ca_certs="owner-ca-bundle.pem",   # trust anchors from onboarding
    certfile="ldevid.pem",            # operational certificate
    keyfile="ldevid.key",             # in production, reference an SE/TPM key via PKCS#11
)
client.connect("broker.plant.example", 8883, keepalive=60)
client.loop_forever()
```

#### Lifecycle State Machine for a Device Registry

```python
from enum import Enum, auto
from dataclasses import dataclass, field
from datetime import datetime, timezone


class State(Enum):
    MANUFACTURED = auto()
    IN_STOCK = auto()
    ONBOARDING = auto()
    ACTIVE = auto()
    UPDATING = auto()
    RENEWING = auto()
    QUARANTINED = auto()
    SUSPENDED = auto()
    REVOKED = auto()
    DECOMMISSIONING = auto()
    RETIRED = auto()


ALLOWED = {
    State.MANUFACTURED:    {State.IN_STOCK},
    State.IN_STOCK:        {State.ONBOARDING},
    State.ONBOARDING:      {State.ACTIVE, State.IN_STOCK},
    State.ACTIVE:          {State.UPDATING, State.RENEWING, State.QUARANTINED,
                            State.SUSPENDED, State.DECOMMISSIONING},
    State.UPDATING:        {State.ACTIVE},
    State.RENEWING:        {State.ACTIVE},
    State.QUARANTINED:     {State.ACTIVE, State.REVOKED},
    State.SUSPENDED:       {State.ONBOARDING, State.DECOMMISSIONING},
    State.REVOKED:         {State.DECOMMISSIONING},
    State.DECOMMISSIONING: {State.RETIRED},
    State.RETIRED:         set(),
}


@dataclass
class Device:
    device_id: str
    state: State = State.MANUFACTURED
    audit: list = field(default_factory=list)

    def transition(self, new: State, actor: str, reason: str) -> None:
        if new not in ALLOWED[self.state]:
            raise ValueError(f"{self.state.name} -> {new.name} is not allowed")
        self.audit.append({
            "ts": datetime.now(timezone.utc).isoformat(),
            "from": self.state.name, "to": new.name,
            "actor": actor, "reason": reason,
        })
        self.state = new
```

**Example**

```python
d = Device("plc-0042")
d.transition(State.IN_STOCK, "warehouse", "received")
d.transition(State.ONBOARDING, "registrar", "power-on at site")
d.transition(State.ACTIVE, "registrar", "LDevID issued")
d.transition(State.QUARANTINED, "soc-analyst", "anomalous traffic")
d.transition(State.REVOKED, "soc-analyst", "compromise confirmed")
print(d.state.name, len(d.audit))
```

**Output**

```text
REVOKED 5
```

Every transition writes an audit entry, which supports incident reconstruction and compliance evidence.

#### Declarative Fleet Policy

```yaml
fleet: packaging-line-sensors
identity:
  scheme: x509
  key_storage: secure-element
  idevid_trust_anchor: manufacturer-root-2024
  ldevid:
    lifetime_days: 90
    renew_at_fraction: [0.60, 0.75]
    issuing_ca: plant-issuing-ca
onboarding:
  method: est
  allow_reonboarding_from_idevid: true
authorization:
  mqtt:
    publish:   ["plant1/{zone}/{device_id}/telemetry"]
    subscribe: ["plant1/{zone}/{device_id}/commands"]
updates:
  require_signed_manifest: true
  anti_rollback: true
  rollout: { canary_fraction: 0.01, soak_hours: 48 }
revocation:
  method: registry-deny-list
  crl_distribution: local
decommission:
  wipe_keys: true
  revoke_ldevid: true
  retain_audit_days: 2555
```

### Industrial Considerations

| Constraint | Implication | Typical Design Response |
| --- | --- | --- |
| **Long device lifetime (15 to 30 years)** | Cryptographic algorithms and CAs may age out | Crypto-agility, ability to update trust anchors, and a plan for post-quantum algorithms (NIST published its first post-quantum standards in 2024) |
| **Legacy devices without crypto support** | They cannot hold certificates or run TLS | Identity-proxying gateway at the edge, network segmentation into IEC 62443 zones and conduits; document that the gateway's identity covers the segment |
| **Air-gapped or intermittent networks** | Online CA, OCSP, and cloud services may be unreachable | Local CA or registrar, offline CRL distribution, long enough renewal windows |
| **Safety-critical functions** | Updates and credential changes could disturb control behavior | Change control, maintenance windows, rollback, safety re-validation procedures |
| **Real-time constraints** | Heavy cryptographic handshakes may cost latency | Session resumption, hardware crypto acceleration, handshakes at startup rather than inside the control loop |
| **Mixed vendors** | Multiple identity and enrollment systems | Common trust framework with standards-based enrollment (EST, CMP, GDS) |
| **Constrained resources** | Limited flash, RAM, and CPU | Compact certificates (EC keys), CBOR-based formats where supported, lightweight stacks |
| **Ownership change and resale** | Old owner's credentials must stop working | Factory-reset path that preserves the IDevID, ownership voucher transfer (FDO) |

#### Identity for OT Protocols

- **OPC UA:** each application instance has an Application Instance Certificate. Trust is managed with a trust list per application, and a GDS can push certificates and trust lists to applications.
- **MQTT:** mutual TLS with a per-device client certificate. Broker authorization maps the certificate identity to topic access rules.
- **Modbus and other legacy fieldbus protocols:** these have no native authentication. Place the devices behind a gateway or industrial firewall and authenticate at the boundary.
- **Time-sensitive networking and PROFINET-class networks:** [Inference] device identity is often handled at the engineering-tool and network-access layer (for example 802.1X port authentication using the LDevID) rather than within the real-time protocol itself.

### Attestation and Continuous Verification

Identity at onboarding is not enough. A device that was genuine at provisioning may be compromised later. **Remote attestation** (RFC 9334 describes the roles) has the device produce signed evidence about its firmware and configuration, for example through TPM measured boot, and a verifier compares the evidence with reference values. Access decisions can then depend on both *who* the device is and *what state* it is in, which is the basis of zero-trust approaches in OT.

```mermaid
flowchart LR
    D[Device with root of trust] -->|"signed evidence"| V[Verifier]
    R[Reference values from vendor and SBOM] --> V
    V -->|"attestation result"| P[Policy Engine]
    P -->|"allow, restrict, or quarantine"| G[Gateway / Broker]
    G -->|"scoped access"| D
```

A Software Bill of Materials (SBOM, in a format such as SPDX or CycloneDX) lets the registry link each device's firmware to known vulnerabilities, which turns lifecycle management into a continuous process rather than a one-time setup.

### Design Checklist

1. Generate keys **inside** secure hardware and mark them non-exportable.
2. Use **unique per-device credentials**. Never share secrets across a fleet or ship default passwords.
3. Adopt the **IDevID/LDevID** split and define who operates each CA.
4. Choose a standards-based **enrollment protocol** that the device class can implement.
5. Define **renewal fractions, jitter, and offline tolerance** from the expected outage and storage times.
6. Choose a **revocation mechanism** that works in the target network topology.
7. Require **signed, anti-rollback updates** and staged rollouts.
8. Maintain a **device registry** with state, attributes, firmware, and audit history.
9. Plan **ownership transfer, factory reset, and decommissioning** before deployment.
10. Map controls to **IEC 62443** requirements and, where relevant, the applicable regulation.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Default or shared credentials | Large-scale compromise, as seen in botnets that scan for default logins | Per-device identity, forced credential change, no universal defaults |
| Long-lived certificates with no renewal path | Mass expiry outage, or untouchable stale credentials | Automated renewal with monitoring and alerts on upcoming expiries |
| Keys stored in plain flash | Credential cloning from a physical device | Secure element or TPM, encrypted storage at minimum |
| Synchronized renewals | CA overload and failed renewals | Jitter and rate limiting |
| Incorrect device clock | Valid certificates rejected, or expired ones accepted | Trusted time source, tolerant validation logic with logging |
| No decommissioning procedure | Orphaned credentials remain valid, sold devices retain access | Revocation plus key erasure, registry and asset-record updates |
| Single CA with no recovery plan | CA compromise or loss halts the fleet | Offline root, intermediate CAs, documented CA recovery and rekey |
| Over-trusting the gateway | One gateway compromise exposes all legacy devices behind it | Segmentation, monitoring, and limited privileges per gateway |
| Treating provisioning as a one-time event | Identity drifts out of date, devices unmanaged | Lifecycle state tracking, periodic attestation, scheduled audits |

**Conclusion**

Device identity, provisioning, and lifecycle management form the trust foundation of Industrial IoT. Hardware-bound identities, a two-stage IDevID/LDevID model, standards-based onboarding, automated renewal, signed updates, and disciplined decommissioning let an organization manage tens of thousands of long-lived devices without relying on shared secrets or manual handling. Industrial constraints (legacy equipment, air gaps, safety requirements, multi-decade lifetimes) mean the design must be tailored, but the principles stay the same: unique identity, mutual authentication, minimal privilege, continuous verification, and a defined end of life.

**Related Topics**

- IEEE 802.1AR secure device identifiers and 802.1X network access control
- EST, CMP, and ACME certificate management protocols
- BRSKI and FIDO Device Onboard (FDO) zero-touch onboarding
- TPM 2.0, DICE, and measured boot
- Remote attestation architecture (RATS) and zero-trust for OT
- SUIT firmware update architecture and OTA frameworks
- OPC UA security and the Global Discovery Server
- LwM2M device management and bootstrap
- IEC 62443 zones, conduits, and component security requirements
- SBOM, vulnerability management, and regulatory compliance for connected products
- Post-quantum cryptography migration for long-lived devices
- Device registries and digital twin synchronization