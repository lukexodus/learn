## Secure Protocols (OPC UA security, CIP Security, TLS)


### Overview

Most industrial protocols were designed for closed, trusted networks. Modbus/TCP, classic EtherNet/IP and CIP, PROFINET, DNP3, and early S7 communication carry commands such as "write this register," "download this program," or "stop the CPU" with no authentication, integrity protection, or encryption. Anyone who can reach the device on the network can usually issue these commands.

**Secure protocols** add cryptographic protections to industrial communications. This reference covers three related technologies:

| Technology | What it is | Typical role in a PLC environment |
| --- | --- | --- |
| TLS / DTLS | General-purpose Transport Layer Security (TLS, for TCP) and Datagram TLS (DTLS, for UDP) | Protects HTTPS web interfaces, MQTT, syslog, secured Modbus, and serves as the foundation for CIP Security |
| OPC UA security | Built-in security model of the OPC Unified Architecture standard (IEC 62541) | Secures client/server and publish/subscribe data exchange between controllers, SCADA, historians, MES, and cloud gateways |
| CIP Security | ODVA's security extension for CIP and EtherNet/IP, built on TLS and DTLS | Authenticates and protects EtherNet/IP explicit (configuration, programming) and implicit (I/O) traffic between controllers, engineering tools, and devices |

| Term | Meaning |
| --- | --- |
| Authentication | Proving the identity of a peer (device, application, or user) |
| Integrity | Assurance that data was not modified in transit |
| Confidentiality | Assurance that data cannot be read by unauthorized parties (encryption) |
| Authorization | Deciding what an authenticated peer may do |
| Replay protection | Preventing an attacker from re-sending captured valid messages |
| X.509 certificate | A signed data structure binding a public key to an identity |
| PKI | Public Key Infrastructure: the CAs, policies, and processes that issue, distribute, and revoke certificates |
| CA | Certificate Authority: an entity that signs certificates |
| mTLS | Mutual TLS: both client and server authenticate with certificates |
| PSK | Pre-Shared Key: a symmetric secret provisioned on both peers in advance |
| Cipher suite | A named combination of key exchange, authentication, encryption, and hash algorithms |
| Forward secrecy | Property that compromise of a long-term key does not expose past session traffic |
| Crypto agility | The ability to change algorithms and key sizes without redesigning the system |

**Key Points**

- Secure protocols address **protocol-level** weaknesses (no authentication, no integrity). They do not replace segmentation, hardening, monitoring, or patching.
- All three technologies depend on **certificate or key management**. In practice, most failed deployments fail because of certificate lifecycle problems rather than weak cryptography.
- Encryption improves confidentiality but reduces what passive network monitoring can see. Integrity-only modes are a deliberate trade-off in some OT designs.
- Constrained controllers have limited CPU, memory, and connection capacity. Handshake cost and connection limits must be tested before enforcing secure communication.

### Why Industrial Protocols Need Security

| Weakness in legacy protocols | Resulting attack |
| --- | --- |
| No authentication of the sender | Rogue host issues write commands or program downloads |
| No integrity protection | Man-in-the-middle modifies setpoints or sensor values in transit |
| No encryption | Credentials, recipes, and process data are readable from captured traffic |
| No replay protection | Captured valid commands are re-sent later |
| Broadcast discovery with no authentication | Device enumeration and unauthorized renaming or re-addressing |
| Unauthenticated firmware or logic transfer | Malicious logic or firmware is loaded |

Each security objective maps to specific controls:

| Objective | Control |
| --- | --- |
| Peer authentication | X.509 certificates (mutual authentication) or pre-shared keys |
| Message integrity | HMAC, or AEAD authentication tag, or digital signature |
| Confidentiality | Symmetric encryption (for example, AES) with keys from an authenticated key exchange |
| Replay protection | Sequence numbers, nonces, timestamps, or token IDs inside the protected channel |
| Authorization | Roles and permissions enforced by the application (OPC UA roles, CIP Security authorization) in addition to channel security |

### Cryptographic Building Blocks

Secure industrial protocols reuse a small set of primitives.

| Primitive | Purpose | Examples |
| --- | --- | --- |
| Hash function | Fixed-size digest of data | SHA-256, SHA-384 |
| MAC | Keyed integrity check | HMAC-SHA256, AES-GCM tag |
| Symmetric cipher | Bulk encryption | AES-128/256 in GCM, CCM, or CBC mode; ChaCha20-Poly1305 |
| Key exchange | Derive a shared secret over an untrusted network | ECDHE (X25519, P-256), RSA key transport (legacy) |
| Digital signature | Prove origin and integrity using a private key | ECDSA, RSA-PSS, RSA PKCS#1 v1.5, EdDSA |
| Key derivation function | Expand secrets into multiple keys | HKDF (TLS 1.3), P_hash/PRF (TLS 1.2, OPC UA) |

An HMAC authenticates a message $m$ under key $K$:

$$\text{HMAC}(K, m) = H\big((K' \oplus opad) \,\|\, H((K' \oplus ipad) \,\|\, m)\big)$$

where $K'$ is the key padded to the hash block size, and $ipad$ and $opad$ are fixed constants. Modern ciphers combine encryption and authentication in one operation (Authenticated Encryption with Associated Data, AEAD):

$$(C, T) = \text{AEAD-Enc}_K(N, A, P)$$

where $N$ is a unique nonce, $A$ is associated data that is authenticated but not encrypted (for example, headers), $P$ is plaintext, $C$ is ciphertext, and $T$ is the authentication tag. Nonce reuse under the same key breaks AES-GCM security, so devices must manage counters and key lifetimes correctly.

Approximate security strengths (from NIST SP 800-57 guidance) help select key sizes:

| Algorithm | Key size | Approximate security strength |
| --- | --- | --- |
| RSA | 2048 bits | 112 bits |
| RSA | 3072 bits | 128 bits |
| ECC | P-256 | 128 bits |
| ECC | P-384 | 192 bits |
| AES | 128 / 256 bits | 128 / 256 bits |
| SHA-256 | 256-bit output | 128 bits (collision resistance) |

### Transport Layer Security (TLS and DTLS)

#### Versions and Status

| Version | Specification | Status |
| --- | --- | --- |
| SSL 2.0 / 3.0 | Legacy | Prohibited; broken |
| TLS 1.0 / 1.1 | RFC 2246 / 4346 | Deprecated by RFC 8996; disable |
| TLS 1.2 | RFC 5246 | Acceptable with strong cipher suites; still common in embedded devices |
| TLS 1.3 | RFC 8446 | Preferred where supported; simpler, removes legacy algorithms |
| DTLS 1.2 | RFC 6347 | TLS 1.2 equivalent for UDP; used by CIP Security for I/O |
| DTLS 1.3 | RFC 9147 | DTLS counterpart of TLS 1.3 |

Embedded firmware often supports only TLS 1.2 or older libraries, so the minimum acceptable version must be set per device capability and risk, with a documented exception when a device cannot meet the baseline.

#### TLS 1.3 Handshake

```mermaid
sequenceDiagram
    participant C as Client (EWS or HMI)
    participant S as Server (PLC or gateway)
    C->>S: ClientHello with key_share, supported_groups, signature_algorithms
    S-->>C: ServerHello with key_share
    Note over C,S: Handshake traffic keys derived (HKDF), all following messages encrypted
    S-->>C: EncryptedExtensions
    S-->>C: CertificateRequest (only for mutual TLS)
    S-->>C: Certificate (server chain)
    S-->>C: CertificateVerify (signature over transcript)
    S-->>C: Finished
    C->>S: Certificate and CertificateVerify (mutual TLS only)
    C->>S: Finished
    Note over C,S: Application traffic keys derived
    C->>S: Protected application data
    S-->>C: Protected application data
```

In TLS 1.3, the server certificate is encrypted during the handshake. A passive monitoring sensor therefore cannot read certificates from the wire as it could with TLS 1.2.

#### Handshake Cost

Setup latency matters for devices that reconnect frequently or have limited processing power:

$$T_{setup} = T_{TCP} + n_{RTT} \cdot RTT + T_{crypto}$$

where $n_{RTT}$ is the number of additional round trips (about 2 for a full TLS 1.2 handshake, 1 for TLS 1.3, and fewer for session resumption), and $T_{crypto}$ is the time for public-key operations. On a constrained PLC, $T_{crypto}$ can dominate. Elliptic-curve algorithms are generally much cheaper than RSA for private-key operations, which is one reason CIP Security profiles favor ECC [Inference: relative cost depends on the device's crypto library and hardware acceleration].

**Early data (0-RTT).** TLS 1.3 allows clients to send data in the first flight when resuming a session, but this data is replayable. Do not enable 0-RTT for control commands, writes, or state-changing operations.

#### Recommended Baseline Configuration

| Setting | Recommendation |
| --- | --- |
| Minimum version | TLS 1.2; TLS 1.3 where supported |
| Key exchange | ECDHE (forward secrecy); avoid static RSA key transport |
| Bulk ciphers | AES-GCM or ChaCha20-Poly1305; avoid RC4, 3DES, and null or export ciphers except where an integrity-only profile is a deliberate design choice |
| Certificates | ECDSA P-256 or RSA 2048+ with SHA-256 or stronger; no SHA-1 |
| Client authentication | Mutual TLS for machine-to-machine communication |
| Hostname and identity checks | Always validate the subject alternative name against the intended peer |
| Compression and renegotiation | Disabled (TLS 1.2); not present in TLS 1.3 |
| Session resumption | Enabled for efficiency, with limited ticket lifetime |
| Certificate lifetime | Short enough to limit exposure; long enough to manage operationally (see lifecycle section) |

Security policy references include NIST SP 800-52 Rev. 2 (TLS guidelines) and BSI TR-02102-2.

#### Mutual TLS in Practice

**Example**

Create a two-tier test PKI and a server certificate with OpenSSL. Perform the root CA steps on an offline host in a real deployment.

```bash
# 1. Offline root CA (ECDSA P-256)
openssl ecparam -genkey -name prime256v1 -noout -out root-ca.key
openssl req -x509 -new -key root-ca.key -sha256 -days 3650 \
  -subj "/O=ExamplePlant/CN=ExamplePlant Root CA" \
  -addext "basicConstraints=critical,CA:TRUE,pathlen:1" \
  -addext "keyUsage=critical,keyCertSign,cRLSign" \
  -out root-ca.crt

# 2. Issuing CA signed by the root
openssl ecparam -genkey -name prime256v1 -noout -out issuing-ca.key
openssl req -new -key issuing-ca.key \
  -subj "/O=ExamplePlant/CN=ExamplePlant OT Issuing CA" -out issuing-ca.csr
cat > issuing-ca.ext <<'EOF'
basicConstraints=critical,CA:TRUE,pathlen:0
keyUsage=critical,keyCertSign,cRLSign
subjectKeyIdentifier=hash
authorityKeyIdentifier=keyid
EOF
openssl x509 -req -in issuing-ca.csr -CA root-ca.crt -CAkey root-ca.key \
  -CAcreateserial -days 1825 -sha256 -extfile issuing-ca.ext -out issuing-ca.crt

# 3. Leaf certificate for a gateway with SAN entries
openssl ecparam -genkey -name prime256v1 -noout -out gw.key
openssl req -new -key gw.key -subj "/O=ExamplePlant/CN=gw-line2.ot.example" -out gw.csr
cat > gw.ext <<'EOF'
basicConstraints=CA:FALSE
keyUsage=critical,digitalSignature
extendedKeyUsage=serverAuth,clientAuth
subjectAltName=DNS:gw-line2.ot.example,IP:10.20.40.30
subjectKeyIdentifier=hash
authorityKeyIdentifier=keyid
EOF
openssl x509 -req -in gw.csr -CA issuing-ca.crt -CAkey issuing-ca.key \
  -CAcreateserial -days 365 -sha256 -extfile gw.ext -out gw.crt

cat issuing-ca.crt root-ca.crt > ca-chain.pem
openssl verify -CAfile root-ca.crt -untrusted issuing-ca.crt gw.crt
```

**Output**

```text
gw.crt: OK
```

Test a TLS endpoint and inspect the negotiated parameters:

```bash
openssl s_client -connect 10.20.40.30:443 -servername gw-line2.ot.example \
  -CAfile ca-chain.pem -verify_hostname gw-line2.ot.example </dev/null 2>/dev/null | \
  grep -E "Protocol|Cipher|Verify return code|Verification"
```

**Output**

```text
New, TLSv1.3, Cipher is TLS_AES_256_GCM_SHA384
Verification: OK
Verify return code: 0 (ok)
```

A minimal mutual-TLS server and client using Python's standard library:

```python
#!/usr/bin/env python3
"""Minimal mutual TLS server (run as: server) and client (run as: client)."""
import socket
import ssl
import sys


def server():
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
    ctx.minimum_version = ssl.TLSVersion.TLSv1_2
    ctx.load_cert_chain("gw.crt", "gw.key")
    ctx.load_verify_locations("ca-chain.pem")
    ctx.verify_mode = ssl.CERT_REQUIRED          # require a client certificate
    with socket.create_server(("0.0.0.0", 8443)) as srv:
        conn, addr = srv.accept()
        with ctx.wrap_socket(conn, server_side=True) as tls:
            peer = tls.getpeercert()
            print("Client authenticated:", peer["subject"])
            print("Protocol:", tls.version(), "Cipher:", tls.cipher()[0])
            tls.sendall(b"ack: " + tls.recv(1024))


def client():
    ctx = ssl.create_default_context(ssl.Purpose.SERVER_AUTH, cafile="ca-chain.pem")
    ctx.minimum_version = ssl.TLSVersion.TLSv1_2
    ctx.load_cert_chain("ews.crt", "ews.key")     # client identity
    with socket.create_connection(("gw-line2.ot.example", 8443)) as sock:
        with ctx.wrap_socket(sock, server_hostname="gw-line2.ot.example") as tls:
            tls.sendall(b"hello")
            print(tls.recv(1024).decode())


if __name__ == "__main__":
    {"server": server, "client": client}[sys.argv[1]]()
```

**Output**

```text
Client authenticated: ((('organizationName', 'ExamplePlant'),), (('commonName', 'ews-01.ot.example'),))
Protocol: TLSv1.3 Cipher: TLS_AES_256_GCM_SHA384
```

On the client side, the default context enables certificate and hostname verification. Do not disable `check_hostname` or set `CERT_NONE` to "make it work"; that removes the protection TLS provides.

#### Auditing TLS Configuration

Enumerate supported protocol versions and cipher suites with Nmap. Run this in a lab or with approval, because some embedded TLS stacks are sensitive to unusual handshakes and behavior varies by device and firmware.

```bash
nmap -sT -Pn -T2 -p 443,8883 --script ssl-enum-ciphers 10.20.40.30
```

**Output**

```text
443/tcp open  https
| ssl-enum-ciphers:
|   TLSv1.2:
|     ciphers:
|       TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256 (secp256r1) - A
|       TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384 (secp256r1) - A
|   TLSv1.3:
|     ciphers:
|       TLS_AES_256_GCM_SHA384 (secp256r1) - A
|_  least strength: A
```

(Values are illustrative.)

### Public Key Infrastructure and Certificate Lifecycle in OT

All three technologies authenticate peers with certificates (or pre-shared keys). A PKI for OT must account for long-lived assets, intermittent connectivity, limited device storage, and strict availability requirements.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>OT PKI Trust Hierarchy (svg_diagram)</title>
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">OT PKI Trust Hierarchy (svg_diagram)</text>
<rect x="260" y="45" width="240" height="56" rx="6" fill="#fce8e6" stroke="#b3382c" />
<text x="380" y="68" text-anchor="middle" font-weight="bold" fill="#111111">Offline Root CA</text>
<text x="380" y="86" text-anchor="middle" fill="#111111">Air-gapped, HSM-protected, rarely used</text>
<rect x="260" y="135" width="240" height="56" rx="6" fill="#fff4e0" stroke="#aa7722" />
<text x="380" y="158" text-anchor="middle" font-weight="bold" fill="#111111">OT Issuing CA</text>
<text x="380" y="176" text-anchor="middle" fill="#111111">Online in industrial DMZ, issues leaf certs</text>
<rect x="540" y="135" width="190" height="56" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="635" y="158" text-anchor="middle" font-weight="bold" fill="#111111">Enrollment Service</text>
<text x="635" y="176" text-anchor="middle" fill="#111111">EST, SCEP, OPC UA GDS</text>
<rect x="30" y="135" width="190" height="56" rx="6" fill="#f3e8fd" stroke="#7a3fa0" />
<text x="125" y="158" text-anchor="middle" font-weight="bold" fill="#111111">Revocation</text>
<text x="125" y="176" text-anchor="middle" fill="#111111">CRL or OCSP responder</text>
<rect x="30" y="250" width="200" height="60" rx="6" fill="#e6f4ea" stroke="#2f7d4a" />
<text x="130" y="274" text-anchor="middle" font-weight="bold" fill="#111111">Controller certificates</text>
<text x="130" y="292" text-anchor="middle" fill="#111111">TLS, DTLS, CIP Security</text>
<rect x="280" y="250" width="200" height="60" rx="6" fill="#e6f4ea" stroke="#2f7d4a" />
<text x="380" y="274" text-anchor="middle" font-weight="bold" fill="#111111">OPC UA application certs</text>
<text x="380" y="292" text-anchor="middle" fill="#111111">Servers and clients</text>
<rect x="530" y="250" width="200" height="60" rx="6" fill="#e6f4ea" stroke="#2f7d4a" />
<text x="630" y="274" text-anchor="middle" font-weight="bold" fill="#111111">HMI, SCADA, EWS certs</text>
<text x="630" y="292" text-anchor="middle" fill="#111111">HTTPS, mutual TLS</text>
<line x1="380" y1="101" x2="380" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#pk)" />
<text x="392" y="123" fill="#333333">signs</text>
<line x1="340" y1="191" x2="130" y2="250" stroke="#333333" stroke-width="2" marker-end="url(#pk)" />
<line x1="380" y1="191" x2="380" y2="250" stroke="#333333" stroke-width="2" marker-end="url(#pk)" />
<line x1="420" y1="191" x2="630" y2="250" stroke="#333333" stroke-width="2" marker-end="url(#pk)" />
<line x1="540" y1="163" x2="500" y2="163" stroke="#333333" stroke-width="2" marker-end="url(#pk)" />
<line x1="260" y1="163" x2="220" y2="163" stroke="#333333" stroke-width="2" marker-end="url(#pk)" />
<text x="380" y="352" text-anchor="middle" fill="#333333">Peers trust the root, validate the chain, and check validity period, identity, usage, and revocation</text>
<text x="380" y="372" text-anchor="middle" fill="#333333">Private keys should reside in secure hardware (TPM, secure element, HSM) where available</text>
</svg>

#### Lifecycle Stages

| Stage | Activities | OT considerations |
| --- | --- | --- |
| Design | Choose hierarchy, algorithms, validity periods, naming, and certificate profiles | Prefer a two-tier hierarchy with an offline root; keep profiles consistent across protocols |
| Enrollment | Generate key pairs and obtain certificates | Prefer keys generated on the device; use a Certificate Signing Request (CSR) |
| Distribution of trust anchors | Load CA certificates into devices | Controllers often have small trust stores; plan for CA rollover |
| Operation | Use certificates for authentication | Time synchronization must be reliable, because validity checks depend on the clock |
| Renewal | Replace certificates before expiry | Schedule within maintenance windows; avoid mass simultaneous expiry |
| Revocation | Invalidate compromised or retired certificates | CRL or OCSP reachability may be limited; short lifetimes reduce dependence |
| Decommissioning | Remove certificates and wipe keys on retired devices | Include in asset retirement procedures |

A common renewal practice is to start renewing after about two thirds of the validity period has passed [Inference: this ratio is a convention, not a requirement]:

$$t_{renew} = t_{notBefore} + 0.66\,(t_{notAfter} - t_{notBefore})$$

#### Enrollment Protocols

| Protocol | Notes |
| --- | --- |
| EST (RFC 7030) | Enrollment over Secure Transport; HTTPS-based, supports renewal and CA certificate distribution |
| SCEP | Older, widely supported in network and industrial devices; weaker design |
| CMP (RFC 4210) | Feature-rich certificate management protocol |
| OPC UA GDS (Part 12) | OPC UA-native certificate management and discovery service |
| Vendor-specific tools | CIP Security vendors provide their own certificate authority and configuration tools |
| Manual import | Acceptable for small deployments; does not scale and is error-prone |

#### Revocation in Constrained Environments

Many controllers cannot fetch a CRL or query an OCSP responder. Options include:

- **Short-lived certificates** that expire quickly enough that revocation is less critical (requires automated renewal).
- **Gateway-based validation**, where an intermediate system performs revocation checks.
- **Trust-list management**, where the allow-list of trusted peer certificates on each device is updated (common in OPC UA).
- **Device-level deny lists**, where supported by the product.

#### Monitoring Certificate Expiry

Expired certificates are a leading cause of secure-protocol outages. The script below connects to HTTPS-style endpoints and reports days until expiry. It retrieves the certificate without trusting it, so use it for inventory and expiry tracking only, never for authentication. It applies to TLS endpoints, not to the native OPC UA binary protocol.

```python
#!/usr/bin/env python3
"""Report days to expiry for TLS endpoints (inventory use only; does not validate trust)."""
import socket
import ssl
import sys
from datetime import datetime, timezone

from cryptography import x509

WARN_DAYS = 60


def fetch_cert(host, port, timeout=5):
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE               # inspection only
    with socket.create_connection((host, port), timeout=timeout) as sock:
        with ctx.wrap_socket(sock, server_hostname=host) as tls:
            return x509.load_der_x509_certificate(tls.getpeercert(binary_form=True))


def not_after(cert):
    value = getattr(cert, "not_valid_after_utc", None)
    return value or cert.not_valid_after.replace(tzinfo=timezone.utc)


def main(targets):
    now = datetime.now(timezone.utc)
    for target in targets:
        host, port = target.split(":")
        try:
            cert = fetch_cert(host, int(port))
            days = (not_after(cert) - now).days
            subject = cert.subject.rfc4514_string()
            status = "EXPIRED" if days < 0 else "RENEW" if days < WARN_DAYS else "OK"
            print(f"{status:8}{target:22}{days:6} days  {subject}")
        except (OSError, ssl.SSLError) as exc:
            print(f"ERROR   {target:22} {exc}")


if __name__ == "__main__":
    main(sys.argv[1:])
```

**Output**

```text
OK      10.20.40.30:443         212 days  CN=gw-line2.ot.example,O=ExamplePlant
RENEW   10.20.30.21:443          41 days  CN=hmi-line2-01.ot.example,O=ExamplePlant
EXPIRED 10.20.30.50:8443         -3 days  CN=historian.ot.example,O=ExamplePlant
```

### OPC UA Security

#### Overview

OPC UA is a platform-independent, service-oriented standard (IEC 62541, published by the OPC Foundation as the OPC 10000 series) for exchanging industrial data and information models. Unlike older protocols, its security model is part of the specification and is not an add-on. It supports a client/server model and a publish/subscribe (PubSub) model.

The security architecture is layered:

| Layer | Purpose | Mechanism |
| --- | --- | --- |
| Application authentication | Verify that the client and server applications are trusted | Application instance certificates (X.509) and trust lists |
| Secure channel | Protect messages between the two applications | Message signing and encryption using a negotiated security policy |
| Session and user authentication | Identify the user or service account | User identity token (anonymous, username/password, X.509, or issued token) |
| Authorization | Control access to nodes and services | Roles, permissions, and access levels on nodes |
| Auditing | Record security-relevant events | Audit events generated by the server |

Relevant parts of the specification include Part 2 (security model), Part 4 (services), Part 6 (mappings, including the secure conversation protocol), Part 7 (profiles), Part 12 (discovery and global services), Part 14 (PubSub), and Part 18 (role-based security).

#### Transport Mappings

| Mapping | URL scheme | Security |
| --- | --- | --- |
| UA TCP binary with UA Secure Conversation | `opc.tcp://` | OPC UA's own secure channel (security policy and mode) |
| HTTPS | `opc.https://` or `https://` | TLS provides channel security |
| WebSockets | `opc.wss://` | TLS provides channel security [Unverified: confirm availability and profile support in the product's specification version] |
| PubSub over UDP, Ethernet | `opc.udp://`, `opc.eth://` | Message-level security (signing, encryption) using group keys |
| PubSub over MQTT or AMQP | `mqtts://`, `amqps://` | Broker transport TLS plus optional message-level security |

#### Security Modes and Security Policies

A secure channel is defined by two settings:

- **Message security mode:** `None`, `Sign`, or `SignAndEncrypt`.
- **Security policy:** a URI that fixes the algorithms and key sizes.

| Mode | Authentication of peers | Integrity | Confidentiality | Use |
| --- | --- | --- | --- | --- |
| None | Application certificates not used for the channel | No | No | Test and discovery only; avoid in production |
| Sign | Yes | Yes (signatures on all messages) | No | Integrity-only; payload stays visible to monitoring |
| SignAndEncrypt | Yes | Yes | Yes | Recommended default for production |

| Security policy | Key and algorithm summary | Status |
| --- | --- | --- |
| None | No security | Discovery or test only |
| Basic128Rsa15 | RSA PKCS#1 v1.5, AES-128-CBC, SHA-1 | Deprecated; disable |
| Basic256 | RSA-OAEP (SHA-1), AES-256-CBC, SHA-1 | Deprecated; disable |
| Basic256Sha256 | RSA 2048 to 4096, AES-256-CBC, HMAC-SHA256, RSA-OAEP | Widely supported baseline |
| Aes128_Sha256_RsaOaep | RSA 2048 to 4096, AES-128-CBC, HMAC-SHA256, RSA-OAEP | Current policy |
| Aes256_Sha256_RsaPss | RSA 2048 to 4096, AES-256-CBC, HMAC-SHA256, RSA-PSS signatures | Current policy; preferred RSA option where available |
| ECC-based policies (for example, ECC_nistP256, ECC_nistP384, ECC_brainpoolP256r1, ECC_curve25519) | Elliptic-curve keys and key agreement | Introduced in later specification versions [Unverified: confirm product and SDK support, since adoption is still growing] |

Exact policy lists, deprecation status, and SHA-1 handling depend on the specification version and the product's implemented profiles, so confirm against the vendor's documentation.

```mermaid
flowchart TD
    S["Choose security for an OPC UA connection"] --> Q1{"Is the traffic crossing a zone boundary or untrusted network?"}
    Q1 -->|Yes| E["Use SignAndEncrypt with a current policy"]
    Q1 -->|No| Q2{"Is payload visibility needed for passive monitoring and risk is accepted?"}
    Q2 -->|Yes| SG["Sign mode with a current policy, plus compensating controls"]
    Q2 -->|No| E
    E --> A["Require trusted certificates and non-anonymous user authentication"]
    SG --> A
    N["Mode None"] -.->|"Never in production"| X["Allow only for isolated lab testing and discovery"]
```

#### Application Instance Certificates and Trust Lists

Every OPC UA application (server or client) has an **application instance certificate** and private key. The receiver validates:

1. The certificate signature chain to a trusted CA, or the certificate itself is present in the trust list (for self-signed certificates).
2. The validity period (current time within `notBefore` and `notAfter`).
3. Key usage and extended key usage (for example, `digitalSignature`, `keyEncipherment`, `serverAuth`, `clientAuth`).
4. The **application URI** in the certificate's subject alternative name, which must match the application URI the peer declares.
5. For servers, the hostname or IP address in the subject alternative name must match the endpoint being contacted.
6. Revocation status, where a CRL is available.
7. Key length and algorithm requirements of the chosen security policy.

Each application maintains stores, typically named `own`, `trusted`, `issuers`, and `rejected`. A new unknown certificate is placed in `rejected`, and an administrator explicitly moves it to `trusted` after verifying the identity out-of-band. Many SDKs offer an "auto-accept untrusted certificates" option for convenience. This defeats mutual authentication and must be disabled in production.

**Example**

An OpenSSL configuration for a self-signed OPC UA server certificate (use a CA-signed certificate in production):

```ini
[req]
distinguished_name = dn
x509_extensions = v3_opcua
prompt = no

[dn]
C  = US
O  = ExamplePlant
CN = PLC-LINE2-01 OPC UA Server

[v3_opcua]
basicConstraints     = CA:FALSE
subjectKeyIdentifier = hash
keyUsage             = critical, digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment, keyCertSign
extendedKeyUsage     = serverAuth, clientAuth
subjectAltName       = URI:urn:exampleplant:plc-line2-01:opcua, DNS:plc-line2-01.ot.example, IP:10.20.40.11
```

```bash
openssl req -x509 -newkey rsa:3072 -nodes -days 365 -sha256 \
  -config opcua.cnf -keyout server_key.pem -out server_cert.pem
openssl x509 -in server_cert.pem -outform der -out server_cert.der
openssl x509 -in server_cert.pem -noout -ext subjectAltName
```

**Output**

```text
X509v3 Subject Alternative Name:
    URI:urn:exampleplant:plc-line2-01:opcua, DNS:plc-line2-01.ot.example, IP Address:10.20.40.11
```

#### Secure Channel and Session Establishment

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant S as OPC UA Server
    C->>S: Hello (UA TCP buffer sizes and endpoint URL)
    S-->>C: Acknowledge
    C->>S: GetEndpoints (discovery request)
    S-->>C: Endpoints with modes, policies, user token types, server certificate
    C->>S: OpenSecureChannel with client certificate and client nonce, encrypted to server public key
    S-->>C: OpenSecureChannel response with server nonce, channel ID, token ID, lifetime
    Note over C,S: Both sides derive signing keys, encryption keys, and IVs from the two nonces
    C->>S: CreateSession with client nonce and client certificate
    S-->>C: CreateSession response with server nonce, server certificate, server signature
    C->>S: ActivateSession with client signature and user identity token
    S-->>C: ActivateSession response
    C->>S: Read, Write, Browse, Subscribe (protected by Sign or SignAndEncrypt)
    S-->>C: Responses and notifications
    Note over C,S: Security token renewed before channel lifetime expires
```

The symmetric keys are derived from the exchanged nonces with a pseudo-random function based on HMAC:

$$A(0) = seed,\quad A(i) = \text{HMAC}(secret, A(i-1))$$



$$P_{hash}(secret, seed) = \text{HMAC}(secret, A(1)\,\|\,seed)\;\|\;\text{HMAC}(secret, A(2)\,\|\,seed)\;\|\;\cdots$$

Each side uses one party's nonce as the secret and the other's as the seed to derive its own signing key, encryption key, and initialization vector. Key derivation of this form is also used in TLS 1.2's PRF. TLS 1.3 uses HKDF.

The channel has a **token lifetime**. The client must renew the security token before it expires, which refreshes key material and limits exposure if a key is compromised. Sequence numbers within the channel provide replay protection.

#### User Authentication and Authorization

User authentication is independent of the secure channel. The server advertises supported **user identity token** types for each endpoint:

| Token type | Description | Guidance |
| --- | --- | --- |
| Anonymous | No user identity | Disable on production endpoints, or restrict to minimal read access |
| UserName | Username and password, encrypted using the token policy | Use only over SignAndEncrypt channels; avoid shared accounts |
| X509 | Client proves possession of a user certificate private key | Strong option for service accounts and engineers |
| IssuedToken | Token from an external identity provider (for example, JWT, Kerberos) | Supports centralized identity management |

Each token policy carries its own security policy. If the token's policy is `None` and the channel is also `None`, the credential can travel in cleartext, so require non-`None` policies for user authentication.

**Role-based access control (RBAC).** Later versions of the specification define roles that are mapped to user identities, applications, or endpoints, and permissions attached to nodes in the address space. Well-known roles include `Anonymous`, `AuthenticatedUser`, `Observer`, `Operator`, `Engineer`, `Supervisor`, `ConfigureAdmin`, and `SecurityAdmin`. Permissions control browsing, reading, writing, calling methods, and receiving events. Confirm that the target product implements these features, since support is profile-dependent.

| Role (example mapping) | Typical permissions |
| --- | --- |
| Observer | Browse and read process values |
| Operator | Read, write setpoints within allowed nodes, acknowledge alarms |
| Engineer | Operator rights plus configuration nodes and methods |
| SecurityAdmin | Manage certificates, trust lists, and users |

#### Global Discovery Server and Certificate Management

OPC UA Part 12 defines a **Global Discovery Server (GDS)** that provides application registration and certificate management:

- **Pull management.** The application requests certificates and trust lists from the GDS.
- **Push management.** The GDS or an administration tool pushes new certificates and trust lists to the application through standard server configuration methods.

Using a GDS automates certificate renewal and trust list distribution, reduces manual stores handling, and is the recommended approach for larger OPC UA deployments. Support in individual devices varies, so check the product's conformance profile.

#### PubSub Security

PubSub removes the direct client/server connection, so the secure channel model does not apply. Instead:

- Messages are **signed** or **signed and encrypted** at the message level, per security group.
- Publishers and subscribers obtain **group keys** from a **Security Key Service (SKS)**, which distributes keys and handles key rotation.
- Security policies for PubSub (for example, AES-128-CTR or AES-256-CTR variants with HMAC) define algorithms [Unverified: confirm exact policy URIs and support in the target product].
- Message sequence numbers help detect replay.
- If the PubSub traffic uses an MQTT or AMQP broker, protect the broker connection with TLS, and authenticate and authorize publishers and subscribers at the broker.

#### Auditing

OPC UA servers can generate **audit events** for security-relevant actions such as secure channel creation, session activation, certificate validation failures, node writes, method calls, and configuration changes. Forward these events to a central log system with synchronized time to support detection and investigation.

#### Typical Misconfigurations

| Misconfiguration | Risk | Fix |
| --- | --- | --- |
| Endpoint with SecurityMode `None` | No authentication, integrity, or confidentiality | Remove the endpoint; allow only secured endpoints |
| Anonymous user tokens enabled | Unauthenticated access to the address space | Disable or restrict with RBAC |
| Deprecated policies enabled (Basic128Rsa15, Basic256) | Weak algorithms | Allow only current policies |
| Auto-accepting untrusted certificates | Defeats application authentication | Require explicit trust and manage trust lists |
| Self-signed certificates reused across devices | Compromise of one key affects many devices | Issue unique certificates per application |
| Application URI mismatch or missing SAN | Connection failures or insecure workarounds | Generate certificates with correct URI, DNS, and IP entries |
| Certificates never renewed | Outages when they expire | Automate renewal and monitor expiry |
| Default credentials | Easy compromise | Change defaults at commissioning |
| Overly broad write permissions | Process manipulation by compromised clients | Apply least privilege with roles and node permissions |

#### Client Example: Secured Connection

The following client uses the open-source `asyncua` Python library. API names and behavior can vary by library version, so verify against the installed release. The client certificate's application URI must match the `application_uri` value set in the client.

```python
#!/usr/bin/env python3
"""Connect to an OPC UA server with Basic256Sha256 and SignAndEncrypt."""
import asyncio
import os

from asyncua import Client

URL = "opc.tcp://10.20.40.11:4840"


async def main():
    client = Client(URL)
    client.application_uri = "urn:exampleplant:ews-01:client"
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem,server_cert.der"
    )
    client.set_user("opc_reader")
    client.set_password(os.environ["OPC_PASSWORD"])   # never hard-code credentials
    async with client:
        node = client.get_node("ns=2;s=Line2.Tank1.Level")
        print("Tank1 level:", await node.read_value())


asyncio.run(main())
```

**Output**

```text
Tank1 level: 63.7
```

Passing the server certificate in the security string pins the expected server identity. Without it, the client would need to rely on another trust mechanism.

#### Server Example: Restricting Policies

```python
#!/usr/bin/env python3
"""OPC UA server that offers only SignAndEncrypt with Basic256Sha256."""
import asyncio

from asyncua import Server, ua


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/plant")
    server.set_security_policy([ua.SecurityPolicyType.Basic256Sha256_SignAndEncrypt])
    await server.load_certificate("server_cert.der")
    await server.load_private_key("server_key.pem")
    async with server:
        print("Server running with SignAndEncrypt only")
        await asyncio.sleep(3600)


asyncio.run(main())
```

How a library enforces client-certificate trust differs. Some default configurations accept any well-formed client certificate unless a certificate validator or trust store is configured [Unverified: library- and version-specific], so test that unknown clients are rejected.

#### Auditing Endpoints

This script lists the endpoints a server advertises and flags weak settings. Endpoint discovery is read-only and unauthenticated by design, but run it only against systems you are authorized to assess.

```python
#!/usr/bin/env python3
"""List OPC UA endpoints and flag weak security settings."""
import asyncio
import sys

from asyncua import Client

DEPRECATED = {"Basic128Rsa15", "Basic256"}


async def audit(url):
    client = Client(url)
    endpoints = await client.connect_and_get_server_endpoints()
    for ep in endpoints:
        mode = ep.SecurityMode.name
        policy = ep.SecurityPolicyUri.split("#")[-1]
        tokens = [t.TokenType.name for t in ep.UserIdentityTokens]
        flags = []
        if mode == "None" or policy == "None":
            flags.append("NO-SECURITY")
        if policy in DEPRECATED:
            flags.append("DEPRECATED-POLICY")
        if "Anonymous" in tokens:
            flags.append("ANONYMOUS")
        print(f"{mode:16}{policy:24}{','.join(tokens):28}{' '.join(flags) or 'OK'}")


asyncio.run(audit(sys.argv[1]))
```

**Output**

```text
None            None                    Anonymous,UserName          NO-SECURITY ANONYMOUS
Sign            Basic256                UserName                    DEPRECATED-POLICY
SignAndEncrypt  Basic256Sha256          UserName,Certificate        OK
SignAndEncrypt  Aes256_Sha256_RsaPss    Certificate                 OK
```

(Values are illustrative.)

### CIP Security

#### Overview

**CIP Security** is ODVA's security extension for the Common Industrial Protocol (CIP), applied to EtherNet/IP networks. EtherNet/IP carries two kinds of traffic: **explicit messaging** over TCP (configuration, programming, diagnostics, and tag access) and **implicit messaging** over UDP (cyclic I/O data exchange). CIP Security protects both with TLS and DTLS and adds device identity, access policy, and management objects.

| Property | Description |
| --- | --- |
| Foundation | TLS for TCP-based explicit messaging, DTLS for UDP-based implicit I/O |
| Authentication | X.509 certificates, or pre-shared keys on resource-constrained devices |
| Integrity and confidentiality | Selectable by profile: integrity-only, or integrity plus encryption |
| Device identity | Each device holds its own credential and a trust anchor |
| Management | Security objects in the CIP object model configure credentials, policies, and certificates |
| Ports | Secure EtherNet/IP uses port 2221 for TLS and DTLS [Unverified: confirm in the current specification], alongside the standard EtherNet/IP ports 44818 (TCP and UDP) and 2222 (UDP I/O) used by unsecured traffic |

```mermaid
sequenceDiagram
    participant E as Engineering Workstation or Controller
    participant D as CIP Security Device
    E->>D: TCP connect to secure EtherNet/IP port 2221
    E->>D: TLS ClientHello
    D-->>E: ServerHello, device certificate, certificate request
    E->>D: Client certificate and key exchange
    Note over E,D: Mutual authentication complete, session keys established
    E->>D: Explicit CIP messages (identity reads, Forward_Open, configuration)
    Note over E,D: For a secured I/O connection, a DTLS session is established over UDP
    E->>D: DTLS handshake
    D-->>E: DTLS handshake completion
    D-->>E: Secured cyclic I/O data
    E->>D: Secured cyclic I/O data
```

#### Security Profiles

CIP Security defines profiles that determine which protections apply and what credentials are used.

| Profile | Authentication | Integrity | Encryption | Typical use |
| --- | --- | --- | --- | --- |
| EtherNet/IP Confidentiality Profile | Certificates (and optionally PSK) | Yes | Yes | Full protection where confidentiality is needed |
| EtherNet/IP Integrity Profile | Certificates (and optionally PSK) | Yes | No (authentication and integrity only) | Protect against tampering while keeping traffic visible to monitoring and lower processing cost |
| Pre-Shared Key Profile | Pre-shared keys | Yes | Selectable by cipher suite | Small, resource-constrained devices that cannot support a full PKI |
| PKI-based credential profile | X.509 certificates issued through a CA | Per above | Per above | Scalable deployments with centralized trust |

Exact profile names, supported cipher suites (for example, ECDHE-ECDSA suites with AES-based ciphers, or PSK suites for constrained devices), TLS versions, and optional features differ between ODVA specification editions and devices [Unverified: confirm the mandatory and optional algorithm lists in the current CIP Security specification]. Later editions also add user authentication and authorization features for engineering and operator access [Unverified: confirm availability per product].

**Key Points**

- The **Integrity Profile** provides authentication and tamper protection without encryption, so a passive monitoring sensor can still decode CIP commands. Choose it where protocol visibility is a design requirement and confidentiality of process data is not.
- The **Confidentiality Profile** protects payloads, but passive sensors then cannot decode CIP content and must rely on metadata and endpoint logs.
- Because CIP Security uses cryptographic protection with certificates, it relies on the same PKI practices described earlier: correct time, trust anchors, enrollment, and renewal.

#### Security Objects and Configuration

CIP Security adds standard objects that devices expose through CIP:

| Object | Role |
| --- | --- |
| CIP Security Object | Holds the device's overall security configuration and state, such as enabled profiles |
| EtherNet/IP Security Object | Controls which secure EtherNet/IP behaviors are permitted, trusted authorities, allowed cipher suites, and PSK configuration |
| Certificate Management Object | Manages device certificates, certificate signing requests, and trust anchors |
| Supporting objects (for example, a File Object) | Support transfer of credential or certificate data |

A configuration tool, typically from the controller vendor, acts as the policy and certificate management point. For example, vendors provide a system service that acts as a certificate authority and a policy manager application that defines which devices trust which others and what profiles apply. The tools used and their capabilities are vendor-specific.

#### Deployment Workflow

```mermaid
flowchart TD
    A["Inventory EtherNet/IP devices and firmware"] --> B["Identify devices that support CIP Security"]
    B --> C["Define security zones and which connections require protection"]
    C --> D["Select profile per connection: Integrity or Confidentiality"]
    D --> E["Establish CA and policy tool, set trust anchors"]
    E --> F["Enroll devices: provision certificates or PSKs"]
    F --> G["Test in lab: handshake, I/O update rates, failover, tool access"]
    G --> H["Pilot in one cell during a maintenance window"]
    H --> I["Enforce: reject unsecured connections to protected devices"]
    I --> J["Monitor certificates, connections, and security events"]
    J --> K["Renew and rotate before expiry"]
```

#### Mixed Environments

Most plants contain a mix of CIP Security-capable and legacy devices. Typical strategies:

- Enable CIP Security on devices that support it, and place devices that cannot support it into protected zones behind firewalls with industrial protocol inspection.
- Use a security-capable controller or gateway as a boundary that terminates secure sessions toward modern devices while communicating over a segmented, restricted link to legacy devices.
- Do not disable unsecured communication on a device until all clients that need it have been moved to secure communication, or they will lose access.
- Maintain an exception record for each legacy device with compensating controls and a replacement plan.

#### Firewall and Monitoring Considerations

Conduit rules must permit the secure ports in addition to, or instead of, the standard EtherNet/IP ports.

**Example**

A firewall policy that permits only the engineering workstation to reach a controller subnet on the secure EtherNet/IP port, and logs other attempts:

```bash
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -s 10.20.30.10 -d 10.20.40.0/24 -p tcp --dport 2221 -j ACCEPT
iptables -A FORWARD -s 10.20.30.10 -d 10.20.40.0/24 -p udp --dport 2221 -j ACCEPT
iptables -A FORWARD -d 10.20.40.0/24 -j LOG --log-prefix "PLC-ZONE-DROP: "
iptables -A FORWARD -d 10.20.40.0/24 -j DROP
```

Observe secure session establishment in a capture to confirm that handshakes succeed. Wireshark may need a "Decode As" setting for non-standard ports:

```bash
tshark -r line2_capture.pcapng -Y "tcp.port==2221 && tls.handshake" \
  -T fields -e frame.time_relative -e ip.src -e ip.dst -e tls.handshake.type
```

**Output**

```text
0.002100  10.20.30.10  10.20.40.11  1
0.004800  10.20.40.11  10.20.30.10  2,11,13
0.009300  10.20.30.10  10.20.40.11  11,16,15
0.011200  10.20.40.11  10.20.30.10  20
```

The handshake type values 1, 2, 11, 13, 15, 16, and 20 correspond to ClientHello, ServerHello, Certificate, CertificateRequest, CertificateVerify, ClientKeyExchange, and Finished (illustrative TLS 1.2-style exchange).

If a sensor sees only encrypted TLS or DTLS records on port 2221, it can still report who talks to whom, how often, how much data, and handshake metadata, but not CIP service codes or tag names.

#### Performance and Capacity

- Secure I/O connections add processing overhead per packet and a handshake at connection setup. Test achievable Requested Packet Interval (RPI) values and the maximum number of secure connections per device.
- Controllers may have a limited number of concurrent TLS sessions, so a large number of clients (HMIs, historians, engineering tools) can exhaust capacity.
- Reconnect storms after a network interruption can overload a device with simultaneous handshakes. Test recovery behavior in the lab.

### Other Secure Industrial Protocols

| Protocol | Security mechanism | Notes |
| --- | --- | --- |
| Modbus/TCP | Modbus/TCP Security: TLS with mutual authentication, and optional role information in certificates; registered port 802 | Adoption is limited; many Modbus devices have no native support, so TLS proxies or gateways are used |
| PROFINET | PROFINET Security (security classes defined by PI), including authenticated and optionally encrypted communication and secure device onboarding | Product support is still developing [Unverified: confirm per product] |
| Siemens S7 | Newer S7-1500 and S7-1200 firmware supports TLS-secured communication for programming and HMI traffic and access protection levels | Version-specific; enable and verify on each controller |
| DNP3 | Secure Authentication (challenge-response with HMAC, defined in IEEE 1815), or DNP3 over TLS | Secure Authentication authenticates but does not encrypt |
| IEC 60870-5-104 and IEC 61850 | IEC 62351 series: TLS profiles (Part 3), authentication for 61850 messages (Part 6), key management (Part 9) | Widely used in power systems |
| MQTT | TLS on port 8883, client certificates or username/password, broker access control | Common in IIoT and Sparkplug architectures |
| HTTPS, syslog over TLS, SNMPv3, SSH | Standard TLS or SSH-based protection | Used for web interfaces, logging, management |
| BACnet | BACnet/SC (Secure Connect) uses TLS over WebSockets | Building automation |

### Protocol-Level Versus Network-Level Protection

Protocol-level security is not the only option. Different layers solve different problems.

| Approach | Layer | Strengths | Limitations |
| --- | --- | --- | --- |
| Native secure protocol (OPC UA, CIP Security) | Application | End-to-end authentication and fine-grained identity; understands the protocol | Requires device support and PKI |
| TLS or DTLS wrapper or proxy | Transport | Retrofits protection to legacy protocols using gateways | Adds a device in the path; the legacy hop remains unprotected |
| IPsec VPN | Network | Protects all traffic between gateways, protocol-independent | Complexity; limited device support; performance and MTU effects |
| MACsec (IEEE 802.1AE) | Data link | Line-rate hop-by-hop encryption | Requires supporting switches and key management; protects links, not end-to-end |
| Segmentation and firewalls | Network | Limits who can reach whom | Does not authenticate or protect packets from an attacker already inside the zone |
| Physical protection | Physical | Prevents tapping | Does not cover remote or wireless exposure |

These approaches complement each other. A typical layered design uses segmentation to restrict reachability, native secure protocols where supported, and gateways or link-layer encryption to protect legacy devices.

### Visibility and Monitoring with Encrypted Protocols

Encryption protects data from attackers, and also from passive monitoring tools. Plan visibility deliberately:

| Strategy | Description |
| --- | --- |
| Choose integrity-only modes where appropriate | OPC UA `Sign` mode or the CIP Security Integrity Profile keeps payloads visible while preventing tampering |
| Monitor metadata | Flows, handshake parameters, certificate details (visible in TLS 1.2, but encrypted in TLS 1.3), connection counts, and timing remain observable |
| Use TLS client and server fingerprints | Fingerprinting methods (for example, JA3 and JA4) identify unexpected client software or libraries |
| Rely on endpoint logs | OPC UA audit events, controller diagnostics, and HMI logs describe actions that the network cannot see |
| Terminate TLS at a controlled inspection point | A gateway can decrypt, inspect, and re-encrypt traffic, but it holds keys and becomes a high-value target and added latency source |
| Monitor the PKI itself | Alert on unusual certificate issuance, unknown certificates in trust lists, and handshake failures |
| Verify logic integrity separately | Compare controller logic hashes to trusted baselines, independent of the transport |

### Threats and Mitigations

| Threat | Description | Mitigation |
| --- | --- | --- |
| Man-in-the-middle | Attacker intercepts and relays traffic | Mutual authentication, certificate pinning or strict trust lists, hostname and URI checks |
| Downgrade | Attacker forces weaker version or policy | Disable legacy versions, policies, and `None` endpoints; set minimum versions |
| Replay | Valid messages re-sent | Sequence numbers, nonces, and channel tokens; disable TLS 1.3 0-RTT for commands |
| Credential and key theft | Private keys extracted from engineering workstations or backups | Hardware-backed key storage, restricted file permissions, encrypted backups, rotation after exposure |
| Certificate trust abuse | Rogue certificate added to a trust list, or auto-accept enabled | Controlled trust list changes, change-management approval, alerts on trust store modifications |
| Expired or mismatched certificates | Outage or insecure workaround | Automated renewal, expiry monitoring, correct SAN entries, reliable time sync |
| Time manipulation | Attacker alters device time to make certificates appear valid or invalid | Authenticated time sources, monitoring for time drift |
| Handshake exhaustion | Many connection attempts exhaust CPU or connection slots | Network access controls, rate limiting, connection limits per source |
| Weak or reused PSKs | Pre-shared keys guessed or shared widely | Unique high-entropy PSKs per device pair, rotation process |
| Implementation vulnerabilities | Flaws in TLS or OPC UA stacks and embedded libraries | Vendor patching, component inventory (SBOM), exposure reduction, virtual patching |
| Weak authorization behind strong channels | A trusted but compromised client writes to process values | Least-privilege roles, node-level permissions, command allow-lists |

**Key Points**

- Secure channels authenticate endpoints, not intentions. A compromised engineering workstation with a valid certificate can still send harmful commands, so authorization, monitoring, and segmentation remain necessary.
- Mixed secure and unsecure endpoints on the same device undermine security, because an attacker will choose the weakest option.

### Crypto Agility and Post-Quantum Considerations

Industrial equipment may remain in service for 15 to 30 years, which is longer than typical cryptographic lifetimes. Practices that preserve flexibility:

- Prefer products with updatable firmware and configurable security policies.
- Avoid hard-coding algorithms, key sizes, or certificate formats in system designs.
- Record which algorithms each asset supports in the asset inventory.
- Track the standardization of post-quantum algorithms. NIST published its first post-quantum standards in 2024: FIPS 203 (ML-KEM, key encapsulation), FIPS 204 (ML-DSA, signatures), and FIPS 205 (SLH-DSA, hash-based signatures). Hybrid key exchange (classical plus post-quantum) is being introduced in general-purpose TLS libraries.
- Consider the risk of **harvest now, decrypt later** for data that must remain confidential for many years.

Support for post-quantum algorithms in PLCs, OPC UA, and CIP Security is not yet established, and adoption timing is uncertain [Speculation: widespread OT support likely follows IT adoption by several years].

### Standards and Guidance

| Source | Relevance |
| --- | --- |
| IEC 62443-3-3 | System requirements, including SR 1.2 (software process and device identification and authentication), SR 1.8 (PKI certificates), SR 1.9 (strength of public key authentication), SR 3.1 (communication integrity), SR 4.1 (information confidentiality), SR 4.3 (use of cryptography) |
| IEC 62443-4-2 | Component equivalents (for example, CR 1.2, CR 1.8, CR 1.9, CR 3.1, CR 4.1, CR 4.3) for embedded devices and software |
| IEC 62541 / OPC 10000 | OPC UA specification, including security model and profiles |
| ODVA CIP Security specification (CIP Networks Library, Volume 8) | CIP Security objects, profiles, and requirements [Unverified: confirm current volume numbering] |
| IEC 62351 | Security for power system communication protocols |
| RFC 8446, RFC 5246, RFC 9147, RFC 6347 | TLS 1.3, TLS 1.2, DTLS 1.3, DTLS 1.2 |
| NIST SP 800-52 Rev. 2 | Guidelines for selecting and configuring TLS |
| NIST SP 800-57 | Key management recommendations and key-size guidance |
| NIST SP 800-82 Rev. 3 | OT security guidance, including cryptographic protection of communications |
| BSI TR-02102 series | Cryptographic mechanisms recommendations |
| BSI OPC UA security analysis | Independent analysis of the OPC UA security architecture |

### Migration Roadmap

```mermaid
flowchart TD
    P1["Phase 1: Assess protocols, devices, firmware, and crypto capabilities"] --> P2["Phase 2: Prioritize by consequence, exposure, and device support"]
    P2 --> P3["Phase 3: Design PKI, trust model, profiles, and exception handling"]
    P3 --> P4["Phase 4: Lab validation on identical hardware and firmware"]
    P4 -->|Fails capacity or timing tests| P3
    P4 -->|Passes| P5["Phase 5: Pilot in one zone during an approved window"]
    P5 --> P6["Phase 6: Enforce secure-only communication zone by zone"]
    P6 --> P7["Phase 7: Operate: monitor, renew, rotate, audit"]
    P7 -->|"New devices, changes, new threats"| P1
```

**Phase detail**

1. **Assess.** List all communication paths, protocols, ports, and the security features each endpoint supports (TLS version, OPC UA policies, CIP Security profile, key storage).
2. **Prioritize.** Start with conduits that cross zones, remote access paths, safety-related systems, and high-consequence processes.
3. **Design.** Define PKI structure, certificate profiles (including OPC UA application URIs and SAN entries), validity periods, enrollment method, trust list ownership, and which connections use Sign versus SignAndEncrypt.
4. **Validate in the lab.** Test handshake success, I/O update rates, number of concurrent secure sessions, failover and redundancy, tool compatibility, certificate renewal, and behavior at certificate expiry.
5. **Pilot.** Apply to a single cell or line with rollback procedures.
6. **Enforce.** Disable `None` endpoints and unsecured services after all clients are migrated.
7. **Operate.** Track certificate expiry, review trust lists, rotate keys, and keep security configurations under change control.

### Metrics

| Metric | Description |
| --- | --- |
| Secure communication coverage | Share of in-scope connections using an authenticated and integrity-protected channel |
| Encrypted share | Share of connections that also provide confidentiality |
| Insecure endpoint count | Endpoints offering `None` security, anonymous access, or deprecated policies |
| Certificate health | Share of certificates with more than a defined number of days to expiry |
| Mean time to renew | Average time to complete renewals relative to expiry |
| Trust list drift | Number of unapproved changes to trust lists or CA stores |
| Handshake failure rate | Failed secure session establishments per period, by cause |
| Cipher and version compliance | Share of endpoints meeting the baseline TLS and OPC UA policy configuration |

$$\text{Secure Coverage} = \frac{N_{\text{secured connections}}}{N_{\text{in-scope connections}}} \times 100\%$$

The denominator depends on a complete communication inventory. Validate it against independent sources such as network captures and firewall rules.

### Common Pitfalls and Best Practices

**Pitfalls**

- Leaving `None` or anonymous endpoints enabled "temporarily" and never removing them
- Enabling auto-accept of untrusted certificates to avoid trust management work
- Using one shared certificate or key across many devices
- Using certificates without correct subject alternative names, then disabling hostname or URI validation to compensate
- Ignoring certificate expiry until a production outage occurs
- Letting device clocks drift so that valid certificates are rejected
- Enforcing secure-only communication before testing controller handshake capacity and recovery behavior
- Assuming encryption removes the need for authorization, segmentation, and monitoring
- Storing private keys and PSKs in plain files on engineering workstations or in unprotected backups
- Neglecting to inventory which algorithms and TLS versions each device supports

**Best Practices**

- Use mutual authentication with unique per-device credentials
- Standardize on a small set of approved TLS versions, OPC UA security policies, and CIP Security profiles
- Run a PKI with an offline root and an online issuing CA, and automate enrollment and renewal where supported
- Protect private keys in hardware-backed storage where devices allow it
- Select Sign or Integrity-only modes only as a documented decision, with compensating monitoring
- Combine channel security with role-based authorization and least privilege
- Synchronize time using authenticated sources
- Forward audit and security events to a central system and alert on trust store changes
- Test in a lab on identical hardware and firmware, and validate capacity and recovery
- Record exceptions for legacy devices with compensating controls and a replacement plan
- Design for crypto agility, and verify product documentation and conformance statements before procurement

**Conclusion**

Secure industrial protocols close the gap left by legacy protocols that trust every host on the network. TLS and DTLS supply the cryptographic foundation. OPC UA embeds application authentication, message protection, user authentication, and authorization into its own model. CIP Security brings TLS and DTLS-based authentication, integrity, and optional encryption to EtherNet/IP explicit and I/O traffic. Success depends less on algorithm choice than on disciplined certificate management, correct time, tested device capacity, deliberate trade-offs between confidentiality and monitoring visibility, and layered controls that include segmentation and authorization. Because capabilities, profiles, and supported algorithms vary by product, firmware version, and specification edition, validate each design against vendor documentation and lab testing before enforcing it in production.

**Related Topics**

- Public Key Infrastructure and Certificate Management for Industrial Systems
- OPC UA Information Modeling and Server Configuration
- OPC UA PubSub and MQTT Architectures
- EtherNet/IP and CIP Protocol Fundamentals
- PROFINET Security and Modbus/TCP Security
- Network Segmentation and Zone and Conduit Design
- IEC 62443 Framework
- OT Network Monitoring and Intrusion Detection
- Hardware Roots of Trust, Secure Boot, and Key Storage in Controllers
- Time Synchronization (NTP and PTP) for Industrial Networks
- Post-Quantum Cryptography Readiness for OT
- Secure Remote Access for Industrial Systems