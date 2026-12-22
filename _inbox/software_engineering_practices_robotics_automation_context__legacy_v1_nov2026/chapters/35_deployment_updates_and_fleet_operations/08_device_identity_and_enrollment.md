## Device Identity and Enrollment


**Device identity** is the cryptographically verifiable answer to the question "which machine is this?", and **enrollment** is the controlled process by which a robot or automation device first acquires that identity and is admitted to a managed fleet. Every later fleet capability depends on them: software updates, remote commands, telemetry ingestion, and audit trails are only as trustworthy as the identity behind each connection.

In a robotics fleet, the **control plane** (cloud or on-premises services holding inventory, policy, and desired state) must decide whether to trust each **edge agent** (the daemon on the robot that applies updates and reports status). Identity and enrollment let the control plane make that decision without trusting the network, the site, or the person plugging the robot in.

This reference covers the concepts, hardware roots of trust, PKI design, enrollment models and protocols, attestation, credential lifecycle, robot-specific concerns, platform mappings, and working examples. Product features and standards evolve, so verify specifics against current documentation before making design or procurement decisions.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Identity | A unique, stable name for a device, bound to a secret or key that only that device can use |
| Authentication | Proving the device controls the key bound to its claimed identity |
| Authorization | Deciding what an authenticated identity may do (topics, APIs, commands) |
| Enrollment | The first-time process that issues a device a credential and registers it in the fleet |
| Provisioning | The broader act of preparing a device for service. It includes identity, configuration, and software, and the term is often used interchangeably with enrollment |
| Onboarding | The user-facing workflow that wraps enrollment (scan a QR code, approve a device) |
| Trust anchor | A public key or certificate that a verifier trusts without further proof, such as a root CA certificate |
| Certificate Authority (CA) | A service that signs certificates binding identities to public keys |
| Root of trust | A hardware or immutable-software component that is trusted by construction, such as a TPM, a secure element, or boot ROM |
| Attestation | Evidence, signed by a hardware-protected key, about what a device is or what software it booted |
| IDevID | Initial Device Identifier: a manufacturer-installed identity, defined by IEEE 802.1AR, typically long-lived |
| LDevID | Locally significant Device Identifier: an identity issued by the device's owner or operator, typically short-lived (also from IEEE 802.1AR) |
| Proof of possession (PoP) | Evidence that the requester holds the private key matching a public key it submits for certification |
| TOFU | Trust on first use: accepting whatever identity or key is presented on first contact |

**Authentication versus authorization.** A valid certificate proves *who* connected. It does not decide *what* that identity may do. Fleet designs that stop at authentication let any enrolled robot read any other robot's commands.

### Threat Model

Enrollment is the single moment when a device holds no fleet credential, so it is the point where an attacker has the most leverage. A useful threat model lists what can go wrong at each stage.

| Threat | Description | Primary mitigations |
| --- | --- | --- |
| Rogue device enrollment | An unauthorized machine joins the fleet and receives commands or data | Pre-registration allow-lists, approval workflows, attestation |
| Device impersonation | An attacker presents another robot's identity | Per-device keys, hardware-bound private keys, mutual TLS |
| Credential extraction | Keys are copied from storage, firmware images, or debug ports | TPM or secure element, locked debug interfaces, no secrets in images |
| Identity cloning | A disk image or key is copied to many devices | Generate keys on first boot on the device, never in a golden image, and detect duplicate connections |
| Bootstrap credential leakage | A shared claim credential escapes | Narrow scope, short validity, rate limits, revocation |
| Man-in-the-middle at enrollment | Attacker intercepts the first connection | Pinned trust anchors baked into the device image, no TOFU |
| Token theft or guessing | Enrollment tokens are stolen or brute-forced | High entropy, single use, short TTL, binding to a specific device |
| Supply chain tampering | Devices are altered before delivery | Secure boot, measured boot, attestation, factory identity injection |
| Stale or orphaned identity | Decommissioned robots keep valid credentials | Short certificate lifetimes, revocation, lifecycle audits |
| CA compromise | The signing key is stolen | Offline root, HSM-protected issuing keys, dual control, name constraints |
| Clock manipulation | Wrong time breaks certificate validation or extends replay windows | Secure time sync, validity skew margins |

### Identity Credential Types

| Credential | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Shared API key or password | One secret used by many devices | Trivial to implement | One leak compromises everything, no per-device revocation |
| Per-device symmetric key (PSK) | Unique secret per device, known to both sides | Works on very constrained hardware | The server must store the secret, so server compromise exposes all devices |
| X.509 certificate with private key | Device holds a private key and a CA-signed certificate | Server stores only public data, supports mutual TLS and standard tooling | Needs PKI operations and lifecycle management |
| Raw public key | Server stores the device's public key directly | Simple, no CA needed | Weak scaling and rotation story |
| Bearer token or JWT | Signed, time-limited assertion | Easy to carry over HTTP | Bearer tokens can be replayed unless bound to a key or a TLS session |
| Certificate-bound tokens | Access tokens tied to the client certificate (for example, OAuth 2.0 mutual-TLS client authentication, RFC 8705) | Stolen token is useless without the key | Requires an authorization server |
| Workload identity (SPIFFE SVID) | Short-lived X.509 or JWT identities issued after attestation | Automatic rotation, platform-neutral naming | Requires running an identity issuer and node attestors |

**Recommendation.** Per-device X.509 certificates with private keys held in hardware are the most common baseline for robot fleets, because they scale, support mutual TLS, and avoid server-side secret storage. Use symmetric keys only where hardware or protocol constraints force it.

### Hardware Roots of Trust

A software-stored private key can be copied. A **hardware-protected, non-exportable key** can be used by the device but never read out, so stealing the robot's disk does not steal its identity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Device Identity Trust Chain (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Device Identity Trust Chain (svg_diagram)</text>
<rect x="270" y="45" width="220" height="50" rx="6" fill="#fdecea" stroke="#c0392b" />
<text x="380" y="67" text-anchor="middle" font-weight="bold" fill="#111111">Offline Root CA</text>
<text x="380" y="84" text-anchor="middle" font-size="11" fill="#555555">air-gapped, HSM-protected</text>
<rect x="60" y="125" width="230" height="55" rx="6" fill="#eef4ff" stroke="#3b6fd4" />
<text x="175" y="148" text-anchor="middle" font-weight="bold" fill="#111111">Manufacturing Intermediate CA</text>
<text x="175" y="166" text-anchor="middle" font-size="11" fill="#555555">issues IDevID</text>
<rect x="470" y="125" width="230" height="55" rx="6" fill="#eef4ff" stroke="#3b6fd4" />
<text x="585" y="148" text-anchor="middle" font-weight="bold" fill="#111111">Fleet Operations Intermediate CA</text>
<text x="585" y="166" text-anchor="middle" font-size="11" fill="#555555">issues LDevID (online, HSM-backed)</text>
<line x1="330" y1="95" x2="175" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="430" y1="95" x2="585" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arrow2)" />
<rect x="60" y="225" width="230" height="50" rx="6" fill="#fff6e5" stroke="#d48b1f" />
<text x="175" y="248" text-anchor="middle" font-weight="bold" fill="#111111">IDevID certificate</text>
<text x="175" y="265" text-anchor="middle" font-size="11" fill="#555555">factory identity, long-lived</text>
<rect x="470" y="225" width="230" height="50" rx="6" fill="#eefaf0" stroke="#2f9e44" />
<text x="585" y="248" text-anchor="middle" font-weight="bold" fill="#111111">LDevID (fleet) certificate</text>
<text x="585" y="265" text-anchor="middle" font-size="11" fill="#555555">short-lived, auto-renewed</text>
<line x1="175" y1="180" x2="175" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="585" y1="180" x2="585" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="290" y1="250" x2="470" y2="250" stroke="#444444" stroke-width="2" marker-end="url(#arrow2)" />
<text x="380" y="242" text-anchor="middle" font-size="11" fill="#111111">authenticates enrollment</text>
<line x1="175" y1="275" x2="175" y2="310" stroke="#444444" stroke-width="2" marker-end="url(#arrow2)" />
<line x1="585" y1="275" x2="585" y2="310" stroke="#444444" stroke-width="2" marker-end="url(#arrow2)" />
<text x="185" y="297" font-size="11" fill="#111111">bound to key</text>
<text x="595" y="297" font-size="11" fill="#111111">bound to key</text>
<rect x="60" y="310" width="640" height="70" rx="8" fill="#f3f0ff" stroke="#6c4fc7" />
<text x="380" y="332" text-anchor="middle" font-weight="bold" fill="#111111">Device Hardware Root of Trust (TPM 2.0 or secure element)</text>
<text x="380" y="352" text-anchor="middle" fill="#111111">Non-exportable private keys | Endorsement and attestation keys</text>
<text x="380" y="368" text-anchor="middle" fill="#111111">Secure boot and measured boot</text>
<text x="380" y="405" text-anchor="middle" font-size="11" fill="#555555">Verifiers (broker, registry) trust the CA chain, validate the certificate,</text>
<text x="380" y="421" text-anchor="middle" font-size="11" fill="#555555">check its status, and map the identity to authorization policy.</text>
</svg>

#### TPM 2.0

A **Trusted Platform Module** is a small security chip (or firmware equivalent) that stores keys, performs cryptographic operations, and records boot measurements. Features relevant to identity:

- **Hierarchies**: Platform, Storage (owner), Endorsement, and Null, each with its own seed and authorization.
- **Endorsement Key (EK)**: A manufacturer-provisioned, decryption-capable key unique to the TPM. The TPM vendor typically issues an **EK certificate** for it, which lets a verifier confirm the key lives in a genuine TPM.
- **Attestation Key (AK)**: A restricted signing key used to sign attestation quotes. It is created by the owner and then proven to share a TPM with the EK through **credential activation**.
- **Storage keys**: Keys created under the storage hierarchy that are wrapped by the TPM and usable only on that chip, with attributes such as `fixedtpm` and `fixedparent` preventing export.
- **Platform Configuration Registers (PCRs)**: Registers extended with hashes of boot components, so they record *what* booted. They cannot be set directly, only extended.

#### Secure Elements and Other Roots

| Root | Typical use | Notes |
| --- | --- | --- |
| Discrete TPM 2.0 | Linux-class robot computers | Standard APIs (TSS2, PKCS#11 wrappers, OpenSSL providers) |
| Firmware TPM (fTPM) | SoCs without a discrete chip | Runs in a trusted execution environment, so its isolation differs from a discrete chip |
| Secure element (for example, I2C crypto chips) | Microcontroller-based devices and sensors | Stores ECC keys and sometimes certificates, usually factory-provisioned |
| Trusted Execution Environment (TrustZone, OP-TEE) | Application processors | Keys held in a secure world, accessible through a trusted application |
| HSM or smartcard | Gateways, high-value controllers | Strong isolation, higher cost |
| PUF or fuse-based unique secret | Chips with hardware-unique keys | Often the basis for DICE-style derivation |
| Software key file | Development and low-assurance use | Extractable by anyone with filesystem access, so limit to non-production |

**DICE.** The Trusted Computing Group's **Device Identifier Composition Engine** is a layered scheme for devices without a TPM. A **Unique Device Secret (UDS)** is combined with a measurement of the next boot layer to derive a **Compound Device Identifier (CDI)**, from which each layer derives its own keys. Changing the measured software changes the derived identity, so a tampered layer cannot reproduce the original keys.

**Secure boot dependency.** A hardware-protected key does not help if an attacker can boot modified software that *uses* the key. Pair hardware keys with secure boot (signature verification of each boot stage) and, where feasible, restrict key use to a measured, expected software state through TPM policies. Also disable or lock debug interfaces such as JTAG and unauthenticated serial consoles on production units.

### PKI Design for Device Identity

#### Hierarchy

A common layered design:

1. **Offline root CA**: Used rarely, only to sign intermediate CA certificates. Kept air-gapped, with its key in an HSM and access under dual control.
2. **Intermediate CAs**: One per purpose, such as manufacturing (issues IDevIDs), fleet operations (issues short-lived operational certificates), and possibly one per product line or tenant. Compromise of one intermediate is contained and revocable without replacing the root.
3. **Leaf device certificates**: Issued to individual robots.

**Name constraints** and **path-length constraints** on intermediates limit the damage of a compromised issuing CA, because a subordinate CA restricted to a namespace cannot mint certificates outside it.

#### Device Certificate Profile

| Field | Recommendation | Rationale |
| --- | --- | --- |
| Subject | Organization plus a CN set to the immutable device ID | Stable machine-readable identity |
| Subject Alternative Name | URI such as `urn:robot:<fleet>:<device-id>` or a SPIFFE ID | Standard place for identity, preferred over CN for matching |
| Public key | ECDSA P-256 (Ed25519 only where the full TLS and hardware stack supports it) | Small keys, fast, widely supported in TPMs and secure elements |
| Signature algorithm | ECDSA with SHA-256 | Broad interoperability |
| Serial number | Unique and unpredictable (at least 64 random bits is a common practice) | Prevents collisions and certain prediction attacks |
| basicConstraints | `CA:FALSE`, critical | Device certificates must not act as CAs |
| keyUsage | `digitalSignature`, critical | Minimal capabilities |
| extendedKeyUsage | `clientAuth` | Restricts the certificate to client authentication |
| Validity | Weeks to months for operational certificates | Limits exposure, reduces reliance on revocation |
| notBefore | Backdated by a few minutes | Tolerates clock skew between issuer and device |
| Authority and Subject Key Identifiers | Present | Efficient chain building |
| CRL Distribution Point and AIA | Optional | Useful where devices have reliable connectivity to check status |

IEEE 802.1AR IDevIDs may use a "no well-defined expiration" notAfter value (`99991231235959Z`), since they are intended to last the device's life. Operational LDevIDs should instead be short-lived and rotated.

#### Example: Issuing a Device Certificate with OpenSSL

This is a development-grade illustration. Production CAs should keep issuing keys in an HSM and run through a hardened issuance service.

**Example**

```bash
# --- Device side: generate a key and a certificate signing request ---
openssl ecparam -name prime256v1 -genkey -noout -out device.key
openssl req -new -key device.key \
  -subj "/O=ExampleRobotics/CN=amr-0042" \
  -out device.csr

# --- CA side: the extensions come from the CA, not the CSR ---
cat > device.ext \<\<'EOF'
basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature
extendedKeyUsage=clientAuth
subjectAltName=URI:urn:robot:warehouse-a:amr-0042
subjectKeyIdentifier=hash
authorityKeyIdentifier=keyid
EOF

openssl x509 -req -in device.csr \
  -CA fleet-intermediate.crt -CAkey fleet-intermediate.key -CAcreateserial \
  -days 30 -sha256 -extfile device.ext -out device.crt

# --- Verify the chain and inspect the result ---
openssl verify -CAfile root.crt -untrusted fleet-intermediate.crt device.crt
openssl x509 -in device.crt -noout -subject -issuer -dates -ext subjectAltName
```

The CA applies its own extensions and subject policy because a CSR is only a *request*. Anything the requester writes into it (names, key usage, CA flags) is untrusted input.

#### Example: Hardware-Resident Key with a TPM

The tpm2-tools options and the OpenSSL provider syntax vary across versions, so verify against the installed release.

```bash
# Create a primary key in the owner hierarchy, then a non-duplicable signing key under it
tpm2_createprimary -C o -G ecc -c primary.ctx
tpm2_create -C primary.ctx -G ecc256:ecdsa-sha256 \
  -a "sign|fixedtpm|fixedparent|sensitivedataorigin|userwithauth" \
  -u dev.pub -r dev.priv
tpm2_load -C primary.ctx -u dev.pub -r dev.priv -c dev.ctx

# Persist the key at an owner-range handle so it survives reboots
tpm2_evictcontrol -C o -c dev.ctx 0x81000100

# Create a CSR using the TPM-resident key through the tpm2-openssl provider
openssl req -new -provider tpm2 -provider default \
  -key handle:0x81000100 -subj "/O=ExampleRobotics/CN=amr-0042" -out device.csr
```

The attributes `fixedtpm` and `fixedparent` prevent the key from being duplicated to another TPM, and `sensitivedataorigin` means the TPM generated the private material itself.

### Naming and Identifiers

- **Use an immutable, opaque device ID** (a UUID, ULID, or similar) as the identity in certificates. Human-friendly names (asset tags, site names, robot nicknames) belong in the registry as mutable attributes.
- **Keep mutable facts out of the certificate.** Site, tenant, owner, and group membership change over a robot's life. Encoding them in the certificate forces re-issuance and creates stale claims.
- **Never put personal data in identifiers.**
- **Bind identity to the registry.** The certificate proves a key and an ID. The registry decides whether that ID is active, which tenant owns it, and what it may do.
- **Optional SPIFFE-style IDs** give a uniform naming scheme: `spiffe://example.com/fleet/warehouse-a/robot/amr-0042`.

**Uniqueness of random identifiers.** A random 122-bit identifier (as in a version 4 UUID) makes accidental collisions negligible. By the birthday approximation, with $M = 2^{122} \approx 5.3 \times 10^{36}$ possible values and $n$ devices:

$$p_{collision} \approx \frac{n^2}{2M}$$

For $n = 10^6$ devices, $p \approx 9.4 \times 10^{-26}$. The practical risk is therefore not statistical collision but **weak random number generation on first boot** (low entropy on embedded systems), which can make "random" values predictable. Prefer a hardware true random number generator and ensure the entropy pool is seeded before generating keys or IDs.

### Enrollment Models

| Model | How it works | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Factory pre-provisioning | Unique key and certificate injected at manufacture (IDevID) | Strongest starting identity, no shared secrets in the field | Requires factory integration and secure CA connectivity at the factory |
| Claim-based (bootstrap) provisioning | Devices ship with a low-privilege shared claim credential and exchange it for a unique identity | Simple factory process | The claim credential is a shared secret, so scope it narrowly, rate-limit it, and make it revocable |
| Token-based zero-touch | An operator supplies a short-lived, single-use token (QR code, app, console) | Good for field deployment, no shared secret on the device | Token handling and delivery need care |
| Just-in-time registration | Devices with CA-signed certificates are auto-registered at first connect | Scales well | Requires strong control of who can obtain device certificates |
| Attestation-based enrollment | The device proves hardware identity (for example, a TPM endorsement key and quote) | Strong binding to genuine hardware | Needs a trust database of EK certificates or hardware vendor CAs |
| Ownership-voucher onboarding | A cryptographic chain of ownership from manufacturer to owner authorizes onboarding | Handles supply chain and resale, no pre-shared secrets | More complex infrastructure (FIDO Device Onboard, BRSKI) |
| Manual or approval-queue enrollment | A device announces itself and an administrator approves it | Simple, auditable | Does not scale without automation, and approval fatigue is a risk |

Real deployments often combine models, for example factory IDevID plus attestation to authenticate an automated enrollment that issues a short-lived LDevID.

#### Enrollment Protocols and Frameworks

| Protocol or framework | Purpose | Key characteristics |
| --- | --- | --- |
| EST (RFC 7030) | Certificate enrollment over HTTPS | Endpoints under `/.well-known/est/` for CA certificates, enrollment, re-enrollment, and CSR attributes. Clients can authenticate with an existing certificate (such as an IDevID) or credentials |
| SCEP (RFC 8894) | Older certificate enrollment protocol | Widely deployed in network and device management, weaker security properties than EST |
| CMP (RFC 4210, updated by RFC 9810) | Full-featured certificate management | Rich lifecycle operations, used in industrial and telecom PKI |
| ACME (RFC 8555) | Automated certificate issuance | Designed for web servers, with extensions for device attestation under development [Unverified: check current IETF status] |
| BRSKI (RFC 8995) | Secure zero-touch bootstrapping | Uses a manufacturer-signed *voucher* via a MASA (Manufacturer Authorized Signing Authority) and a local registrar |
| FIDO Device Onboard (FDO) | Late-binding onboarding | Ownership vouchers, a rendezvous server, and protocols that let a device discover its owner without prior configuration |
| LwM2M Bootstrap | Credential and configuration bootstrap for constrained devices | Bootstrap server provisions the device with server credentials |
| RFC 8628 device authorization grant | A human approves a headless device through another screen | Useful for linking a robot to a user account or tenant, but it authenticates the *approval*, not the hardware |
| SPIFFE/SPIRE | Workload and node identity | Node attestors prove a node's identity and then issue short-lived identities to workloads |

### The Bootstrap Trust Problem

At enrollment time, neither side has a credential for the other. Two directions of trust must be solved separately:

1. **Does the device trust the server?** The device must be able to authenticate the enrollment service *without* a prior relationship. Embed the **trust anchor** (a CA certificate or public key hash) in the signed device image or in tamper-resistant storage, and verify the server against it. Do not accept whatever certificate the network presents, because that is TOFU and permits man-in-the-middle attacks at the most vulnerable moment.
2. **Does the server trust the device?** The server needs evidence the requester is a genuine, expected robot. Evidence ranges from weak to strong:

| Evidence | Strength | Comment |
| --- | --- | --- |
| Shared claim credential | Weak | Any device with the credential (or a copy) qualifies |
| Single-use token tied to a specific device ID | Moderate | Strong if the token is delivered out of band and expires quickly |
| IDevID certificate chaining to the manufacturer CA | Strong | Requires the device keys to be protected in hardware |
| TPM EK certificate plus credential activation | Strong | Proves the request originates from a genuine TPM that holds the attestation key |
| Attestation quote of boot measurements | Strongest | Also proves what software booted, at the cost of maintaining expected measurements |

Whatever the evidence, **bind it to the key being certified**. The enrollment request must prove that the entity presenting the token or attestation also holds the private key in the CSR. Otherwise an attacker can replay a valid token with their own key.

### Reference Enrollment Flow

The following sequence shows a pre-registered, hardware-key, token-or-attestation-authenticated enrollment.

```mermaid
sequenceDiagram
    autonumber
    participant Op as Operator
    participant Reg as Registry
    participant Dev as Edge Agent
    participant HW as TPM or Secure Element
    participant Enr as Enrollment Service
    participant CA as Issuing CA
    participant Brk as Broker
    Op-\>\>Reg: Pre-register device with serial and hardware identifiers
    Dev->>HW: Generate non-exportable key pair
    HW-->>Dev: Public key only
    Dev->>Enr: TLS connect, verify server against pinned trust anchor
    Enr-->>Dev: Fresh nonce
    Dev->>HW: Sign nonce, build CSR, optionally produce attestation quote
    Dev->>Enr: Enrollment request with bootstrap evidence, CSR, and signed nonce
    Enr->>Reg: Match request against pre-registered record
    Reg-->>Enr: Approved with identity attributes and policy
    Enr->>CA: Request certificate with server-assigned subject and SAN
    CA-->>Enr: Signed certificate
    Enr->>Reg: Record certificate fingerprint and set state Provisioned
    Enr-->>Dev: Certificate and trust bundle
    Dev->>Brk: Connect with mutual TLS using the new certificate
    Brk->>Reg: Confirm identity is registered and active
    Reg-->>Brk: Active
    Brk-->>Dev: Session established, state becomes Active
```

**Design rules**

- **Server-assigned names.** The enrollment service sets the subject and SAN from its own registry record, never from the CSR.
- **Idempotent retries.** A robot can lose power or connectivity mid-enrollment. Repeating the request with the same evidence should either return the same certificate or fail cleanly, without creating duplicate identities.
- **Single-use evidence.** Tokens and nonces are consumed on first use.
- **Everything audited.** Log who pre-registered the device, which evidence was presented, which certificate was issued, and when.

### Attestation-Based Enrollment

**Remote attestation** lets a verifier gain confidence about a device's hardware and software state. The IETF RATS architecture (RFC 9334) formalizes the roles: an **attester** (the device) produces **evidence**, a **verifier** appraises it, and a **relying party** (here, the enrollment service) acts on the result.

For TPM-based enrollment, two properties must be shown:

1. **The attestation key lives in a genuine TPM.** The verifier checks the EK certificate against the TPM manufacturer's published CA certificates, then runs **credential activation**: it encrypts a secret to the EK so that only a TPM holding both that EK and the named AK can recover it. Returning the secret proves the AK and EK share one TPM.
2. **The device is in an acceptable state.** The device signs a **quote** over selected PCRs and a verifier-chosen nonce. The verifier checks the signature, the nonce (freshness), and the PCR values or the replayed boot event log against expected values.

**Example: Credential activation and quote with tpm2-tools** (verify flags against the installed version):

```bash
# --- Device: create EK and AK, export public parts ---
tpm2_createek -c ek.ctx -G rsa -u ek.pub
tpm2_createak -C ek.ctx -c ak.ctx -G rsa -g sha256 -s rsassa -u ak.pub -n ak.name

# --- Server: wrap a random secret so only the matching TPM can recover it ---
openssl rand -out secret.bin 32
tpm2_makecredential -e ek.pub -s secret.bin -n ak.name -o cred.blob

# --- Device: prove EK and AK coexist by recovering the secret ---
tpm2_startauthsession --policy-session -S session.ctx
tpm2_policysecret -S session.ctx -c e
tpm2_activatecredential -c ak.ctx -C ek.ctx -i cred.blob -o secret.out -P "session:session.ctx"
tpm2_flushcontext session.ctx

# --- Device: quote selected PCRs, bound to a server nonce ---
tpm2_quote -c ak.ctx -l sha256:0,1,2,3,4,5,7 -q "$NONCE_HEX" \
  -m quote.msg -s quote.sig -o pcr.bin

# --- Server: verify signature and nonce, then compare PCRs to policy ---
tpm2_checkquote -u ak.pub -m quote.msg -s quote.sig -f pcr.bin -g sha256 -q "$NONCE_HEX"
```

**PCR conventions** (platform dependent): PCRs 0 to 7 generally cover firmware, configuration, boot manager, and Secure Boot state (PCR 7 reflects Secure Boot policy), and Linux's Integrity Measurement Architecture commonly extends PCR 10. Exact assignments depend on firmware and OS, so verify them for your platform.

**Operational challenge.** Expected PCR values change with every firmware or OS update. Maintain an **allow-list of acceptable measurements per release**, or verify the replayed event log against policy, instead of hard-coding a single value. Overly strict policies cause false rejections after routine updates.

**DICE-based attestation** follows the same pattern for devices without a TPM: the verifier checks a certificate chain whose layers embed measurements of the running firmware.

### Enrollment Token and Pairing Code Security

Short, human-typed codes are convenient but guessable. The risk can be estimated directly.

For a uniformly random code space of size $S$, with $k$ valid codes outstanding simultaneously and an attacker making $a$ total guesses, the success probability is approximately:

$$P_{success} \approx \frac{k \cdot a}{S}$$

**Worked example.** An 8-digit decimal code gives $S = 10^8$. If the service allows 100 guesses per minute across all sources, a 15-minute window permits $a = 1500$ guesses. With $k = 50$ valid codes outstanding:

$$P_{success} \approx \frac{50 \times 1500}{10^8} = 7.5 \times 10^{-4}$$

That is roughly a 1 in 1300 chance of compromising *some* pending enrollment. Lowering $k$ (bind each code to one expected device), shortening the window, lowering the rate limit, or lengthening the code all reduce the risk. A 256-bit random token ($S = 2^{256}$) is effectively unguessable, so use full-entropy tokens whenever a machine, not a human, transports the value (for example, a QR code).

**Token handling rules**

- Generate with a cryptographically secure random number generator.
- Store only a hash of the token server-side.
- Make tokens single-use, short-lived (minutes), and scoped to a specific device ID, fleet, or group.
- Rate-limit failed attempts per source and globally, and alert on spikes.
- Never log tokens.

### Field Onboarding Channels

| Channel | Typical use | Security notes |
| --- | --- | --- |
| QR code or printed label | Token or device ID scanned by an operator app | Treat printed secrets as sensitive. A printed device ID is fine, a printed long-lived secret is not |
| Mobile app via Bluetooth Low Energy | Pairing and Wi-Fi credential transfer | Use authenticated pairing, avoid unauthenticated characteristics |
| Temporary access point or captive portal | Network setup on a headless robot | Disable after setup, protect with a per-device passphrase |
| NFC or USB provisioning | Secure local credential or manifest transfer | Physical proximity is an authentication factor, not a guarantee |
| Pre-staged configuration at a depot | Bulk enrollment before shipping to a site | Controlled environment, but ensure staged secrets do not outlive the staging |
| Local registration gateway at a site | Sites with restricted connectivity | Acts as a local registration authority forwarding to the central CA |

### Cloud and Open-Source Platform Mapping

Names and capabilities change, so verify against current vendor documentation.

| Platform | Enrollment and identity approach (summary) |
| --- | --- |
| AWS IoT Core | Per-device X.509 certificates attached to a "thing" and an IoT policy. Fleet provisioning supports *provisioning by claim* (claim certificate exchanged for a unique one using a provisioning template), *by trusted user*, and just-in-time provisioning or registration for CA-signed certificates |
| Azure IoT Hub with Device Provisioning Service | Enrollment *groups* and *individual enrollments* using X.509 certificates, TPM attestation, or symmetric keys. Group enrollment with a registered CA requires proof of possession of the CA key |
| Mender | Devices generate a key pair and present it with identity attributes. Administrators accept devices, or preauthorize them in advance |
| Eclipse hawkBit | Device-facing API authentication through per-target or gateway security tokens |
| balena | Provisioning keys used for registration, and per-device API keys afterward |
| SPIFFE/SPIRE | Node attestation (for example `join_token`, `x509pop`, cloud-specific attestors, and TPM-based attestors where available) followed by issuance of short-lived X.509 or JWT identities |
| Google Cloud IoT Core | Retired in 2023, a reminder to keep identity formats and enrollment logic portable |

**AWS IoT fleet provisioning topics** [Unverified: confirm current topic names]: the client publishes to topics under `$aws/certificates/create/json` or `$aws/certificates/create-from-csr/json` to obtain a certificate, then to `$aws/provisioning-templates/<templateName>/provision/json` to register the thing.

### Authentication and Authorization After Enrollment

#### Mutual TLS

After enrollment, every connection to the platform should use **mutual TLS (mTLS)**: the server proves its identity with its certificate, and the device proves its identity with its client certificate and a handshake signature made with its private key. In TLS 1.3 the client certificate is transmitted encrypted, which avoids exposing device identity to passive observers.

#### Mapping Identity to Authorization

Authentication yields an identity string. A policy layer must translate it into permissions scoped to *that* device only.

**Example: Mosquitto broker using the certificate common name as the username**

```text
# mosquitto.conf
listener 8883
cafile /etc/mosquitto/certs/ca-chain.pem
certfile /etc/mosquitto/certs/broker.crt
keyfile /etc/mosquitto/certs/broker.key
tls_version tlsv1.3
require_certificate true
use_identity_as_username true
allow_anonymous false
acl_file /etc/mosquitto/acl
```

```text
# /etc/mosquitto/acl  (%u expands to the authenticated username)
pattern write fleet/%u/telemetry/#
pattern write fleet/%u/reported
pattern write fleet/%u/status
pattern read  fleet/%u/desired
pattern read  fleet/%u/commands/#
```

This grants each robot publish rights only on its own telemetry and state topics and read rights only on its own desired state and commands. A compromised robot cannot read or write another robot's topics.

**Example: AWS IoT policy using policy variables**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "iot:Connect",
      "Resource": "arn:aws:iot:REGION:ACCOUNT:client/${iot:Connection.Thing.ThingName}"
    },
    {
      "Effect": "Allow",
      "Action": ["iot:Publish", "iot:Receive"],
      "Resource": "arn:aws:iot:REGION:ACCOUNT:topic/fleet/${iot:Connection.Thing.ThingName}/*"
    },
    {
      "Effect": "Allow",
      "Action": "iot:Subscribe",
      "Resource": "arn:aws:iot:REGION:ACCOUNT:topicfilter/fleet/${iot:Connection.Thing.ThingName}/*"
    }
  ]
}
```

`REGION` and `ACCOUNT` are placeholders, and policy variables depend on how the certificate and client ID are associated with the thing.

#### Registry Binding

Store a registry record for each device to make revocation and audit possible without relying only on certificate contents.

| Registry field | Purpose |
| --- | --- |
| Device ID | Immutable identity matching the certificate |
| Certificate fingerprint(s) | SHA-256 of the currently valid certificate(s), enabling deny-by-fingerprint |
| Public key hash | Detects key reuse or unexpected key changes |
| Hardware identifiers | Serial number, EK public key hash, board revision |
| Lifecycle state | Expected, provisioned, active, suspended, revoked, retired |
| Owner or tenant and group | Authorization scoping, mutable |
| Enrollment metadata | Time, method, approver, source address |
| Last-seen and last-renewal timestamps | Staleness and expiry monitoring |

The broker or gateway should check that the presenting certificate maps to an **active** registry record. Registry-side suspension then takes effect immediately, independent of certificate expiry.

### Credential Lifecycle: Renewal, Rotation, and Revocation

#### Renewal

Short-lived certificates reduce reliance on revocation but require automatic renewal. A typical agent behavior:

1. Renew when a fraction $r$ of the certificate lifetime $L$ has elapsed (commonly between one half and two thirds).
2. Generate a **new key pair in hardware** for each renewal where feasible, so a compromised old key does not carry forward.
3. Authenticate the renewal request with the *current* certificate (for example, EST re-enrollment).
4. Install the new certificate **atomically**, connect with it successfully, and only then discard the old key.

```mermaid
flowchart TD
    A[Renewal timer fires at fraction r of lifetime] --> B{Current certificate still valid?}
    B -- Yes --> C[Generate new key pair in hardware]
    C --> D[Send CSR over mTLS using the current certificate]
    D --> E{Server approves renewal?}
    E -- Yes --> F[Install new certificate atomically]
    F --> G[Reconnect with new certificate and confirm success]
    G --> H[Discard old key and certificate]
    E -- No --> I[Report failure and retry with backoff and jitter]
    I --> A
    B -- No, expired --> J{Recovery path available?}
    J -- Yes --> K[Re-enroll using attestation or recovery credential]
    K --> F
    J -- No --> L[Mark quarantined and require manual recovery]
```

**Offline tolerance.** If a robot cannot reach the renewal service, the time it can survive is:

$$T_{off} = L(1 - r)$$

For $L = 90$ days and $r = 2/3$, $T_{off} \approx 30$ days. A robot stored in a warehouse or shipped for repair for longer than that will return with an expired certificate, so a **recovery path** (attestation-based re-enrollment or a tightly scoped recovery credential) is required.

**Renewal load.** In steady state with $N$ devices renewing every $rL$, the average request rate is:

$$\lambda = \frac{N}{rL}$$

For $N = 20000$, $L = 30$ days, and $r = 2/3$, the interval is 20 days and $\lambda = 1000$ renewals per day, about $0.012$ per second. Averages hide bursts: a factory batch enrolled in the same hour will also renew in the same hour. Add **jitter** by choosing the renewal point as $L(r + \epsilon)$ with $\epsilon$ drawn uniformly from a band such as $\pm 0.05$, which spreads a cohort over about $0.1L$ (three days for a 30-day certificate).

#### Revocation

| Mechanism | How it works | Limits |
| --- | --- | --- |
| Short lifetimes | The credential expires on its own | Compromise remains valid until expiry |
| Registry or broker deny list | Platform refuses a specific certificate or device ID | Fast and under your control, but only effective where you enforce it |
| CRL | Signed list of revoked certificates | Distribution lag, size growth, and intermittent device connectivity |
| OCSP or OCSP stapling | Online status query | Requires reachability, and soft-fail behavior weakens it |

For robot fleets, **a registry-based deny list enforced at the broker, combined with short certificate lifetimes**, is generally more reliable than depending on devices to fetch CRLs.

#### Time and Clock Dependencies

Certificate validation depends on the device clock. A robot without a battery-backed real-time clock may boot believing it is 1970 and reject every certificate as "not yet valid." Mitigations: backdate `notBefore` by a margin, obtain time securely early in boot (authenticated NTP, NTS, or a trusted time source), and handle the initial clock-unset state explicitly.

#### CA Rollover

CA certificates also expire. Distribute **trust bundles** containing both the old and new CA certificates well before rollover (EST `cacerts` or an update channel), then switch issuance to the new CA once the fleet has the bundle, and finally retire the old one after its issued certificates have expired. Devices that miss the bundle update cannot trust certificates from the new CA, so monitor bundle adoption before cutover.

#### Decommissioning, Repair, and Transfer

- **Decommission**: revoke or suspend the identity in the registry, remove broker authorization, and have the device erase its credentials (clear the TPM or wipe the secure element).
- **Repair and return**: define whether a repaired robot keeps its identity, and require re-attestation after hardware work.
- **Ownership transfer**: when a robot moves between tenants or customers, rotate credentials so the previous owner's credentials no longer work, and update registry ownership. Ownership-voucher schemes make this a cryptographically recorded handoff.

### Robot-Specific Identity Concerns

**Field-replaceable compute modules.** A robot's main computer, safety controller, and sensor modules may be swapped independently. Keep a **logical robot identity** in the registry distinct from the **hardware-bound credential** of any single board. When a board is replaced, require operator approval to bind the new hardware identity to the existing logical robot and revoke the old one, so a swapped-in board does not inherit trust silently.

**Multiple computers per robot.** Each compute module that connects to the network may need its own identity. Safety-rated controllers should typically sit behind a gateway and not expose fleet-facing network services directly. Their identity and update path stay separate from the general-purpose computer.

**On-robot middleware security.** Inside the robot, ROS 2 can use DDS security (SROS 2), which relies on its own certificates (an identity CA and a permissions CA) and per-node "enclaves." This is separate from the fleet-facing identity and typically has its own keystore.

```bash
ros2 security create_keystore demo_keystore
ros2 security create_enclave demo_keystore /robot/nav
export ROS_SECURITY_KEYSTORE=$PWD/demo_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
```

Behavior and tooling details vary across ROS 2 distributions. Do not expose raw DDS discovery to untrusted networks, and prefer carrying only selected topics across the WAN through an authenticated bridge.

**Golden images.** If a master disk image already contains a private key, every robot cloned from it shares one identity. Images must carry only the **trust anchor** and the enrollment client, and each robot must **generate its key pair at first boot**, in hardware where possible. Also regenerate other per-machine identifiers (such as the machine ID and SSH host keys).

**Duplicate-identity detection.** A cloned robot presents the same certificate from two places. Brokers that follow the MQTT convention disconnect an existing session when a second connection uses the same client ID, producing a visible "flapping" pattern. Alert on simultaneous or rapidly alternating sessions for one identity, or on one identity connecting from implausible source networks.

**Air-gapped or restricted sites.** Run a **local registration authority** or enrollment proxy at the site that forwards approved requests to the central CA when connectivity is available. Local issuance needs its own constrained CA (name-constrained and short-lived) and a reconciliation step to the central registry.

**Human versus device identity.** Operators authenticate with their own identity (for example, single sign-on), separately from device certificates. Remote access sessions should require both a valid operator identity and an authorized device identity, and audit logs should record both.

### Constrained Devices

Microcontroller-based devices (sensors, actuators, small controllers) may lack the memory or processing capacity for full X.509 stacks.

- **Secure element with ECC P-256 keys** provides a hardware root with a small footprint. Certificates are often provisioned at the factory.
- **TLS with pre-shared keys (PSK)** or **DTLS-PSK** suits devices that cannot afford public-key operations, with the caveat that the server must protect the stored keys, and unique per-device keys are mandatory.
- **EDHOC (RFC 9528)** is a lightweight authenticated key exchange designed for constrained environments, often paired with OSCORE for message protection.
- **Compact certificate formats** (such as CBOR-encoded certificates) reduce size on very constrained links.
- **Gateways.** Where a device cannot hold its own credentials, an authenticated gateway can represent a group of such devices. The gateway then becomes a high-value identity that needs strong protection, and individual device attribution is weaker.

### Worked Example: Enrollment Service and Device Client

This sketch shows the core security rules in code: single-use hashed tokens, proof-of-possession checking, key-type restriction, and **server-assigned names** that ignore anything the CSR claims. It targets the Python `cryptography` package, version 42 or newer (older versions use `not_valid_after` instead of `not_valid_after_utc`).

**Example**

```python
import datetime
import hashlib
import secrets
import threading

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.x509.oid import ExtendedKeyUsageOID, NameOID

CERT_LIFETIME = datetime.timedelta(days=30)
CLOCK_SKEW = datetime.timedelta(minutes=5)
ORG = "ExampleRobotics"


class EnrollmentError(Exception):
    pass


def utcnow() -> datetime.datetime:
    return datetime.datetime.now(datetime.timezone.utc)


class EnrollmentService:
    """Issues short-lived device certificates against single-use enrollment tokens."""

    def __init__(self, ca_cert: x509.Certificate, ca_key: ec.EllipticCurvePrivateKey):
        self._ca_cert = ca_cert
        self._ca_key = ca_key
        self._tokens = {}  # sha256(token) -> {"device_id": ..., "expires": ...}
        self._lock = threading.Lock()

    def issue_token(self, device_id: str, ttl_minutes: int = 15) -> str:
        token = secrets.token_urlsafe(32)  # 256 bits of entropy
        digest = hashlib.sha256(token.encode()).hexdigest()  # store only the hash
        with self._lock:
            self._tokens[digest] = {
                "device_id": device_id,
                "expires": utcnow() + datetime.timedelta(minutes=ttl_minutes),
            }
        return token

    def _consume(self, token: str) -> dict:
        digest = hashlib.sha256(token.encode()).hexdigest()
        with self._lock:
            record = self._tokens.pop(digest, None)  # single use, removed even if later checks fail
        if record is None:
            raise EnrollmentError("unknown or already used token")
        if record["expires"] < utcnow():
            raise EnrollmentError("token expired")
        return record

    def enroll(self, token: str, csr_pem: bytes) -> bytes:
        record = self._consume(token)
        csr = x509.load_pem_x509_csr(csr_pem)
        if not csr.is_signature_valid:
            raise EnrollmentError("CSR signature invalid: no proof of possession")

        public_key = csr.public_key()
        if not (isinstance(public_key, ec.EllipticCurvePublicKey)
                and isinstance(public_key.curve, ec.SECP256R1)):
            raise EnrollmentError("only ECDSA P-256 keys are accepted")

        device_id = record["device_id"]  # identity comes from the server record, never from the CSR
        now = utcnow()
        subject = x509.Name([
            x509.NameAttribute(NameOID.ORGANIZATION_NAME, ORG),
            x509.NameAttribute(NameOID.COMMON_NAME, device_id),
        ])
        cert = (
            x509.CertificateBuilder()
            .subject_name(subject)
            .issuer_name(self._ca_cert.subject)
            .public_key(public_key)
            .serial_number(x509.random_serial_number())
            .not_valid_before(now - CLOCK_SKEW)
            .not_valid_after(now + CERT_LIFETIME)
            .add_extension(x509.BasicConstraints(ca=False, path_length=None), critical=True)
            .add_extension(
                x509.KeyUsage(
                    digital_signature=True, content_commitment=False,
                    key_encipherment=False, data_encipherment=False,
                    key_agreement=False, key_cert_sign=False, crl_sign=False,
                    encipher_only=False, decipher_only=False,
                ),
                critical=True,
            )
            .add_extension(x509.ExtendedKeyUsage([ExtendedKeyUsageOID.CLIENT_AUTH]), critical=False)
            .add_extension(
                x509.SubjectAlternativeName([x509.UniformResourceIdentifier(f"urn:robot:{device_id}")]),
                critical=False,
            )
            .add_extension(x509.SubjectKeyIdentifier.from_public_key(public_key), critical=False)
            .add_extension(
                x509.AuthorityKeyIdentifier.from_issuer_public_key(self._ca_cert.public_key()),
                critical=False,
            )
            .sign(self._ca_key, hashes.SHA256())
        )
        return cert.public_bytes(serialization.Encoding.PEM)


def build_csr(device_id: str):
    """Device side. In production the key lives in a TPM or secure element, not in process memory."""
    key = ec.generate_private_key(ec.SECP256R1())
    csr = (
        x509.CertificateSigningRequestBuilder()
        .subject_name(x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, device_id)]))
        .sign(key, hashes.SHA256())
    )
    return key, csr.public_bytes(serialization.Encoding.PEM)


def make_demo_ca():
    key = ec.generate_private_key(ec.SECP256R1())
    name = x509.Name([
        x509.NameAttribute(NameOID.ORGANIZATION_NAME, ORG),
        x509.NameAttribute(NameOID.COMMON_NAME, "Demo Fleet Issuing CA"),
    ])
    now = utcnow()
    cert = (
        x509.CertificateBuilder()
        .subject_name(name).issuer_name(name)
        .public_key(key.public_key())
        .serial_number(x509.random_serial_number())
        .not_valid_before(now - CLOCK_SKEW)
        .not_valid_after(now + datetime.timedelta(days=365))
        .add_extension(x509.BasicConstraints(ca=True, path_length=0), critical=True)
        .add_extension(
            x509.KeyUsage(
                digital_signature=True, content_commitment=False,
                key_encipherment=False, data_encipherment=False,
                key_agreement=False, key_cert_sign=True, crl_sign=True,
                encipher_only=False, decipher_only=False,
            ),
            critical=True,
        )
        .sign(key, hashes.SHA256())
    )
    return cert, key


def main() -> None:
    ca_cert, ca_key = make_demo_ca()
    service = EnrollmentService(ca_cert, ca_key)

    token = service.issue_token("amr-0042")      # delivered to the operator out of band
    _key, csr_pem = build_csr("amr-0042")        # generated on the device
    cert_pem = service.enroll(token, csr_pem)

    cert = x509.load_pem_x509_certificate(cert_pem)
    cert.verify_directly_issued_by(ca_cert)      # raises on failure (cryptography 40+)
    print(f"issued certificate for {cert.subject.rfc4514_string()} (serial {hex(cert.serial_number)[:12]}...)")
    print(f"valid until {cert.not_valid_after_utc.isoformat()}")
    print("chain verification: OK")

    try:
        service.enroll(token, csr_pem)           # replay with the same token
    except EnrollmentError as exc:
        print(f"replay attempt rejected: {exc}")


if __name__ == "__main__":
    main()
```

**Output** (illustrative):

```text
issued certificate for CN=amr-0042,O=ExampleRobotics (serial 0x3f9a21c7b0...)
valid until 2026-11-05T08:20:11+00:00
chain verification: OK
replay attempt rejected: unknown or already used token
```

**Production gaps this sketch omits:** CA signing keys held in an HSM, persistent transactional token storage, attestation verification, rate limiting and abuse detection, registry updates and audit logging, certificate revocation support, authenticated transport for the enrollment endpoint itself, and a re-enrollment path authenticated by the existing certificate. Behavior may vary with library versions.

### Worked Example: EST Enrollment from a Shell

A device that already holds an IDevID can use EST (RFC 7030) to obtain an operational certificate. The server URL and file names are placeholders, and exact EST server behavior depends on the implementation.

**Example**

```bash
EST=https://est.example.com/.well-known/est

# 1. Fetch the CA certificates, trusting only the pinned bootstrap anchor baked into the image
curl --cacert /etc/fleet/bootstrap-ca.pem -o cacerts.p7 "$EST/cacerts"
openssl base64 -d -in cacerts.p7 | openssl pkcs7 -inform DER -print_certs -out ca-chain.pem

# 2. Create a key and a DER-encoded CSR, base64-encoded as EST requires
openssl ecparam -name prime256v1 -genkey -noout -out device.key
openssl req -new -key device.key -subj "/CN=amr-0042" -outform DER | base64 -w0 > csr.b64

# 3. Enroll, authenticating the TLS session with the factory IDevID
curl --cacert ca-chain.pem \
     --cert /etc/fleet/idevid.crt --key /etc/fleet/idevid.key \
     -H "Content-Type: application/pkcs10" \
     -H "Content-Transfer-Encoding: base64" \
     --data-binary @csr.b64 \
     -o cert.p7 "$EST/simpleenroll"

# 4. Convert the PKCS#7 response to PEM and verify it
openssl base64 -d -in cert.p7 | openssl pkcs7 -inform DER -print_certs -out device-chain.pem
openssl verify -CAfile ca-chain.pem device-chain.pem

# 5. Later, renew with the operational certificate using simplereenroll
#    (curl --cert device-chain.pem --key device.key ... "$EST/simplereenroll")
```

In step 1, the CA certificates fetched over a connection verified only against the pinned anchor should also be checked against the expected fingerprint before they are trusted, because EST allows several trust models. In practice, a maintained EST client library (such as libest or equivalent) handles these details more safely than ad hoc scripts.

### Monitoring and Auditing Identity

**Events to log**

- Pre-registration, approval, rejection, and enrollment (who, what evidence, which device, which certificate)
- Token creation, use, expiry, and failed attempts
- Certificate issuance, renewal, and revocation with fingerprints
- Authentication failures at the broker, grouped by reason (expired, unknown CA, revoked, unregistered)
- Changes to CA trust bundles, policies, and registry lifecycle states
- Administrator actions on CAs and HSMs

**Metrics and alerts**

| Signal | Why it matters |
| --- | --- |
| Certificates expiring within a defined horizon | Catch renewal failures before outages |
| Renewal success rate and latency | Early indicator of CA or network trouble |
| Enrollment failures by reason | Distinguishes misconfiguration from attack |
| Enrollment attempts from unknown devices | Probing or misrouted hardware |
| Devices not seen within an expected window | Orphaned, offline, or stolen robots |
| Simultaneous sessions for one identity | Possible cloning or credential theft |
| Share of fleet on the current trust bundle | Readiness for CA rollover |
| CA signing rate anomalies | Possible abuse of issuance |

### Testing and Validation

- **Negative tests**: expired token, reused token, token for a different device, CSR with forged subject or CA flag, unsupported key type, mismatched proof of possession.
- **Failure injection**: power loss during enrollment and during certificate installation, network partition mid-flow, full disk, corrupted credential files, TPM cleared.
- **Time tests**: devices with no real-time clock, clocks far in the past and future, notBefore skew boundaries.
- **Lifecycle tests**: renewal at scale with jitter, expired-certificate recovery, CA rollover with mixed trust bundles, revocation propagation delay, decommission and re-enrollment.
- **Clone tests**: boot two devices from one image and confirm each generates a distinct identity, and that cloned credentials are detected and rejected.
- **Authorization tests**: confirm an enrolled device cannot publish or subscribe outside its own topics, and cannot reach another device's commands.
- **Simulated fleets**: drive thousands of virtual enrollments and renewals against a staging environment to find capacity and storm behavior.
- **Hardware-in-the-loop**: exercise real TPM or secure element flows on each hardware revision, since provisioning behavior differs across vendors.

### Common Failure Modes and Anti-Patterns

| Anti-pattern | Consequence | Mitigation |
| --- | --- | --- |
| Shared credential across the fleet | One leak compromises every device | Unique per-device identity |
| Private key baked into the golden image | All cloned robots share one identity | Generate keys on first boot, in hardware |
| Trust on first use for the enrollment server | Man-in-the-middle at the weakest moment | Pinned trust anchors in the signed image |
| Subject or SAN copied from the CSR | Attacker requests another device's identity | Server-assigned names from the registry |
| Long-lived operational certificates with no revocation path | Stolen credentials stay valid for years | Short lifetimes plus registry deny list |
| No recovery path for expired certificates | Robots returning from storage are stranded | Attestation-based or scoped recovery enrollment |
| Renewal storms | CA and broker overloaded after batch enrollment | Jittered renewal, cohort spreading |
| Weak randomness on first boot | Predictable keys and identifiers | Hardware RNG, wait for entropy |
| Authentication without per-device authorization | Any enrolled robot reads others' commands | Topic and API policies scoped to the identity |
| Identity tied to mutable attributes | Stale claims after site or owner changes | Opaque immutable ID, mutable attributes in the registry |
| Debug ports left open | Keys or firmware extracted physically | Lock debug interfaces, use hardware-protected keys |
| Single online CA with unprotected key | Total compromise from one breach | Offline root, HSM-backed intermediates, dual control |
| Ignoring clock state | Valid certificates rejected, or replay windows widened | Secure time sync, skew margins |

### Standards and Specifications

| Reference | Relevance |
| --- | --- |
| IEEE 802.1AR | Secure Device Identity: IDevID and LDevID concepts |
| RFC 5280 | X.509 certificate and CRL profile |
| RFC 7030 | EST, certificate enrollment over secure transport |
| RFC 8894 | SCEP |
| RFC 8995 | BRSKI, zero-touch bootstrapping with vouchers |
| RFC 8555 | ACME automated issuance |
| RFC 8628 | OAuth 2.0 device authorization grant |
| RFC 8705 | OAuth 2.0 mutual-TLS client authentication and certificate-bound tokens |
| RFC 9334 | RATS remote attestation architecture |
| RFC 9528 | EDHOC lightweight key exchange |
| TCG TPM 2.0 library and DICE specifications | Hardware roots of trust and layered device identity |
| FIDO Device Onboard | Ownership-voucher-based onboarding |
| SPIFFE | Workload and node identity framework |
| IEC 62443 (notably component requirements in part 4-2) | Industrial automation security, including identification and authentication controls |
| NIST SP 800-57 | Key management guidance |
| NISTIR 8259A | IoT device cybersecurity capability baseline, listing device identification as a core capability |

Applicable regulations and certifications depend on product, market, and sector, so verify requirements for your own situation.

**Key Points**

- Give every robot a unique, cryptographically verifiable identity. Never share credentials across devices.
- Hold private keys in a TPM, secure element, or equivalent hardware, and pair them with secure boot so modified software cannot misuse them.
- Treat enrollment as the highest-risk moment: pin the server trust anchor on the device (no TOFU), authenticate the device with strong evidence, and bind that evidence to the key being certified.
- Have the server assign names from its registry. A CSR is an untrusted request.
- Use single-use, short-lived, high-entropy tokens, and estimate guessing risk with $P_{success} \approx k \cdot a / S$ when codes must be human-typed.
- Generate keys on the device at first boot, and never put private keys in golden images.
- Design a layered PKI: offline root, HSM-backed intermediates, constrained and short-lived leaf certificates.
- Authenticate every connection with mutual TLS, and authorize each identity only for its own topics and APIs.
- Prefer short certificate lifetimes and registry-enforced deny lists over reliance on CRL or OCSP reachability.
- Automate renewal with jitter, plan for offline tolerance $T_{off} = L(1 - r)$, and provide a recovery path for expired credentials.
- Separate logical robot identity from replaceable hardware identity, and require approval when hardware is swapped.
- Monitor expiry, enrollment failures, duplicate sessions, and trust-bundle adoption, and test failure paths as routinely as success paths.

**Conclusion**

Device identity and enrollment convert a pile of physical machines into a set of accountable, individually controllable fleet members. The essential ideas are hardware-protected unique keys, an enrollment process whose trust is established in both directions, server-controlled naming, short-lived renewable credentials, and authorization scoped to each identity. Whether enrollment is built on factory-provisioned certificates, attested TPMs, ownership vouchers, or a managed cloud service, the quality of the design shows in how well it resists cloning and theft, how gracefully it handles expiry and hardware replacement, and how clearly it records who admitted which device and why.

**Related Topics**

- Secure boot, measured boot, and hardware roots of trust
- TPM 2.0 programming with TSS2, PKCS#11, and OpenSSL providers
- PKI operations: key ceremonies, HSM integration, CA rollover, and certificate transparency-style logging
- EST, CMP, and ACME device-enrollment server implementations
- FIDO Device Onboard and BRSKI ownership-voucher workflows
- Remote attestation architectures (RATS), event log replay, and measurement policy management
- SPIFFE/SPIRE node and workload identity for robot software stacks
- ROS 2 security (SROS 2) and DDS Security key management
- MQTT broker authorization models and topic access control design
- Secure software update signing and update-framework key management
- Device lifecycle management: decommissioning, RMA, and ownership transfer
- Zero-trust networking for robotics fleets and remote access brokering