## Post-Quantum Cryptography in Industrial Systems


### Scope and Motivation

**Post-Quantum Cryptography (PQC)** is the family of cryptographic algorithms designed to resist attacks from both classical and quantum computers. These algorithms run on ordinary hardware. They replace the public-key mechanisms (key exchange, key encapsulation, and digital signatures) that a sufficiently large quantum computer would break. PQC is distinct from **quantum key distribution (QKD)**, which uses quantum physics to distribute keys and needs dedicated optical hardware. Most government and industry guidance favors PQC over QKD for general infrastructure.

Industrial systems are an unusually difficult PQC migration target for four reasons:

| Factor | Why it matters for PQC |
| --- | --- |
| **Long asset lifecycles** | Controllers, RTUs, drives, and protection relays commonly run 15 to 25 years. Devices installed today will still be in service when a cryptographically relevant quantum computer (CRQC) may exist. |
| **Long-lived trust anchors** | Firmware-signing keys, device identity certificates, and root CAs are often burned in at manufacture and are hard to replace in the field. |
| **Constrained hardware and links** | Microcontrollers with small flash and RAM, serial radios, cellular IoT, and satellite links make larger keys and signatures costly. |
| **Availability and safety constraints** | Cryptographic changes require management of change (MOC), testing, and sometimes recertification. Downtime windows are scarce. |

A RAND report on this subject observes that the cryptographic vulnerabilities created by quantum computing do not affect IT and OT in the same way, so OT needs its own evaluation framework and mitigation priorities. The report argues that despite IT/OT convergence, significant differences remain between the two environments. [rand](https://www.rand.org/pubs/research_reports/RRA2427-1.html)

Many industrial protocols carry no cryptography at all (for example plain Modbus/TCP). PQC does not fix that gap. It matters wherever public-key cryptography is already present or is about to be added: TLS, IPsec, SSH, OPC UA secure channels, certificate-based device identity, secure boot, and signed firmware.

---

### The Quantum Threat Model

#### What Quantum Computers Break

| Primitive | Quantum algorithm | Effect | Response |
| --- | --- | --- | --- |
| RSA, finite-field Diffie-Hellman | Shor's algorithm | Broken in polynomial time | Replace |
| ECDH, ECDSA, EdDSA (P-256, X25519, Ed25519, etc.) | Shor's algorithm | Broken in polynomial time | Replace |
| AES-128 | Grover's algorithm | Theoretical reduction toward 64-bit-equivalent search effort, with large practical overhead | Prefer AES-256 for long-lived data |
| AES-256 | Grover's algorithm | Roughly 128-bit-equivalent effort | Acceptable |
| SHA-256/384/512, HMAC | Grover and related generic attacks | Margin reduced but not broken | Use outputs of 256 bits or more |

Grover's algorithm gives a quadratic speedup for unstructured search, so an $n$-bit key offers about $n/2$ bits of quantum security:

$$\text{work} \approx 2^{n/2}$$

Symmetric cryptography (AES-GCM, MACsec, HMAC) is therefore **not** the urgent problem. Public-key cryptography is.

#### Two Attack Patterns

1. **Harvest now, decrypt later (HNDL).** An adversary records encrypted traffic today and decrypts it after a CRQC exists. This threatens **confidentiality** of data that must stay secret for years: process recipes, proprietary control logic, topology and configuration data, and long-term operational records. It matters most on links an attacker can capture: WAN and site-to-site links, remote access, cellular and satellite backhaul, and cloud connections.
2. **Trust now, forge later.** An adversary who can later derive a private key could forge signatures. This threatens **authenticity and integrity**: firmware images, device certificates, code signing, and root CAs. A device that trusts a classical-only root key for 20 years is exposed on the day that key can be forged, and the exposure cannot be fixed by recording alone.

#### Timeline Reasoning (Mosca Inequality)

Let $X$ be the number of years the data or trust must remain secure, $Y$ the years needed to migrate, and $Z$ the years until a CRQC exists. Migration is already late if:

$$X + Y > Z$$

**Example**

Suppose a protection relay's firmware-signing root must stay trustworthy for $X = 20$ years, a supplier-wide migration of fielded devices will take $Y = 5$ years, and a planner assumes $Z = 15$ years.

$$X + Y = 25 > 15$$

The inequality is violated by 10 years. $Z$ is genuinely uncertain [Speculation], and resource estimates for quantum factoring have tended to fall over time as algorithms improve (a 2025 estimate for RSA-2048 is often cited as needing under one million noisy physical qubits, which should be verified at the source). The inequality is useful mainly because $X$ and $Y$ are large in industrial settings, so even a pessimistic $Z$ puts long-lived OT assets at risk.

---

### Standards and Algorithms

#### NIST Standardization Status

ML-KEM (FIPS 203), ML-DSA (FIPS 204), and SLH-DSA (FIPS 205) were finalized in August 2024, while FN-DSA (FIPS 206) was still a draft in mid-2026 with a final standard expected in late 2026 or early 2027. NIST also selected HQC as a backup key-establishment algorithm based on a different mathematical approach than ML-KEM, with a draft standard expected in 2026 and a final version in 2027. Draft and planned standards can change, so verify current status at NIST before design decisions. [encryptionconsulting](https://www.encryptionconsulting.com/?p=94987)[cyberinsider](https://cyberinsider.com/nist-selects-hqc-as-a-backup-post-quantum-encryption-algorithm/)

| Standard | Algorithm (original name) | Function | Math basis | Status |
| --- | --- | --- | --- | --- |
| **FIPS 203** | ML-KEM (CRYSTALS-Kyber) | Key encapsulation | Module lattices | Final (Aug 2024) |
| **FIPS 204** | ML-DSA (CRYSTALS-Dilithium) | Digital signature | Module lattices | Final (Aug 2024) |
| **FIPS 205** | SLH-DSA (SPHINCS+) | Digital signature | Hash functions (stateless) | Final (Aug 2024) |
| **FIPS 206** | FN-DSA (FALCON) | Digital signature (compact) | NTRU lattices | Draft [Unverified for latest status] |
| **HQC** | HQC | Key encapsulation (backup to ML-KEM) | Error-correcting codes | Draft planned 2026, final planned 2027 |
| **NIST SP 800-208** | LMS/HSS, XMSS/XMSS-MT | Stateful hash-based signatures | Hash functions (stateful) | Final |

#### Size Comparison

Sizes dominate PQC deployment cost in constrained environments. Values below come from the algorithm specifications. Verify against the final standards, particularly for draft algorithms.

| Algorithm | Public key (bytes) | Ciphertext or signature (bytes) | Rough security category |
| --- | --- | --- | --- |
| X25519 (classical) | 32 | 32 (peer share) | Classical only |
| ECDSA P-256 (classical) | about 64 | about 64 to 72 | Classical only |
| RSA-2048 (classical) | 256 | 256 | Classical only |
| **ML-KEM-512** | 800 | 768 | Category 1 |
| **ML-KEM-768** | 1,184 | 1,088 | Category 3 |
| **ML-KEM-1024** | 1,568 | 1,568 | Category 5 |
| **ML-DSA-44** | 1,312 | 2,420 | Category 2 |
| **ML-DSA-65** | 1,952 | 3,309 | Category 3 |
| **ML-DSA-87** | 2,592 | 4,627 | Category 5 |
| **SLH-DSA-128s** | 32 | 7,856 | Category 1 |
| **SLH-DSA-128f** | 32 | 17,088 | Category 1 |
| **FN-DSA-512** (draft) | 897 | about 666 | Category 1 |
| **LMS** (height 10, Winternitz 8) | 56 | about 1,452 | Hash-based |
| **HQC-128** | about 2,249 | about 4,497 | Category 1 [verify against final] |

The shared secret produced by ML-KEM is 32 bytes at every parameter set.

#### Choosing Algorithms

| Need | Typical choice | Rationale |
| --- | --- | --- |
| General key establishment | ML-KEM-768 (hybrid with X25519) or ML-KEM-1024 | Fast, widely implemented, moderate size |
| General signatures, certificates | ML-DSA-65 | Balanced performance and size |
| Bandwidth-sensitive signatures | FN-DSA once final | Smallest lattice signatures, but implementation is complex (floating-point sampling) and HSM support should be verified |
| Conservative signature assumption | SLH-DSA | Security rests only on hash functions, at the cost of large signatures and slower signing |
| Firmware and software signing | LMS/HSS or XMSS, or ML-DSA | Hash-based schemes have small public keys and mature standards, but stateful signing requires strict state management |
| Backup KEM diversity | HQC (when final) | Different math from ML-KEM |

**Stateful hash-based signatures** (LMS, XMSS) are attractive for firmware because their security assumption is conservative and verification is cheap. Their critical operational risk is **state reuse**: each one-time key may sign only once, and a backup restore, a cloned HSM, or a parallel signing server that reuses an index can destroy security. Signing infrastructure must guarantee that state is never reused.

#### Hybrid Constructions

A **hybrid** key exchange runs a classical algorithm (for example X25519) and a PQ algorithm (ML-KEM) together and derives the session key from both shared secrets, so an attacker must break both. Hybrids hedge against both a future classical break of a new PQ algorithm and a quantum break of the classical one. The cost is extra bytes and complexity. Reporting from 2026 describes X25519 combined with ML-KEM as the common hybrid in TLS 1.3 handshakes, with broad rollout in major browsers, while signatures mostly stay on RSA or ECDSA with optional ML-DSA co-signing. [cloudmagazin](https://www.cloudmagazin.com/en/2026/04/14/post-quantum-migration-in-dach-enterprise-it-which-crypto/)

Policy differs by authority. NSA's CNSA 2.0 suite targets PQ algorithms at the highest parameter sets (ML-KEM-1024, ML-DSA-87, with LMS or XMSS for firmware signing), while several European agencies have recommended hybrids during the transition [Unverified, check current publications].

---

### Where Cryptography Lives in Industrial Systems

Before choosing algorithms, locate every use of public-key cryptography. The data plane is mostly symmetric and unaffected. The control and trust plane is where PQC matters.

| Layer | Examples | Public-key use | PQC relevance |
| --- | --- | --- | --- |
| **Remote and vendor access** | IPsec/IKEv2 VPN, SSH, TLS portals | Key exchange, certificates | High: exposed to capture |
| **Site-to-site and WAN links** | IPsec tunnels, TLS gateways, MPLS with encryption | Key exchange, authentication | High: long-lived captured traffic |
| **Control-center links** | SCADA to RTU over TLS, IEC 60870-5-104 or DNP3 tunnels | Certificates, key exchange | High to medium |
| **Application protocols** | OPC UA, MQTT over TLS, CIP Security, Modbus/TCP Security | X.509 certificates, key exchange | Medium: typically inside plant, but with long-lived certificates |
| **Device identity** | IEEE 802.1AR DevID, IEEE 802.1X EAP-TLS | Certificates | Medium to high: identities outlive crypto |
| **Secure boot and firmware update** | Bootloader verification, signed images | Signatures | High: trust-now-forge-later |
| **PKI and key management** | Root and issuing CAs, certificate lifecycle, HSMs | Signatures | High: everything depends on the roots |
| **Link-layer protection** | MACsec (IEEE 802.1AE) | Symmetric data plane, key distribution may use certificates | Data plane unaffected, key distribution method matters |
| **Real-time cyclic traffic** | PROFINET RT/IRT, EtherCAT, many fieldbuses | Usually none | Not applicable unless security profiles are added |
| **Long-term data stores** | Historian archives, backups | Envelope encryption with RSA/ECC-wrapped keys | Medium: re-wrap keys with PQ KEMs |

#### Protocol Notes

| Protocol | Cryptographic mechanism today | PQC consideration |
| --- | --- | --- |
| **OPC UA (IEC 62541)** | Security policies using X.509 certificates with RSA or ECC for session establishment and signing, then symmetric AES | No standardized PQ security policy that I can confirm [Unverified]. Research has proposed Hybrid-KEX, Hybrid, and PQ-only integrations. One published thesis evaluates three OPC UA integrations: two hybrid constructions and one purely post-quantum, with symbolic proofs of confidentiality and authentication properties. |
| **IEC 62351** (power-system security) | TLS profiles, authentication for GOOSE/SV using HMAC, key management with certificates | Symmetric authentication is quantum-resilient. Key distribution and TLS profiles need PQ updates. |
| **DNP3 Secure Authentication v5** | HMAC-based challenge-response with symmetric update keys, with some update-key methods using asymmetric cryptography | Symmetric core is robust. Asymmetric update-key change methods are vulnerable. |
| **CIP Security (EtherNet/IP)** | TLS and DTLS with X.509 certificates or pre-shared keys | Certificate and key exchange need hybrid or PQ profiles. DTLS adds fragmentation concerns. |
| **Modbus/TCP Security** | TLS with mutual X.509 authentication | Same as TLS: hybrid key exchange and PQ certificates. |
| **MQTT over TLS** | TLS 1.2 or 1.3 | Follows TLS PQC support in the library used. |
| **IPsec/IKEv2** | Classical DH or ECDH, certificate or PSK authentication | IKEv2 can add additional key exchanges (RFC 9370), enabling hybrid ML-KEM. |
| **SSH** | Classical key exchange, host and user keys | Hybrid key exchange options exist in recent OpenSSH versions (version-dependent). |
| **IEC 62443-3-3 and 4-2** | Require use of cryptography consistent with recognized practice | Algorithm-agnostic. Explicit PQC requirements are [Unverified]. [tu-darmstadt](https://tuprints.ulb.tu-darmstadt.de/id/eprint/21368) |

---

### Architecture: Crypto Gateways and Hybrid Tunnels

Because most fielded devices cannot be upgraded, the dominant near-term pattern is a **cryptographic gateway** at the boundary of a legacy zone. Industry commentary describes such a gateway terminating quantum-resistant sessions on its external side with ML-KEM for key establishment and ML-DSA for authentication, while keeping both classical and PQ key material during the transition and noting that PQ certificates are larger and that most commercial CAs do not yet offer them. [automation](https://www.automation.com/article/exploring-gateway-architectures-quantum-safe-industrial-networks)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" width="860" height="340" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="860" height="340" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">(svg_diagram) PQC Crypto Gateway Between Field Site and Control Center</text>
<rect x="20" y="60" width="170" height="150" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="105" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Legacy Field Zone</text>
<text x="105" y="112" text-anchor="middle" font-size="10" fill="#111111">PLCs, RTUs, relays</text>
<text x="105" y="130" text-anchor="middle" font-size="10" fill="#111111">Modbus, DNP3, IEC 104</text>
<text x="105" y="148" text-anchor="middle" font-size="10" fill="#111111">plain or classical crypto</text>
<text x="105" y="166" text-anchor="middle" font-size="10" fill="#111111">not upgradeable in place</text>
<rect x="230" y="60" width="190" height="150" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="325" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Site Crypto Gateway</text>
<text x="325" y="112" text-anchor="middle" font-size="10" fill="#111111">hybrid X25519 + ML-KEM-768</text>
<text x="325" y="130" text-anchor="middle" font-size="10" fill="#111111">ML-DSA or classical auth</text>
<text x="325" y="148" text-anchor="middle" font-size="10" fill="#111111">AES-256-GCM data plane</text>
<text x="325" y="166" text-anchor="middle" font-size="10" fill="#111111">crypto-agile, HSM-backed keys</text>
<rect x="460" y="60" width="150" height="150" rx="6" fill="#fde2e2" stroke="#b91c1c" />
<text x="535" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">WAN / Carrier</text>
<text x="535" y="112" text-anchor="middle" font-size="10" fill="#111111">traffic can be captured</text>
<text x="535" y="130" text-anchor="middle" font-size="10" fill="#111111">(harvest-now risk)</text>
<text x="535" y="156" text-anchor="middle" font-size="10" fill="#111111">hybrid tunnel keeps</text>
<text x="535" y="172" text-anchor="middle" font-size="10" fill="#111111">captured data protected</text>
<rect x="650" y="60" width="190" height="150" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="745" y="86" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Control-Center Gateway</text>
<text x="745" y="112" text-anchor="middle" font-size="10" fill="#111111">terminates hybrid tunnel</text>
<text x="745" y="130" text-anchor="middle" font-size="10" fill="#111111">hands off to SCADA / historian</text>
<text x="745" y="148" text-anchor="middle" font-size="10" fill="#111111">enforces cipher policy</text>
<text x="745" y="166" text-anchor="middle" font-size="10" fill="#111111">logs algorithm usage</text>
<line x1="190" y1="135" x2="228" y2="135" stroke="#444444" stroke-width="1.5" marker-end="url(#arr5)" />
<line x1="420" y1="135" x2="458" y2="135" stroke="#444444" stroke-width="1.5" marker-end="url(#arr5)" />
<line x1="610" y1="135" x2="648" y2="135" stroke="#444444" stroke-width="1.5" marker-end="url(#arr5)" />
<text x="209" y="126" text-anchor="middle" font-size="9" fill="#444444">legacy</text>
<text x="439" y="126" text-anchor="middle" font-size="9" fill="#444444">hybrid PQ</text>
<text x="629" y="126" text-anchor="middle" font-size="9" fill="#444444">hybrid PQ</text>
<rect x="230" y="250" width="190" height="56" rx="6" fill="#e0e7ff" stroke="#4338ca" />
<text x="325" y="272" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">PKI + HSM</text>
<text x="325" y="290" text-anchor="middle" font-size="10" fill="#111111">classical and PQ trust anchors</text>
<rect x="650" y="250" width="190" height="56" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="745" y="272" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Firmware Signing Service</text>
<text x="745" y="290" text-anchor="middle" font-size="10" fill="#111111">LMS/XMSS or ML-DSA, state-safe</text>
<path d="M325,250 L325,212" fill="none" stroke="#444444" stroke-width="1.3" stroke-dasharray="5,4" marker-end="url(#arr5)" />
<path d="M745,250 L745,212" fill="none" stroke="#444444" stroke-width="1.3" stroke-dasharray="5,4" marker-end="url(#arr5)" />
<text x="430" y="326" text-anchor="middle" font-size="10" fill="#444444">Gateway pattern protects links now; native PQ support in devices follows hardware refresh</text>
</svg>

#### Hybrid Handshake Flow

```mermaid
sequenceDiagram
    participant C as Field-side gateway
    participant S as Control-center gateway
    C->>S: ClientHello with X25519 share and ML-KEM-768 encapsulation key
    S->>C: ServerHello with X25519 share and ML-KEM ciphertext
    Note over C,S: Handshake secret derived from classical secret concatenated with PQ secret
    S->>C: Certificate chain and CertificateVerify signature
    C->>S: Client certificate and CertificateVerify when mutual authentication is used
    C->>S: Finished
    S->>C: Finished
    Note over C,S: Application data protected by AES-256-GCM, symmetric and quantum-resilient
```

---

### Cost Model: Size, Latency, and Fragmentation

PQC raises **handshake size**, not per-message cost. Once a session key exists, bulk traffic uses symmetric ciphers with unchanged cost. Handshake size matters on slow links, on devices that reconnect often (after power loss or roaming), and with UDP-based protocols where fragmentation is costly.

A first-order model of handshake time:

$$t_{hs} \approx t_{cpu} + \frac{8B}{R} + n_{rtt}\cdot RTT$$

where $B$ is handshake bytes, $R$ is link rate in bit/s, $n_{rtt}$ is the number of round trips, and $t_{cpu}$ is computation time on both ends.

**Example**

Compare raw cryptographic material for one server-authenticated TLS 1.3 handshake with a two-certificate chain (leaf plus intermediate):

| Component | Classical (X25519, ECDSA P-256) | Hybrid KEX + ML-DSA-65 |
| --- | --- | --- |
| Key shares (client plus server) | 32 + 32 = 64 B | 1,216 + 1,120 = 2,336 B |
| Two certificates (key + CA signature each) | 2 × (65 + 72) = 274 B | 2 × (1,952 + 3,309) = 10,522 B |
| CertificateVerify signature | 72 B | 3,309 B |
| **Total** | **about 410 B** | **16,167 B** |

The hybrid key shares are 1,184 + 32 = 1,216 B for the client (ML-KEM-768 encapsulation key plus X25519 share) and 1,088 + 32 = 1,120 B for the server (ML-KEM ciphertext plus X25519 share). The raw-material ratio is $16{,}167 / 410 \approx 39$.

Transmission time $8B/R$ at several link rates:

| Link rate | Classical (410 B = 3,280 bits) | PQ (16,167 B = 129,336 bits) |
| --- | --- | --- |
| 9.6 kbit/s (serial radio) | 0.34 s | 13.5 s |
| 60 kbit/s (cellular IoT class) | 55 ms | 2.2 s |
| 100 Mbit/s (plant Ethernet) | 0.033 ms | 1.3 ms |

On plant Ethernet the extra cost is negligible. On a 9.6 kbit/s radio link a full PQ-authenticated handshake is impractical, which is why constrained links need alternatives (see below). Real X.509 certificates add fixed overhead for names and extensions, so actual size ratios are somewhat smaller than the raw-material figure [Inference].

**Fragmentation.** With a typical TCP maximum segment size of about 1,460 bytes, 16,167 B needs about $\lceil 16167/1460 \rceil = 12$ segments, versus 1 for the classical case. Hybrid ClientHello messages (key share of 1,216 B plus other extensions) may no longer fit in one 1,500-byte packet. Middleboxes and firewalls that mishandle fragmented or large ClientHello messages can break handshakes, so test every inspection device in the path. DTLS over UDP needs explicit handshake fragmentation and retransmission handling.

**Mitigations for constrained links**

- Authenticate with a **symmetric pre-shared key** (256-bit) where certificates are impractical, with a PQ or hybrid key exchange layered on top for forward secrecy against harvest-now attacks.
- Use **session resumption** to avoid repeating the full handshake. Resumption keeps the symmetric session secret and is inexpensive.
- Use compact signatures (FN-DSA once final, or LMS for firmware) where bytes dominate.
- Reduce certificate chain depth, and consider pinning or raw public keys for fixed device pairs.
- Terminate the PQ handshake at a gateway on the reliable side of the constrained link.

---

### Example: ML-KEM and ML-DSA with liboqs (Python)

This example uses the Open Quantum Safe `liboqs-python` bindings. Mechanism names (`ML-KEM-768`, `ML-DSA-65`) depend on the liboqs version. Older releases use the earlier names `Kyber768` and `Dilithium3`.

```python
import oqs

KEM_ALG = "ML-KEM-768"
SIG_ALG = "ML-DSA-65"

with oqs.KeyEncapsulation(KEM_ALG) as receiver, oqs.KeyEncapsulation(KEM_ALG) as sender:
    pk = receiver.generate_keypair()
    ct, ss_sender = sender.encap_secret(pk)
    ss_receiver = receiver.decap_secret(ct)
    d = receiver.details
    print(f"KEM {KEM_ALG}: pk={d['length_public_key']} B, ct={d['length_ciphertext']} B, "
          f"ss={d['length_shared_secret']} B, secrets match: {ss_sender == ss_receiver}")

message = b"firmware-image-sha384-digest-placeholder"
with oqs.Signature(SIG_ALG) as signer, oqs.Signature(SIG_ALG) as verifier:
    pk = signer.generate_keypair()
    sig = signer.sign(message)
    ok = verifier.verify(message, sig, pk)
    d = signer.details
    print(f"SIG {SIG_ALG}: pk={d['length_public_key']} B, sig={len(sig)} B, verify: {ok}")
```

**Output**

```text
KEM ML-KEM-768: pk=1184 B, ct=1088 B, ss=32 B, secrets match: True
SIG ML-DSA-65: pk=1952 B, sig=3309 B, verify: True
```

---

### Example: Hybrid Key Derivation (Python)

This illustrates how a hybrid shared secret combines a classical and a PQ secret. It is for learning. Production protocols should use the construction defined by the protocol (for example the TLS 1.3 hybrid key schedule) and a vetted library, not custom combiners.

```python
import oqs
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric.x25519 import X25519PrivateKey
from cryptography.hazmat.primitives.kdf.hkdf import HKDF

CONTEXT = b"site-gw to control-center-gw hybrid v1"

def hybrid_key(ss_classical: bytes, ss_pq: bytes) -> bytes:
    # Both secrets feed one KDF: an attacker must recover BOTH inputs.
    return HKDF(algorithm=hashes.SHA256(), length=32, salt=None, info=CONTEXT).derive(
        ss_classical + ss_pq
    )

server_x = X25519PrivateKey.generate()
client_x = X25519PrivateKey.generate()

with oqs.KeyEncapsulation("ML-KEM-768") as server_kem:
    server_kem_pk = server_kem.generate_keypair()

    # Client: encapsulate to the server's ML-KEM key and run X25519
    with oqs.KeyEncapsulation("ML-KEM-768") as client_kem:
        ct, ss_pq_client = client_kem.encap_secret(server_kem_pk)
    ss_x_client = client_x.exchange(server_x.public_key())
    key_client = hybrid_key(ss_x_client, ss_pq_client)

    # Server: decapsulate and run X25519
    ss_pq_server = server_kem.decap_secret(ct)
    ss_x_server = server_x.exchange(client_x.public_key())
    key_server = hybrid_key(ss_x_server, ss_pq_server)

print("hybrid keys match:", key_client == key_server, "| key length:", len(key_client), "bytes")
```

**Output**

```text
hybrid keys match: True | key length: 32 bytes
```

---

### Example: OpenSSL Checks (Shell)

Native ML-KEM, ML-DSA, and SLH-DSA support is available in OpenSSL 3.5 and later. Algorithm and group names are version-dependent.

```bash
openssl version
openssl list -kem-algorithms | grep -i ml-kem
openssl list -signature-algorithms | grep -i ml-dsa

# Does a gateway negotiate the hybrid group?
openssl s_client -connect gateway.example.net:443 -groups X25519MLKEM768 -brief </dev/null

# Lab-only: ML-DSA-65 key and self-signed certificate
openssl genpkey -algorithm ML-DSA-65 -out lab_mldsa65.key
openssl req -new -x509 -key lab_mldsa65.key -subj "/CN=lab-ot-ca" -days 30 -out lab_mldsa65.crt
openssl x509 -in lab_mldsa65.crt -noout -text | grep -E "Signature Algorithm|Public Key Algorithm"
```

If the server supports the hybrid group, the brief output reports the negotiated group. If it does not, the handshake fails or falls back, depending on the client options.

---

### Example: Cryptographic Inventory Probe (Python)

A cryptographic inventory is the first migration step. This script reads the certificate presented by TLS endpoints and flags quantum-vulnerable public keys. Run it only against systems you are authorized to test, and prefer **gateways, servers, and brokers** over fragile field devices. Active probing can disrupt embedded TLS stacks, so schedule it in a maintenance window. Passive discovery from captured handshakes is safer for OT assets.

```python
import csv
import socket
import ssl
import sys

from cryptography import x509
from cryptography.hazmat.primitives.asymmetric import ec, ed448, ed25519, rsa

TARGETS = [("192.0.2.10", 443), ("192.0.2.11", 8883)]   # placeholder addresses

def classify(pub):
    if isinstance(pub, rsa.RSAPublicKey):
        return f"RSA-{pub.key_size}", "quantum-vulnerable"
    if isinstance(pub, ec.EllipticCurvePublicKey):
        return f"EC-{pub.curve.name}", "quantum-vulnerable"
    if isinstance(pub, (ed25519.Ed25519PublicKey, ed448.Ed448PublicKey)):
        return type(pub).__name__.replace("PublicKey", ""), "quantum-vulnerable"
    return type(pub).__name__, "review"

def probe(host, port, timeout=5.0):
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE          # inventory only: reading the certificate, not trusting it
    with socket.create_connection((host, port), timeout=timeout) as raw:
        with ctx.wrap_socket(raw, server_hostname=host) as tls:
            cert = x509.load_der_x509_certificate(tls.getpeercert(binary_form=True))
            key, status = classify(cert.public_key())
            return tls.version(), tls.cipher()[0], key, status

writer = csv.writer(sys.stdout)
writer.writerow(["host", "port", "tls", "cipher", "key", "status"])
for host, port in TARGETS:
    try:
        writer.writerow([host, port, *probe(host, port)])
    except (OSError, ssl.SSLError) as exc:
        writer.writerow([host, port, "error", str(exc), "", ""])
```

**Output**

The values below are illustrative.

```text
host,port,tls,cipher,key,status
192.0.2.10,443,TLSv1.3,TLS_AES_256_GCM_SHA384,RSA-2048,quantum-vulnerable
192.0.2.11,8883,TLSv1.2,ECDHE-RSA-AES256-GCM-SHA384,EC-secp256r1,quantum-vulnerable
```

Python's `ssl` module does not report which key-exchange group was negotiated. Use `openssl s_client` or passive capture analysis to see whether a hybrid group is in use.

---

### Firmware Signing and Root of Trust

Firmware authenticity is the highest-priority PQC use case in OT because of the trust-now-forge-later pattern. A device that boots only images signed by a classical key trusts that key for its entire life.

#### Design Considerations

| Topic | Guidance |
| --- | --- |
| **Immutable verifier** | A ROM or one-time-programmable bootloader that can verify only RSA/ECC signatures cannot be upgraded. New devices should ship with PQ-capable verification (LMS/XMSS or ML-DSA) or an updatable first-stage verifier. |
| **Algorithm choice** | LMS/HSS and XMSS (NIST SP 800-208) have small public keys (an LMS public key is 56 bytes) and cheap verification, which suits boot ROM. ML-DSA is stateless but has larger keys and signatures. |
| **Signing-state safety** | For stateful schemes, keep state inside an HSM with controlled backup procedures. Never restore state from an old backup, and never run two signers with the same key and index space. |
| **Dual signatures during transition** | Sign images with both a classical and a PQ signature. A policy decides whether devices require both, either, or only the PQ signature after a cutover date. |
| **Rollback protection** | Anti-rollback counters prevent installing older, vulnerable signed images. |
| **Trust-anchor update path** | Plan how a device receives a new root or verification key securely, without relying on a key that may later be forgeable. |
| **Image size and flash budget** | A 1.5 KB LMS signature or 3.3 KB ML-DSA signature is small relative to a firmware image but matters for bootloader headers and update packets. |
| **Re-certification** | Changing signed firmware or bootloader in a functional-safety-certified product can trigger re-evaluation (for example under IEC 61508) [Inference, depends on the certification scope]. |

#### Hybrid Signature Policy (Illustrative)

```yaml
firmware_signature_policy:
  image: plc-fw-4.2.1.bin
  signatures:
    - alg: ecdsa-p256-sha256        # legacy verifiers
      key_id: fw-root-2022
    - alg: lms-sha256-m32-h10       # PQ stateful, signing state held in HSM
      key_id: fw-root-pq-2026
  device_verification:
    phase_1_until: 2028-01-01
    require: any_of               # transition: accept either
    phase_2_from: 2028-01-01
    require: pq_signature         # cutover: PQ signature mandatory
  anti_rollback: true
```

The schema is invented for illustration. Real boot loaders encode these policies in vendor-specific image headers.

---

### PKI and Certificate Considerations

| Topic | Consideration |
| --- | --- |
| **Certificate size** | PQ certificates are several KB each, which raises handshake size, CRL/OCSP response size, and certificate storage needs on small devices. |
| **CA availability** | Few commercial CAs issue PQ certificates today. Private enterprise or plant CAs are the practical starting point for OT. |
| **Composite and dual certificates** | Transitional schemes combine classical and PQ keys or signatures in one certificate, or issue parallel certificates. The standards for composite signatures in X.509 are in progress at the IETF [Unverified for final status]. |
| **Chain depth** | Every extra certificate costs several KB in PQ. Flatten hierarchies where policy allows. |
| **HSM support** | Verify that HSMs and key-management systems support PQ algorithms and are validated under FIPS 140-3 where required. For FN-DSA, check how the HSM implements its floating-point signing. |
| **Lifetimes** | Short certificate lifetimes limit exposure but need reliable renewal automation. OT devices that are offline for long periods need long-lived or fallback credentials. |
| **Revocation** | CRLs grow with PQ signatures. Evaluate short-lived certificates or compact revocation mechanisms. |
| **Device identity at manufacture** | Long-lived IEEE 802.1AR DevIDs issued at manufacture are the hardest to replace. Prefer a PQ-capable initial identity or an enrollment path that can reissue operational certificates. |

---

### Migration Strategy

#### Prioritization

Rank each use of public-key cryptography by consequence and feasibility:

| Factor | Question |
| --- | --- |
| **Data and trust lifetime** | How long must confidentiality or authenticity hold? (the $X$ in the Mosca inequality) |
| **Exposure to capture** | Can an adversary record the traffic or obtain the artifact (WAN, wireless, remote access, vendor tunnels, firmware images)? |
| **Update feasibility** | Can the device or library be updated in the field, and at what cost and risk? |
| **Consequence of compromise** | Would failure affect safety, availability of critical infrastructure, or large fleets? |
| **Dependency position** | Is it a root of trust that many other systems rely on? |

Typical ordering [Inference, adjust per risk assessment]:

| Priority | Use case | Reasoning |
| --- | --- | --- |
| 1 | Remote and vendor access, site-to-site and WAN tunnels | Exposed to capture, usually software-updatable |
| 1 | PKI roots and firmware-signing keys | Trust anchors with long lifetimes and wide impact |
| 2 | Control-center links and historian replication to cloud | Long-lived data, moderate exposure |
| 2 | New device procurement | Fixing trust anchors before devices ship avoids later replacement |
| 3 | Intra-plant OPC UA, MQTT, CIP Security sessions | Lower exposure, but long certificate lifetimes |
| 3 | Non-upgradeable legacy devices | Wrap with gateways or replace at lifecycle end |

```mermaid
flowchart TD
    A[Asset or flow using public-key cryptography] --> B{"Must data or trust outlast the estimated CRQC date, X plus Y greater than Z?"}
    B -->|no| L[Low priority: track and reassess annually]
    B -->|yes| C{Can the device be updated in the field?}
    C -->|yes| D{Exposed to capture on WAN, wireless, or remote access?}
    C -->|no| E[Wrap with crypto gateway or plan replacement at lifecycle end]
    D -->|yes| F[Priority 1: deploy hybrid key exchange now]
    D -->|no| G[Priority 2: schedule with next firmware cycle]
    F --> H[Add PQ-capable trust anchors and signature verification]
    G --> H
    E --> H
```

#### Playbooks

| Playbook | Description | Best for |
| --- | --- | --- |
| **Gateway overlay** | Terminate PQ or hybrid tunnels at a gateway that fronts legacy devices | Brownfield sites, non-upgradeable assets |
| **Library and firmware update** | Upgrade TLS or SSH libraries and enable hybrid key exchange | Linux-based gateways, HMIs, servers, newer controllers |
| **Native PQ in new products** | Require PQ-capable hardware, crypto-agility, and PQ-ready boot ROM in procurement | New equipment, lifecycle refresh |
| **PKI modernization** | Stand up PQ-capable or hybrid CAs and HSMs, issue test certificates | Plant and enterprise PKI |
| **Firmware-signing migration** | Introduce dual signatures, then PQ-only verification | Product vendors and in-house firmware teams |
| **Symmetric interim measures** | Use 256-bit PSKs and AES-256 for constrained links where PQ handshakes are impractical | Radio, serial, satellite links |

#### Phased Roadmap

| Phase | Activities | Output |
| --- | --- | --- |
| **1. Govern** | Assign owners, align OT and IT security, set risk tolerance and safety constraints | Charter and migration policy |
| **2. Inventory** | Discover cryptographic usage across protocols, libraries, certificates, HSMs, and firmware signers | Cryptographic inventory, ideally exported as a CBOM (see below) |
| **3. Assess** | Apply the prioritization factors and the Mosca inequality per asset class | Ranked migration backlog |
| **4. Pilot** | Test hybrid tunnels, PQ certificates, and signing in a lab or digital twin | Measured handshake size, latency, and failure modes |
| **5. Deploy priority-1 items** | Hybrid VPNs and gateways, PKI and signing-key migration | Reduced harvest-now exposure |
| **6. Procure for PQ readiness** | Add PQC and crypto-agility requirements to RFPs and supplier contracts | PQ-ready new equipment |
| **7. Refresh and retire** | Replace non-upgradeable assets at lifecycle end, retire classical-only trust anchors | Complete transition |

---

### Crypto-Agility and CBOM

**Crypto-agility** is the ability to change algorithms, key sizes, and parameters without redesigning the system. In OT it needs to be designed in:

- Abstract cryptography behind an interface so algorithm identifiers are configuration, not hard-coded constants.
- Negotiate algorithms in protocols and log what was negotiated.
- Keep key and certificate formats extensible, with room for larger sizes.
- Reserve flash, RAM, and message-size headroom in new products.
- Support secure update of trust anchors and algorithm policy.
- Test fallback and downgrade behavior, and prevent downgrade attacks on the negotiation.

A **Cryptographic Bill of Materials (CBOM)** lists the cryptographic assets in a system: algorithms, keys, certificates, protocols, and libraries. CycloneDX includes a CBOM extension [verify the current specification version]. A CBOM complements a software bill of materials (SBOM) and makes the inventory machine-readable for audits and migration tracking. Illustrative fragment:

```json
{
  "bomFormat": "CycloneDX",
  "components": [
    {
      "type": "cryptographic-asset",
      "name": "site-gw-vpn-kex",
      "cryptoProperties": {
        "assetType": "algorithm",
        "algorithmProperties": {
          "primitive": "key-agree",
          "parameterSetIdentifier": "X25519+ML-KEM-768"
        }
      }
    }
  ]
}
```

The fragment is simplified. Consult the specification for required fields.

---

### Implementation Security

PQC algorithms are new, and implementation quality matters as much as the algorithm.

| Risk | Detail | Mitigation |
| --- | --- | --- |
| **Timing side channels** | Early lattice implementations contained secret-dependent timing behavior (for example the KyberSlash class of issues). | Use maintained, constant-time implementations and apply security updates. |
| **Power and fault attacks on embedded devices** | Field devices are physically accessible, so power analysis and fault injection are realistic for high-value targets. | Choose hardened implementations, hardware countermeasures, and secure elements where the threat model requires it. |
| **Randomness** | KEMs and signatures depend on high-quality random numbers. Embedded devices at first boot may have little entropy. | Use hardware TRNGs, health tests, and seeded DRBGs. |
| **Library maturity** | PQC code in embedded stacks, RTOSes, and PLC firmware is young. | Prefer validated or widely reviewed libraries, and pin versions. |
| **Validation** | Regulated environments may require FIPS 140-3 validated modules. | Check validation status for PQ algorithms in the specific module. |
| **Algorithm break risk** | A new PQ algorithm could be weakened by future cryptanalysis. One NIST round-4 candidate was broken during evaluation, and an earlier signature finalist (Rainbow) was broken by classical attack. | Use hybrids during transition, maintain crypto-agility, and track cryptanalysis. |
| **Downgrade attacks** | An attacker forces negotiation to a classical-only algorithm. | Enforce minimum policy at gateways, log negotiated algorithms, and alert on downgrades. |

---

### Operations, Safety, and Governance

- **Keep PQC out of real-time control loops.** Handshakes happen at session setup. Cyclic control traffic is symmetric or unencrypted and is not changed by PQC.
- **Test failure and recovery.** A device that cannot complete a larger handshake after a power cycle can fail to reconnect. Test cold starts, brownouts, and reconnection storms after network recovery, since many devices re-handshake at once.
- **Treat cryptographic changes as MOC items.** Changing libraries, certificates, or firmware in running control systems requires approval, testing, and rollback plans.
- **Preserve safety independence.** Do not make safety instrumented systems dependent on new crypto infrastructure. Keep their interfaces and change processes separate.
- **Handle certificate expiry deliberately.** Larger certificates and more complex PKI raise the chance of an expired credential breaking a link. Monitor expiry and automate renewal where possible.
- **Document the algorithm policy.** Record which algorithms are mandatory, permitted, deprecated, and prohibited per zone, and review it as standards change.
- **Include suppliers.** Ask vendors for PQC roadmaps, firmware-signing algorithms, support for crypto-agility, and update commitments for long-lived products.

---

### Standards and Regulatory Context

| Source | Relevance |
| --- | --- |
| **NIST FIPS 203, 204, 205** | Finalized PQC algorithms (August 2024) |
| **NIST FIPS 206 (FN-DSA)** | Draft, final expected late 2026 or early 2027 (as reported) |
| **NIST HQC** | Backup KEM, draft planned 2026 and final 2027 (as reported) |
| **NIST SP 800-208** | Stateful hash-based signatures (LMS, HSS, XMSS) |
| **NIST IR 8547** | Transition guidance, which proposed deprecating quantum-vulnerable algorithms by 2030 and disallowing them by 2035 in its draft form [verify current status] |
| **NSA CNSA 2.0** | Algorithm suite and transition milestones for national security systems, extending to about 2033 [verify] |
| **UK NCSC migration timeline** | Staged milestones through 2035 [verify] |
| **EU coordinated PQC roadmap** | Member-state transition milestones in the 2026 to 2035 window [verify] |
| **IEC 62443** | Industrial security framework with zones, conduits, and security levels. Cryptographic requirements are algorithm-agnostic. |
| **IEC 62351** | Power-system communication security, including TLS profiles and key management |
| **IETF** | TLS hybrid key exchange, IKEv2 multiple key exchanges (RFC 9370), PQ in X.509, CMS, and related drafts and RFCs. Check current status of each. |
| **NIS2 and sector regulations** | Cybersecurity obligations for essential entities that increasingly reference cryptographic risk management [Inference] |

IEC 62443 organizes industrial systems into zones (groups of assets with shared security needs) and conduits (controlled communication paths). PQC fits naturally into conduit protection, since conduits are where tunnels, gateways, and TLS terminate.

---

### Benefits and Challenges

| Benefits | Challenges |
| --- | --- |
| Removes the long-term exposure of recorded traffic and forgeable signatures | Larger keys, signatures, and handshakes strain slow links and small devices |
| Hybrids hedge against both quantum and algorithm-break risk | Many legacy devices cannot be updated, so gateways or replacement are needed |
| Gateway overlays protect brownfield sites without touching controllers | Immature PQC support in PLCs, RTOSes, and industrial protocol specifications |
| Early procurement requirements avoid future forced replacement | Thin PKI and HSM ecosystem for PQ certificates |
| Crypto-agility prepares for future algorithm changes | Operational complexity: dual algorithms, dual signatures, extra testing |
| Aligns with emerging regulatory timelines | Re-certification and MOC effort for firmware and bootloader changes |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating PQC as a drop-in library swap | Broken handshakes, fragmentation failures, exhausted flash or RAM | Pilot with real devices and middleboxes, budget for size growth |
| Ignoring firmware-signing and root keys | Forgeable trust anchors remain | Prioritize signing and PKI migration, add PQ-capable boot verification to new devices |
| Reusing state in LMS/XMSS signers | Catastrophic loss of signature security | HSM-managed state, strict backup and failover procedures |
| Replacing classical with PQ-only on day one | Loses hedge if the new algorithm is weakened | Use hybrids unless policy mandates PQ-only |
| Overlooking middleboxes | Large ClientHello or fragmented handshakes dropped by firewalls and inspection devices | Test every device on the path, update inspection engines |
| Assuming symmetric crypto must change | Wasted effort | Use AES-256 and keep symmetric data planes, focus on public-key use |
| No inventory | Unknown cryptography in firmware, third-party tools, and tunnels | Build a cryptographic inventory and CBOM first |
| Probing fragile OT devices actively | Device crashes or process disruption | Use passive discovery, probe gateways and servers in maintenance windows |
| Skipping downgrade protection | Attackers force classical-only sessions | Enforce policy at gateways, log and alert on algorithm negotiation |
| Waiting for a CRQC date | Migration starts too late for long-lived assets | Use the Mosca inequality with $X$ and $Y$ from OT lifecycles |
| Believing "PQC" fixes unauthenticated protocols | Plain Modbus and similar remain open | Add authentication and segmentation first, then PQ-capable crypto |

---

### Key Points

- Quantum computers threaten public-key cryptography (RSA, DH, ECC) through Shor's algorithm, while symmetric cryptography needs only larger keys (AES-256) and hashes with 256-bit or longer outputs.
- Industrial systems face harvest-now-decrypt-later risk on captured links and trust-now-forge-later risk on long-lived firmware-signing keys, certificates, and roots of trust.
- NIST has finalized ML-KEM (FIPS 203), ML-DSA (FIPS 204), and SLH-DSA (FIPS 205). FN-DSA (FIPS 206) and the HQC backup KEM are still being standardized, so verify current status.
- PQC mainly increases handshake and certificate size. On plant Ethernet the cost is small, but on slow radio or serial links a full PQ-authenticated handshake can take seconds to tens of seconds.
- Hybrid key exchange (X25519 plus ML-KEM-768) is the common transition pattern, and gateways let legacy devices benefit without modification.
- Firmware signing, PKI roots, and device identity are the highest-priority migration targets. Stateful hash-based signatures (LMS, XMSS) need strict state management.
- Build a cryptographic inventory and CBOM first, rank assets with data lifetime, exposure, and update feasibility, and apply the Mosca inequality.
- Design crypto-agility into new products and procurement requirements, keep safety systems independent, and treat cryptographic changes as MOC items.

### Conclusion

Post-quantum migration in industrial systems is a long-horizon program driven by asset lifetimes, not by the date a quantum computer appears. The most effective early actions are discovering where public-key cryptography is used, protecting exposed links with hybrid tunnels and gateways, and fixing long-lived trust anchors, namely firmware-signing keys, PKI roots, and device identities, before more devices ship with classical-only verification. Symmetric data planes and real-time control traffic largely stay as they are, so the main engineering effort falls on key establishment, authentication, certificates, and operations. Standards, HSM and PKI support, and industrial protocol profiles are still evolving, so teams should confirm current specifications, pilot with realistic constraints, and build crypto-agility so the next algorithm change is routine and not a replacement program.

**References**

- [FN-DSA and FIPS 206 status overview (Encryption Consulting)](https://www.encryptionconsulting.com/education-center/fn-dsa-fips-206/)
- [NIST selects HQC as a backup post-quantum algorithm (CyberInsider)](https://cyberinsider.com/nist-selects-hqc-as-a-backup-post-quantum-encryption-algorithm/)
- [Evaluating Cryptographic Vulnerabilities Created by Quantum Computing in Industrial Control Systems (RAND)](https://www.rand.org/pubs/research_reports/RRA2427-1.html)
- [On the Transition to Post-Quantum Cryptography in the Industrial Internet of Things (TU Darmstadt)](https://tuprints.ulb.tu-darmstadt.de/id/eprint/21368)
- [Exploring Gateway Architectures for Quantum-Safe Industrial Networks (Automation.com)](https://www.automation.com/article/exploring-gateway-architectures-quantum-safe-industrial-networks)
- [Post-quantum migration in enterprise IT (Cloudmagazin)](https://www.cloudmagazin.com/en/2026/04/14/post-quantum-migration-in-dach-enterprise-it-which-crypto/)

### Related Topics

- Zero trust architecture and cryptographic identity for OT
- IEC 62443 cryptographic requirements and security levels
- OPC UA security policies and certificate management
- IEC 62351 security for power-system communication
- CIP Security and Modbus/TCP Security profiles
- Secure boot, measured boot, and hardware roots of trust in controllers
- Stateful hash-based signatures (LMS, XMSS) and HSM state management
- Hybrid and composite certificates in X.509 PKI
- IPsec IKEv2 multiple key exchanges and PQ VPN gateways
- MACsec key distribution and PQ-ready authentication
- Cryptographic bills of materials (CBOM) and software supply chain security
- Side-channel and fault-injection resistance for embedded PQC
- Quantum key distribution versus PQC for critical infrastructure