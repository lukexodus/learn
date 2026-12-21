## Digital Identity and Trust Services


A **digital identity** is a set of attributes and credentials that lets a person, organization, device, or software workload be recognized and trusted in a digital interaction. **Trust services** are the supporting services that make electronic transactions verifiable and legally dependable: electronic signatures and seals, timestamps, certificates, registered delivery, attestations of attributes, and long-term preservation. Digital identity answers "who or what is this, and with what confidence?" Trust services answer "can this signature, document, time, or claim be relied on, now and later?" Together they are the foundation of digital trust. They underpin e-government, banking, health, commerce, and the security of every login and API call. The field is changing quickly. Phishing-resistant passkeys are replacing passwords, user-held wallets are replacing centralized account silos, and the EU is rolling out a regulated European Digital Identity Wallet under the revised eIDAS Regulation.

**Key Points**

- **Identity is a lifecycle,** not a login: proofing, enrollment, credential issuance, authentication, authorization, maintenance and recovery, and revocation. Each stage has its own risks and assurance requirements.
- **Assurance levels express confidence.** Frameworks such as NIST SP 800-63 (IAL, AAL, FAL) and eIDAS (low, substantial, high) separate confidence in *who someone is* from confidence in *how they authenticate* and *how identity is shared*.
- **Phishing-resistant authentication (FIDO2/WebAuthn passkeys)** is the strongest practical defense against credential theft, because credentials are bound to the legitimate website's origin.
- **Federation protocols** (OpenID Connect, OAuth 2.0, SAML) let one trusted identity provider serve many applications, but only if tokens are validated strictly and the identity provider itself is protected.
- **The wallet model** (issuer, holder, verifier) lets people hold verifiable credentials and disclose only what is necessary, shifting from account-centric to credential-centric identity.
- **Trust services rest on public key cryptography and regulated governance:** certificate authorities, qualified trust service providers, trusted lists, audits, and defined legal effects.
- **Privacy and security are design constraints,** not afterthoughts: selective disclosure, unlinkability, data minimization, accessible alternatives, and strong account recovery.
- **Non-human identities matter.** Services, APIs, devices, and workloads need cryptographic identity and short-lived credentials just as people do.
- **Sustainability link:** reusable verified identity reduces repeated proofing, paper, duplicated data stores, and dedicated hardware.

---

### 1. Foundations and Terminology

| Term | Meaning |
| --- | --- |
| **Identity** | The set of attributes by which a subject (person, organization, device, or service) is distinguished in a given context |
| **Identifier** | A value that refers to a subject (for example an account name or national ID number) |
| **Attribute / claim** | A statement about a subject (age over 18, employer, nationality) |
| **Credential** | A bound set of claims, or an authenticator, issued to a subject that can be presented to prove something |
| **Authenticator** | Something a person possesses or controls to prove identity (password, passkey, hardware key, one-time-code app) |
| **Identity proofing** | Collecting and verifying evidence that a claimed identity is real and belongs to the applicant |
| **Enrollment** | Registering a verified subject and issuing credentials or authenticators |
| **Authentication (AuthN)** | Establishing confidence that the party in an interaction is the subject it claims to be |
| **Authorization (AuthZ)** | Deciding what an authenticated subject may do |
| **Identity provider (IdP) / credential service provider** | Service that authenticates subjects and issues assertions or tokens |
| **Relying party (RP) / verifier** | Service that depends on an assertion or credential to make a decision |
| **Federation** | Trust arrangement allowing identity assertions from one domain to be accepted in another |
| **Assertion / token** | Signed statement from an IdP about an authentication event and attributes |
| **Holder / wallet** | The party (and software) that stores credentials and presents them |
| **Issuer** | The party that creates and signs a credential |
| **Verifiable credential (VC)** | A tamper-evident credential whose origin and integrity a verifier can check cryptographically |
| **Decentralized identifier (DID)** | An identifier that is resolvable to cryptographic material without a central registry operator |
| **PKI / CA / X.509 certificate** | Public key infrastructure: certificate authorities bind public keys to identities in signed certificates |
| **Trust anchor** | A root of trust (for example a root certificate or a trusted list) that a verifier accepts without further proof |
| **Trust service / TSP / QTSP** | A regulated electronic service that supports trust in transactions, and the provider (qualified, if supervised to a higher standard) |
| **Electronic signature / seal** | Data attached to or logically associated with other data to indicate signing (by a person) or origin and integrity (by an organization) |
| **Revocation / status** | Mechanism to declare a certificate or credential no longer valid |
| **Assurance level** | A graded statement of confidence in an identity claim, authenticator, or federation assertion |

**Refresher on adjacent regulation.** The **GDPR** (EU General Data Protection Regulation) governs personal-data processing and applies to identity systems, with biometrics used for unique identification treated as special-category data. The **NIS2 Directive** is the EU law setting cybersecurity risk-management and incident-reporting duties for essential and important entities, including trust service providers.

#### 1.1 The Identity Lifecycle

```mermaid
flowchart LR
    A["1. Identity proofing"] --> B["2. Enrollment"]
    B --> C["3. Credential issuance"]
    C --> D["4. Authentication"]
    D --> E["5. Authorization"]
    E --> F["6. Maintenance and recovery"]
    F --> G["7. Revocation and deprovisioning"]
    F -->|"re-authenticate or re-prove when risk changes"| D
    F -->|"significant change of attributes"| A
```

### 2. Identity Models and Architecture

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Siloed (isolated accounts)** | Every service keeps its own accounts and credentials | Simple, no dependency | Password sprawl, repeated proofing, weak recovery, poor user experience |
| **Centralized** | One provider holds the identity and is trusted by all | Consistency, easy management | Single point of failure and surveillance, strong lock-in |
| **Federated** | Multiple organizations trust each other's identity providers via protocols and agreements | Single sign-on, reduced credential sprawl | IdP compromise has wide impact, IdP can observe where users log in |
| **User-centric / wallet-based (verifiable credentials)** | Issuers sign credentials, holders keep them in a wallet, verifiers check proofs | Selective disclosure, less central tracking, reusable proofing | Complex ecosystem governance, wallet security and recovery, inclusion risk |
| **Decentralized / self-sovereign** | Identifiers and credentials not dependent on a single registry operator | Portability, user control | Needs trust frameworks anyway, key recovery and usability challenges |

In practice, mature architectures combine models: a workforce IdP using federation for employees, passkeys for authentication, credentials in wallets for citizen-facing use, and workload identity for services.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img" aria-label="Issuer, holder, verifier trust triangle with trust framework">
<title>Issuer, Holder, and Verifier Trust Model (svg_diagram)</title>
<rect width="820" height="400" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Issuer, Holder, and Verifier Trust Model (svg_diagram)</text>
<rect x="40" y="60" width="200" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="140" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Issuer</text>
<text x="140" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Signs credentials after proofing</text>
<rect x="580" y="60" width="200" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="680" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Verifier (relying party)</text>
<text x="680" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Requests minimal attributes</text>
<rect x="310" y="200" width="200" height="80" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="410" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Holder (wallet)</text>
<text x="410" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Stores credentials, user consent</text>
<line x1="180" y1="140" x2="318" y2="206" stroke="#37474f" stroke-width="2" marker-end="url(#arrowT)" />
<text x="150" y="186" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">1 Issue credential</text>
<line x1="502" y1="206" x2="640" y2="140" stroke="#37474f" stroke-width="2" marker-end="url(#arrowT)" />
<text x="600" y="186" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">2 Present proof</text>
<line x1="578" y1="100" x2="242" y2="100" stroke="#37474f" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowT)" />
<text x="410" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">3 Check issuer trust and credential status</text>
<line x1="80" y1="140" x2="80" y2="326" stroke="#9e9e9e" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="740" y1="140" x2="740" y2="326" stroke="#9e9e9e" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="410" y1="280" x2="410" y2="326" stroke="#9e9e9e" stroke-width="1.5" stroke-dasharray="4,4" />
<rect x="40" y="326" width="740" height="56" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="1.5" />
<text x="410" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Trust framework</text>
<text x="410" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Trusted lists and registries, certification, legal liability, status and revocation services</text>
</svg>

### 3. Identity Proofing and Assurance

#### 3.1 Assurance Frameworks

NIST SP 800-63 (Revision 4, published final in July 2025, superseding the 2017 and 2020 versions) defines three independent assurance dimensions, covering identity proofing, authentication, and federation. Revision 4 adds expanded fraud controls for proofing, defenses against injection attacks and forged media such as deepfakes, support for syncable authenticators such as synced passkeys, and subscriber-controlled wallets in the federation model.

| Dimension | Level | Typical meaning |
| --- | --- | --- |
| **IAL** (Identity Assurance Level, proofing) | IAL1 | Limited or no link to a real-life identity required, attributes may be self-asserted |
|  | IAL2 | Evidence validated and applicant verified, remotely or in person |
|  | IAL3 | Highest confidence: in-person or supervised remote, with trained staff and stronger evidence checks |
| **AAL** (Authenticator Assurance Level) | AAL1 | Single-factor authentication permitted |
|  | AAL2 | Two factors, with phishing-resistant options offered |
|  | AAL3 | Hardware-bound, phishing-resistant, resistant to verifier impersonation |
| **FAL** (Federation Assurance Level) | FAL1 to FAL3 | Increasing protection of assertions (signed, encrypted, bound to a key held by the subscriber) |

The **eIDAS** framework (EU Regulation 910/2014 as amended) defines three levels of assurance for electronic identification means: **low**, **substantial**, and **high**, with technical specifications in an implementing regulation. [Inference: IAL2 roughly corresponds to substantial and IAL3 to high, but the mappings are approximate and the schemes differ in detail, so formal equivalence must be checked against current guidance.]

Other references: **ISO/IEC 29115** (entity authentication assurance), **ISO/IEC 29003** (identity proofing), **ISO/IEC 24760** (identity management framework), and **ISO/IEC 30107** (biometric presentation attack detection).

#### 3.2 Choosing an Assurance Level

Select the level by the **impact of an identity or authentication error**, not by habit.

| Transaction | Harm if wrong | Suggested direction |
| --- | --- | --- |
| Newsletter preference | Minimal | Low assurance, no proofing |
| Customer support portal with order history | Moderate privacy and fraud harm | Medium authentication, step-up for sensitive actions |
| Opening a bank account (regulated onboarding) | Financial crime, regulatory liability | High proofing, strong authentication |
| Administrative console for critical systems | Severe operational harm | Phishing-resistant, hardware-bound authentication |

#### 3.3 Remote Identity Proofing Techniques

| Technique | Purpose | Risk or limitation |
| --- | --- | --- |
| **Document verification** | Check authenticity and data of an identity document, often by reading the chip of an electronic passport or ID card (ICAO 9303) | Forged or tampered documents, chip-less documents |
| **Face matching** | Compare a live capture to the document photo or chip image | Demographic bias, injection attacks |
| **Liveness / presentation attack detection** | Detect masks, screen replays, or synthetic media | Arms race with deepfakes, accessibility concerns |
| **Database and registry checks** | Confirm existence and validity against authoritative sources | Data quality, privacy, availability |
| **Possession checks (phone, email, bank account)** | Link to a controllable channel | SIM swap, account takeover |
| **Trusted digital credential** | Accept a credential from an issuer that already proofed the person | Depends on issuer trust and credential status |
| **Supervised remote or in-person** | Highest confidence | Cost, accessibility, scale |

Biometric accuracy is expressed with error rates. For a matching system with a threshold $t$:

$$\text{FMR} = \frac{\text{false matches}}{\text{impostor comparisons}}, \qquad \text{FNMR} = \frac{\text{false non-matches}}{\text{genuine comparisons}}$$

Raising the threshold lowers FMR (fewer impostors accepted) but raises FNMR (more genuine users rejected). For presentation attack detection, the corresponding rates are APCER (attacks wrongly accepted) and BPCER (genuine presentations wrongly rejected).

**Design principles for proofing:** offer a non-biometric alternative path for accessibility, minimize and delete captured images, protect against injection of synthetic media at the capture channel, monitor fraud patterns, and log decisions for audit. Using a verified credential from a trusted issuer is often better than repeating document checks.

### 4. Authentication

#### 4.1 Factors and Strength

| Factor | Examples | Notes |
| --- | --- | --- |
| **Knowledge** (something you know) | Password, PIN | Phishable, reusable, guessable |
| **Possession** (something you have) | Hardware key, phone with passkey, one-time-code app | Strength depends on binding and phishing resistance |
| **Inherence** (something you are) | Fingerprint, face | Typically unlocks a local device key and is not shared as a secret. Cannot be rotated. |

**Phishing resistance** means the authentication cannot be replayed by a fake site. FIDO2/WebAuthn credentials are cryptographically bound to the website's origin, so a look-alike domain cannot obtain a valid response. One-time codes, push approvals, and SMS can be relayed by adversary-in-the-middle proxies.

#### 4.2 Passkeys (FIDO2/WebAuthn)

A passkey is a FIDO credential: a public/private key pair where the private key stays on the user's authenticator and the service stores only the public key. Registration and authentication are challenge-response ceremonies.

| Property | Device-bound passkey | Synced passkey |
| --- | --- | --- |
| **Private key location** | Hardware-protected on one device (security key or secure element) | Backed up and synced via a platform credential manager |
| **Recovery** | Needs a second key or recovery process | Easier recovery, depends on the sync provider's security |
| **Typical assurance** | Highest authenticator assurance (suited for privileged accounts) | Strong, appropriate for most consumer and workforce use. SP 800-63B-4 integrates syncable authenticators at the second level. [Unverified: confirm exact level mapping in the final text.] |

**Example**

Registration in the browser (the challenge and user handle come from the server, and the server verifies the result):

```javascript
// Browser: create a passkey (registration ceremony)
const credential = await navigator.credentials.create({
  publicKey: {
    challenge: serverChallengeBytes,           // random, single-use, from the server
    rp: { name: "Example Corp", id: "example.com" },
    user: {
      id: userHandleBytes,                     // opaque stable handle, not an email address
      name: "alice@example.com",
      displayName: "Alice"
    },
    pubKeyCredParams: [
      { type: "public-key", alg: -7 },         // ES256
      { type: "public-key", alg: -257 }        // RS256
    ],
    authenticatorSelection: {
      residentKey: "required",                 // discoverable credential (passkey)
      userVerification: "required"             // biometric or PIN on the device
    },
    attestation: "none"
  }
});
// Send credential.response (clientDataJSON, attestationObject) to the server.
```

**Server checks on authentication (summary):** the challenge matches and is unused, the origin and relying-party identifier hash match, user presence and verification flags are set, and the signature verifies with the stored public key. Counters, where present, are monitored but are not reliable for synced credentials.

#### 4.3 Passwords, One-Time Codes, and Recovery

- **Passwords** remain common as fallback. Current NIST guidance favors length over composition rules, blocklist checking against known-breached or common values, no forced periodic rotation, and longer minimums when a password is the only factor. [Unverified: confirm the exact minimum lengths in SP 800-63B-4.]
- **Storage:** use a memory-hard, salted, tunable algorithm such as Argon2id and tune cost to hardware.

```python
from argon2 import PasswordHasher

ph = PasswordHasher(time_cost=3, memory_cost=64 * 1024, parallelism=4)  # memory in KiB

stored_hash = ph.hash("a long passphrase chosen by the user")
ph.verify(stored_hash, "a long passphrase chosen by the user")  # raises on mismatch
```

- **Time-based one-time passwords (TOTP)** derive a code from a shared secret $K$ and the current time step:

$$T = \left\lfloor \frac{t - T_0}{X} \right\rfloor, \qquad \text{TOTP} = \text{Truncate}\big(\text{HMAC-SHA1}(K, T)\big) \bmod 10^{d}$$

where $t$ is the current Unix time, $T_0$ the epoch start, $X$ the step (typically 30 seconds), and $d$ the number of digits. TOTP is better than SMS but remains phishable.

- **Password entropy** for randomly chosen characters is $H = L \log_2 N$ bits, where $L$ is length and $N$ the alphabet size. User-chosen passwords have far less entropy than this formula suggests, which is why blocklists and rate limiting matter.
- **Account recovery** is frequently the weakest link: attackers target help desks, SMS, and email to bypass strong authentication. Recovery should be at least as strong as the original enrollment (re-proofing, second passkey, recovery codes stored offline), with delays, notifications, and monitoring for high-value accounts.

#### 4.4 Common Authentication Attacks and Defenses

| Attack | Description | Defenses |
| --- | --- | --- |
| **Credential stuffing / password spraying** | Reusing breached credentials or guessing common passwords at scale | Passkeys, breached-password checks, rate limiting, bot detection |
| **Phishing and adversary-in-the-middle** | Fake sites proxy the real login and steal session cookies | Phishing-resistant authenticators, short sessions, token binding |
| **MFA fatigue (push bombing)** | Spamming approval prompts | Number matching, rate limits, phishing-resistant factors |
| **SIM swap** | Taking over a phone number to intercept codes | Avoid SMS for high-risk actions, carrier protections, monitoring |
| **Session or token theft** | Stealing cookies or tokens from the device | Short lifetimes, sender-constrained tokens (DPoP, mTLS), device-bound sessions, anomaly detection |
| **Social engineering of recovery** | Convincing support to reset credentials | Strong recovery procedures, scripted verification, secondary approval |

### 5. Federation and Protocols

| Protocol / standard | Purpose | Typical use | Key security notes |
| --- | --- | --- | --- |
| **SAML 2.0** | XML-based federation of authentication assertions | Enterprise single sign-on to SaaS | Validate XML signatures strictly (signature wrapping), protect IdP signing keys |
| **OAuth 2.0** | Delegated *authorization* via access tokens | API access, delegated permissions | It is not an authentication protocol by itself. Use the authorization code flow with PKCE. |
| **OpenID Connect (OIDC) 1.0** | Identity layer on OAuth 2.0, returns an ID token (JWT) | Modern single sign-on, mobile and web apps | Validate issuer, audience, expiry, nonce, signature |
| **PKCE** (RFC 7636) | Binds the authorization code to the client that started the flow | All public and recommended for confidential clients | Prevents authorization-code interception |
| **DPoP** (RFC 9449) and **mTLS** (RFC 8705) | Sender-constrained tokens | High-assurance APIs | Stolen tokens cannot be replayed without the key |
| **JWT / JWS / JWE** (RFC 7519, 7515, 7516) | Signed or encrypted token formats | Tokens, assertions | Fixed algorithm allow-lists, key rotation |
| **Token exchange** (RFC 8693) | Swap tokens between security domains | Delegation, service chains | Policy for scope reduction |
| **SCIM 2.0** (RFC 7643, 7644) | Automated user provisioning and deprovisioning | Joiner-mover-leaver synchronization | Authenticate the connector, audit changes |
| **Shared Signals (CAEP, RISC)** | Real-time security event sharing between providers | Session revocation on risk events | Standardized signaling is still maturing |
| **FAPI 2.0** | High-security OAuth profile | Open banking, high-value APIs | Mandates sender-constrained tokens and strong client authentication |

OAuth 2.1 consolidates current best practice (mandatory PKCE, no implicit flow) [Unverified: confirm the publication status of the specification].

```mermaid
sequenceDiagram
    participant U as User and browser
    participant C as Client application
    participant I as Identity provider
    U->>C: Open application
    C->>C: Generate code_verifier, code_challenge, state, nonce
    C->>I: Authorization request (response_type=code, code_challenge, state, nonce)
    I->>U: Authenticate with passkey and ask for consent
    I->>C: Redirect with authorization code and state
    C->>C: Check that state matches
    C->>I: Token request (code, code_verifier)
    I->>C: ID token and access token
    C->>C: Validate ID token (signature, iss, aud, exp, nonce)
```

**Example**

PKCE and state generation, then strict ID token validation:

```python
import base64
import hashlib
import os
import secrets

import jwt  # PyJWT

def b64url(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode()

code_verifier = b64url(os.urandom(32))
code_challenge = b64url(hashlib.sha256(code_verifier.encode()).digest())
state = secrets.token_urlsafe(16)
nonce = secrets.token_urlsafe(16)

def validate_id_token(id_token: str, jwks_client, issuer: str,
                      client_id: str, expected_nonce: str) -> dict:
    signing_key = jwks_client.get_signing_key_from_jwt(id_token)
    claims = jwt.decode(
        id_token,
        signing_key.key,
        algorithms=["RS256", "ES256"],   # explicit allow-list, never trust the token's own header
        audience=client_id,
        issuer=issuer,
        options={"require": ["exp", "iat", "iss", "aud"]},
    )
    if claims.get("nonce") != expected_nonce:
        raise ValueError("nonce mismatch")
    return claims
```

**Output** (decoded claims, illustrative):

```json
{
  "iss": "https://idp.example.com",
  "sub": "248289761001",
  "aud": "app-client-1",
  "iat": 1790000000,
  "exp": 1790003600,
  "nonce": "n-0S6_WzA2Mj",
  "amr": ["hwk", "mfa"]
}
```

| Common federation vulnerability | Consequence | Mitigation |
| --- | --- | --- |
| Loose redirect URI matching | Authorization codes or tokens sent to attacker | Exact-match registered URIs |
| Missing `state` or `nonce` | Cross-site request forgery, replay | Generate and verify per request |
| Accepting `alg: none` or algorithm confusion | Forged tokens | Fixed algorithm allow-list, key type checks |
| Implicit flow, tokens in URLs | Token leakage via history and logs | Authorization code flow with PKCE |
| Not checking `aud` and `iss` | Token meant for another service accepted | Always validate audience and issuer |
| Long-lived bearer tokens | Theft allows extended abuse | Short lifetimes, refresh rotation, sender-constrained tokens |
| Weak IdP signing-key protection | Attacker can mint assertions for any user | HSM-protected keys, rotation, monitoring |

### 6. Authorization, Access Governance, and Workload Identity

**Authorization models:** role-based (RBAC), attribute-based (ABAC), and relationship-based (ReBAC) access control, often expressed as policy-as-code (for example OPA/Rego or Cedar). Principles: least privilege, separation of duties, just-in-time elevation, and explicit deny of unneeded paths.

**Identity governance and administration (IGA):**

| Process | Description |
| --- | --- |
| **Joiner-mover-leaver** | Automated provisioning, change, and removal of access as people join, change roles, or leave (SCIM and HR-driven) |
| **Access reviews / certification** | Periodic owner review of who has access to what |
| **Privileged access management (PAM)** | Vaulting, session recording, and just-in-time elevation for powerful accounts |
| **Segregation of duties** | Prevent toxic combinations of permissions |
| **Continuous evaluation** | Adjust or revoke sessions based on risk signals |

**Zero Trust.** NIST SP 800-207 describes an architecture where access decisions rely on identity, device posture, and context for every request rather than network location. Identity becomes the main control plane.

**Workload (non-human) identity.** Services, containers, CI jobs, and devices need cryptographic identities with short-lived credentials, not static secrets.

| Mechanism | Description |
| --- | --- |
| **SPIFFE / SPIRE** | A standard for workload identity: each workload gets an identifier such as `spiffe://example.org/payments/api` and short-lived X.509 or JWT credentials (SVIDs) enabling mutual TLS |
| **OIDC federation for CI/CD** | Pipelines present a signed token describing the repository and workflow, and a cloud role is granted only if claims match a trust policy |
| **Managed identities / service accounts** | Platform-issued credentials without stored secrets |
| **Certificate-based device identity** | Per-device certificates provisioned in secure hardware, rotated automatically |

An illustrative trust-policy condition for a pipeline token (names vary by platform):

```json
{
  "Condition": {
    "StringEquals": {
      "token.actions.example/aud": "sts.example",
      "token.actions.example/sub": "repo:example-org/payments:ref:refs/heads/main"
    }
  }
}
```

### 7. Public Key Infrastructure and Trust Services

#### 7.1 PKI Fundamentals

PKI binds public keys to identities through signed **X.509 certificates**. A verifier builds a **chain** from the end-entity certificate through intermediate certification authorities (CAs) to a **trust anchor** (root) it already trusts, then checks validity periods, key usage, name constraints, and **revocation status** (Certificate Revocation Lists or the Online Certificate Status Protocol).

Digital signatures use a hash-then-sign construction:

$$\sigma = \text{Sign}_{sk}\big(H(m)\big), \qquad \text{Verify}_{pk}\big(H(m), \sigma\big) \in \{\text{valid}, \text{invalid}\}$$

where $H$ is a collision-resistant hash, $sk$ the private key, and $pk$ the public key.

```python
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.exceptions import InvalidSignature

private_key = ec.generate_private_key(ec.SECP256R1())
public_key = private_key.public_key()

document = b"Contract v7: payment terms ..."
signature = private_key.sign(document, ec.ECDSA(hashes.SHA256()))

def verify(pub, data: bytes, sig: bytes) -> bool:
    try:
        pub.verify(sig, data, ec.ECDSA(hashes.SHA256()))
        return True
    except InvalidSignature:
        return False

print(verify(public_key, document, signature))
print(verify(public_key, document + b" tampered", signature))
```

**Output:**

```plaintext
True
False
```

This shows only the cryptographic mechanism. A *qualified* electronic signature in the EU additionally needs a qualified certificate and a qualified signature creation device (see below).

Certificate inspection and chain verification on the command line:

```bash
openssl verify -CAfile root.pem -untrusted intermediate.pem leaf.pem
openssl x509 -in leaf.pem -noout -subject -issuer -dates -ext subjectAltName
```

**Output** (illustrative):

```plaintext
leaf.pem: OK
subject=CN = www.example.com
issuer=CN = Example Issuing CA 1
notBefore=Sep  1 00:00:00 2026 GMT
notAfter=Feb 28 00:00:00 2027 GMT
X509v3 Subject Alternative Name:
    DNS:www.example.com, DNS:example.com
```

**Operational trends:**

- **Certificate Transparency:** public append-only logs make mis-issuance detectable.
- **Shrinking certificate lifetimes:** the CA/Browser Forum has scheduled a stepwise reduction of maximum public TLS certificate validity, driving automation (ACME). [Unverified: confirm the current dates and limits.]
- **Automation and discovery:** inventory every certificate and key, automate renewal, and monitor expiry, since outages from expired certificates are a common failure.

#### 7.2 Trust Services under eIDAS

The revised **eIDAS Regulation** (Regulation (EU) 910/2014, amended by Regulation (EU) 2024/1183, often called eIDAS 2.0) defines trust services and gives qualified ones defined legal effects across the EU.

| Trust service | What it provides | Legal effect (qualified form) |
| --- | --- | --- |
| **Electronic signature** (SES, advanced, qualified) | Signing by a natural person | A **qualified electronic signature (QES)** has the equivalent legal effect of a handwritten signature and must be recognized in all Member States. Other signatures cannot be denied effect solely because they are electronic. |
| **Electronic seal** | Origin and integrity of data from a legal person | Qualified seal carries a presumption of integrity and correctness of origin |
| **Electronic timestamp** | Proof that data existed at a point in time | Qualified timestamp carries a presumption of accuracy of date, time, and data integrity |
| **Electronic registered delivery (ERDS)** | Proof of sending and receiving | Qualified ERDS carries a presumption of integrity, sending and receipt, and accuracy of date and time |
| **Website authentication certificates (QWAC)** | Link a website to the legal entity | Regulatory recognition requirements for browsers are controversial. [Unverified: check current implementation and browser behavior.] |
| **Electronic attestation of attributes (EAA, QEAA)** (new) | Attributes (for example a diploma or license) issued as verifiable attestations | Qualified attestations have the legal effect of lawfully issued attestations in paper form. Public-sector authentic-source attestations have equivalent standing. |
| **Qualified electronic archiving** (new) | Preservation of data and evidence over time | Presumption of integrity and origin during the retention period |
| **Qualified electronic ledgers** (new) | Tamper-evident, ordered recording of data | Presumption of unique and accurate chronological ordering and integrity |
| **Remote management of qualified signature or seal creation devices** (new) | Provider-managed signing keys (remote signing) | Allows qualified signing without the signer holding a local device |

**Signature levels:**

| Level | Requirements |
| --- | --- |
| **Simple electronic signature** | Any electronic data used to sign |
| **Advanced electronic signature (AdES)** | Uniquely linked to the signatory, capable of identifying the signatory, created with data the signatory can keep under sole control, and linked to the data so any later change is detectable |
| **Qualified electronic signature (QES)** | An advanced signature created by a **qualified signature creation device (QSCD)** and based on a **qualified certificate** |

**Standards:** ETSI EN 319 series (for example 319 401 general policy requirements, 319 411-1 and 319 411-2 certificate policies, 319 412 certificate profiles, 319 421 and 319 422 timestamping, 319 102-1 signature validation), signature formats CAdES, XAdES, PAdES, and JAdES, ASiC containers, RFC 3161 timestamps, ETSI TS 119 612 for trusted lists, and CEN EN 419 series for signature creation devices and remote signing.

**Governance of qualified trust service providers (QTSPs):**

- A provider receives *qualified* status only after a conformity assessment by an accredited body and approval by the national supervisory body, and then appears on the national **trusted list**. The Commission publishes an EU-level list of the national lists, giving verifiers a trust anchor.
- QTSPs are re-audited periodically (at least every 24 months), carry liability for damage caused by negligent or intentional failure, must hold insurance, and must follow breach-notification duties aligned with NIS2.
- The **EU trust mark** helps users recognize qualified services.

**Long-term validity.** Signatures must stay verifiable after certificates expire and algorithms weaken. Long-term formats (for example PAdES with long-term and archive levels) embed validation data and add archive timestamps, and qualified archiving services re-timestamp periodically.

#### 7.3 Cryptographic Agility and the Post-Quantum Transition

Large quantum computers could break widely used public-key algorithms (RSA, elliptic curves). NIST published post-quantum standards in 2024: ML-KEM (key establishment, FIPS 203), ML-DSA (signatures, FIPS 204), and SLH-DSA (hash-based signatures, FIPS 205). Planning points for identity and trust services:

- Maintain **crypto-agility**: algorithms, key sizes, and certificate profiles must be replaceable without redesign.
- **Long-lived roots, firmware signing keys, and archived signatures** need earlier migration planning than short-lived credentials.
- Hybrid approaches (classical plus post-quantum) are used during transition.
- Proposed national and NIST timelines for deprecating classical algorithms exist, but dates evolve. [Unverified: check current transition guidance before committing to dates.]

### 8. Verifiable Credentials and Wallets

#### 8.1 Credential Formats and Protocols

| Technology | Role | Notes |
| --- | --- | --- |
| **W3C Verifiable Credentials Data Model 2.0** | Standard data model for credentials, issuers, holders, verifiers | W3C Recommendation, can be secured with JOSE, COSE, or data-integrity proofs |
| **SD-JWT and SD-JWT VC** | JSON credential with **selective disclosure** | Claims hidden as salted hashes, holder reveals chosen claims, key binding ties presentation to the holder |
| **ISO/IEC 18013-5 mdoc** | CBOR-based credential originally for mobile driving licences | Proximity presentation over NFC or Bluetooth, adopted in the EU wallet ecosystem |
| **OpenID for Verifiable Credential Issuance (OpenID4VCI)** | Protocol to issue credentials to wallets | Builds on OAuth 2.0 |
| **OpenID for Verifiable Presentations (OpenID4VP)** | Protocol for verifiers to request and wallets to present credentials | Includes a query language to ask for specific credentials and claims |
| **DIDs (W3C DID Core 1.0)** | Identifiers resolvable to keys without a central operator | Methods include did:web and did:jwk, with differing trust properties |
| **AnonCreds, BBS-style signatures, zero-knowledge proofs** | Stronger unlinkability and predicate proofs (for example "over 18") | Maturing, with ecosystem and standardization work ongoing |

**How SD-JWT selective disclosure works.** The issuer hashes each disclosable claim with a random salt and places only the digests in the signed credential. The holder can later reveal individual claims by sending the matching disclosure, and the verifier recomputes and compares the digest.

$$\text{digest} = \text{Base64url}\Big(\text{SHA-256}\big(\text{Base64url}(\text{JSON}[\text{salt}, \text{name}, \text{value}])\big)\Big)$$

```python
import base64
import hashlib
import json
import os

def b64url(data: bytes) -> str:
    return base64.urlsafe_b64encode(data).rstrip(b"=").decode()

def make_disclosure(claim_name: str, claim_value) -> tuple[str, str]:
    salt = b64url(os.urandom(16))
    disclosure = b64url(json.dumps([salt, claim_name, claim_value]).encode())
    digest = b64url(hashlib.sha256(disclosure.encode()).digest())
    return disclosure, digest

disclosure, digest = make_disclosure("family_name", "Doe")
print(digest)   # the issuer puts this digest in the signed credential's "_sd" list
```

**Output** (illustrative value, differs on every run because the salt is random):

```plaintext
kS9d2VvR7mH0pXq4aTz1LwY8cBnE5uJfO3gIyD6hNMs
```

A decoded signed credential payload then looks like this (the holder's public key is embedded for key binding):

```json
{
  "iss": "https://pid-provider.example.eu",
  "iat": 1790000000,
  "exp": 1797776000,
  "vct": "urn:eudi:pid:1",
  "cnf": { "jwk": { "kty": "EC", "crv": "P-256", "x": "...", "y": "..." } },
  "_sd": ["kS9d2VvR7mH0pXq4aTz1LwY8cBnE5uJfO3gIyD6hNMs", "..."],
  "_sd_alg": "sha-256"
}
```

**Linkability risks.** Even with selective disclosure, a signature or issuer-controlled identifier reused across verifiers can let verifiers collude to link activity. Mitigations include one-time-use or batch-issued credentials, per-verifier pseudonyms, unlinkable signature schemes, zero-knowledge proofs, and avoiding "phone home" checks that reveal where a credential is used to the issuer.

**Information-theoretic intuition.** Identifying one person among a world population of about $8 \times 10^9$ takes roughly

$$\log_2\!\big(8 \times 10^9\big) \approx 32.9 \text{ bits}$$

of information. Every revealed attribute (birth date, postal area, employer) contributes bits, so combinations of seemingly harmless attributes can identify people uniquely. This is why minimal disclosure and predicates ("over 18" rather than a birth date) matter.

#### 8.2 The European Digital Identity Wallet (EUDI Wallet)

**Legal basis and timeline.** Regulation (EU) 2024/1183 amends eIDAS to require every Member State to make at least one European Digital Identity Wallet available to citizens, residents, and businesses. The first implementing acts entered into force on 24 December 2024, starting a 24-month countdown, so the Member State deadline falls at the end of 2026. The Commission's operational guidance has been reported to fix the date at 24 December 2026, and the deadline concerns having wallets certified, listed, and offered, not full cross-border interoperability in practice. Public-sector bodies must accept wallets for online services needing identification from that point, and obliged private organizations have roughly twelve more months, which places acceptance duties around late 2027. These private relying parties include regulated sectors such as banking, healthcare, telecoms, and large online platforms. Using a wallet is voluntary for individuals. Member-state readiness is uneven. Reports in 2026 noted that fewer than a third of Member States met readiness benchmarks, with some national wallets planned for early 2027. Large-scale pilots since 2023 involved four consortia and more than 360 use cases across 25 Member States. [Unverified: confirm the exact dates, scope of obliged organizations, and national status, since implementing acts and national laws continue to evolve.]

**Wallet capabilities and obligations (summary):**

| Area | Content |
| --- | --- |
| **Person Identification Data (PID)** | A core set of verified identity attributes (including name, date of birth, place of birth, and nationality) issued by authorized providers |
| **Electronic attestations of attributes** | Additional credentials (diplomas, licenses, health or social security data) from qualified or public-sector issuers |
| **Qualified signatures** | The wallet lets users create qualified electronic signatures, free of charge for non-professional use |
| **User control** | Selective disclosure, a dashboard of past transactions, the ability to request data erasure and report suspicious relying parties |
| **Privacy by design** | Unlinkability between relying parties, pseudonyms where an identity is not required, no tracking by wallet providers |
| **Security and assurance** | Assurance level high, certification under cybersecurity schemes, protection of keys in a wallet secure cryptographic device |
| **Transparency** | Open-source wallet software components, and relying parties must register and authenticate themselves, declaring the attributes they intend to request |
| **Interoperability** | Common technical specifications in the Architecture and Reference Framework (ARF) based on ISO/IEC 18013-5, OpenID4VCI/VP, and SD-JWT VC or mdoc formats |

**Roles in the ecosystem:** wallet providers, PID providers, qualified and non-qualified attestation providers, authentic-source holders (registries), relying parties, supervisory bodies, conformity assessment bodies, and trusted lists and registration systems that anchor trust.

```mermaid
sequenceDiagram
    participant W as Wallet
    participant RP as Relying party
    participant TL as Trusted list or registry
    RP->>W: Presentation request (credential type, claims needed), signed with access certificate
    W->>TL: Check relying party registration and certificate chain
    W->>W: Show the user what is requested, user consents and unlocks with PIN or biometrics
    W->>RP: Presentation with selected disclosures and key-binding proof
    RP->>TL: Validate issuer certificate and trust status
    RP->>RP: Verify signature, key binding, nonce, expiry, and revocation status
    RP-->>W: Result (access granted or denied)
```

**Example**

A relying party's query for an age check, asking only for a yes/no predicate rather than a birth date. The query language follows the OpenID4VP style, and identifiers and syntax evolve across protocol and ARF versions:

```json
{
  "credentials": [
    {
      "id": "age_check",
      "format": "dc+sd-jwt",
      "meta": { "vct_values": ["urn:eudi:pid:1"] },
      "claims": [ { "path": ["age_equal_or_over", "18"] } ]
    }
  ]
}
```

[Unverified: the exact query syntax, format identifiers, and attribute names depend on the protocol and ARF versions in force.]

**Relying-party verification checklist:**

1. Authenticate to the wallet with a registered relying-party certificate and request only necessary attributes.
2. Validate the issuer's certificate chain to a trust anchor from the relevant trusted list.
3. Verify the credential signature, expiry, and holder key binding, and check the nonce to prevent replay.
4. Check revocation or status where the credential format provides it.
5. Verify only what was disclosed, and avoid storing more than the transaction requires.
6. Provide a fallback path for people without a wallet.

#### 8.3 Other Approaches

| Approach | Notes |
| --- | --- |
| **US and mobile driving licences** | Mobile driver's licences following ISO/IEC 18013-5, with NIST SP 800-63-4 adding wallet-based federation |
| **UK digital identity trust framework** | Certification of identity and attribute providers against a published framework |
| **National identity programs** | Estonia (national eID and the X-Road data exchange layer), India (Aadhaar and public digital infrastructure), Singapore (Singpass), and Brazil (gov.br) show different centralization, privacy, and inclusion trade-offs |
| **Travel credentials** | ICAO Digital Travel Credentials extend electronic passports for contactless border processes |

### 9. Threats, Privacy, and Inclusion

#### 9.1 Landmark Incidents and Lessons

| Incident | Summary | Lesson |
| --- | --- | --- |
| **Compromise of forged tokens through a stolen signing key (2023)** | Attackers used an acquired signing key to forge authentication tokens for cloud email accounts | Signing keys are crown jewels. Protect them in hardware, rotate, and validate token claims strictly. |
| **Support-system breach at a major identity provider (2023)** | Customer support files containing session data were accessed | Identity vendors are high-value targets. Sanitize and minimize support artifacts, and use sender-constrained sessions. |
| **OAuth application abuse in a large enterprise (2024)** | A legacy test tenant account without strong authentication was used to create and misuse privileged applications | Inventory and govern non-human identities and application permissions, and enforce MFA everywhere |
| **Golden SAML technique (2020 and after)** | Attackers with access to an IdP's signing material forged SAML assertions for any user | Federation inherits the IdP's weakest control. Monitor for anomalous assertions. |

#### 9.2 Privacy Engineering for Identity

- **Minimize** attributes and prefer predicates over raw values.
- **Unlinkability:** avoid universal identifiers. Use sector-specific or pairwise identifiers so different services cannot correlate a person.
- **Issuer blindness:** design so issuers cannot learn where credentials are used.
- **Purpose binding and transparency:** show users who asks for what and why, and let them refuse.
- **Biometrics:** keep templates on the user's device where possible, and offer alternatives.
- **Data protection impact assessment:** identity systems typically process large-scale, sensitive, or systematic data, and the GDPR requires a documented risk assessment before launch for likely high-risk processing.
- **Retention:** delete proofing images and logs on a justified schedule.

#### 9.3 Inclusion and Accessibility

Digital identity can exclude people who lack smartphones, connectivity, documents, digital skills, or who cannot use biometrics. NIST SP 800-63-4 stresses providing alternatives to face biometrics to support accessibility and equity. Design in non-digital alternatives, assisted enrollment, accessible interfaces, and recourse processes for errors, since the loss of access to a core identity can block essential services.

### 10. Standards, Governance, and Assurance

| Resource | Role |
| --- | --- |
| **eIDAS 2.0 and its implementing acts, plus the Architecture and Reference Framework** | EU legal and technical framework for wallets and trust services |
| **ETSI EN 319 series, CEN EN 419 series** | Technical and policy standards for trust service providers and signatures |
| **NIST SP 800-63-4 (A, B, C volumes)** | US digital identity guidelines on proofing, authentication, federation |
| **NIST SP 800-207** | Zero Trust Architecture |
| **ISO/IEC 29115, 24760, 29003, 18013-5, 30107** | Assurance, identity management framework, proofing, mobile documents, presentation attack detection |
| **FIDO Alliance, OpenID Foundation, Kantara** | Certification and conformance programs for authenticators, protocols, and trust frameworks |
| **CA/Browser Forum Baseline Requirements, WebTrust** | Rules and audits for publicly trusted certificates |
| **EU cybersecurity certification schemes** | Certification routes applicable to wallet security |

A **trust framework** combines three layers: *policy and legal* (liability, roles, redress), *operational* (accreditation, audit, incident handling), and *technical* (formats, protocols, registries, trusted lists). Without all three, technical interoperability does not produce trust.

### 11. Implementation Guidance

**Workforce and customer IAM checklist**

1. Centralize authentication in a managed IdP and integrate applications through OIDC (or SAML where required).
2. Enforce **phishing-resistant authentication** for administrators and sensitive roles first, then roll out passkeys broadly.
3. Choose assurance levels per transaction risk, and use step-up for sensitive actions.
4. Automate provisioning and deprovisioning (HR source, SCIM), and run periodic access reviews.
5. Treat account recovery and help-desk workflows as high-risk and design them accordingly.
6. Eliminate static secrets for workloads, using workload identity and short-lived credentials.
7. Protect IdP signing keys in hardware, rotate, and monitor token issuance.
8. Log authentication and token events, correlate with risk signals, and support session revocation.
9. Prepare for **wallet acceptance** where relevant: register as a relying party, support the required presentation protocols and credential formats, validate trust chains against official trusted lists, and test in non-production environments.
10. Inventory certificates and keys, automate renewal, and plan crypto-agility.

### 12. Worked Example: Digital Onboarding and Login at a Bank

**Scenario.** A bank in the EU wants fully digital onboarding and secure repeat access. Regulatory identity checks and strong customer authentication apply.

| Step | Design decision |
| --- | --- |
| **1. Assurance selection** | Account opening requires high-confidence proofing (regulated onboarding). Routine logins need strong, phishing-resistant authentication. Payments need strong customer authentication with dynamic linking to amount and payee. |
| **2. Proofing options** | Primary: accept an EUDI Wallet presentation of PID (as it becomes available), verifying the issuer chain and key binding. Fallback: document-chip reading with liveness and face match, and an assisted or in-person path for people who cannot use either. |
| **3. Minimal data** | Request only attributes needed for onboarding (name, date of birth, address if required by law), store verification results rather than raw images, and record the evidence reference for audit. |
| **4. Credential issuance** | After proofing, register a **passkey** bound to the account on the customer's device, plus a second passkey or recovery method. |
| **5. Login** | Passkey authentication through OIDC to the bank's apps. Risk engine for device and behavior signals. |
| **6. Payments** | Step-up with a passkey or wallet-based approval showing amount and payee, so approval is bound to the specific transaction. |
| **7. Recovery** | Recovery requires re-proofing (wallet or document check), delayed activation of new passkeys, and customer notification on all channels. |
| **8. Governance** | Data protection impact assessment, retention schedule for proofing data, fraud monitoring, accessibility alternatives, vendor and trust-list monitoring. |

**Output** (illustrative verification decision record):

```json
{
  "case_id": "ONB-2026-48213",
  "proofing_method": "eudi_wallet_pid",
  "issuer_trust": {"chain_valid": true, "trusted_list_entry": true},
  "credential_checks": {"signature": true, "key_binding": true, "expired": false, "revoked": false},
  "attributes_received": ["family_name", "given_name", "birth_date"],
  "assurance_level": "high",
  "passkey_registered": true,
  "recovery_method": "second_passkey",
  "decision": "approved"
}
```

### 13. Governance Metrics

| Metric | Why it matters |
| --- | --- |
| % of workforce and customer accounts using phishing-resistant authentication | Resistance to credential theft |
| % of privileged accounts with hardware-bound authenticators | Protection of high-impact access |
| Account-recovery abuse and fraud rate | Weakest-link health |
| Mean time to deprovision access after departure | Joiner-mover-leaver effectiveness |
| % of applications behind the central IdP | Coverage of federation and policy |
| Number of orphaned or dormant accounts | Hygiene |
| Age and rotation status of non-human credentials | Secret sprawl and exposure |
| % of certificates automatically renewed, and expiry-related outages | PKI operational maturity |
| Proofing pass rate, abandonment, and false rejection by demographic group | Fairness and inclusion |
| Readiness for wallet acceptance (relying-party registration, protocol support) | Regulatory preparedness |

### 14. Digital Maturity and Sustainability Perspective

**Illustrative maturity scale** [Inference: synthesized for teaching, not a standardized model]

| Level | Description | Typical capabilities |
| --- | --- | --- |
| **1 Ad hoc** | Fragmented accounts and passwords | Local accounts per system, shared secrets, manual offboarding |
| **2 Managed** | Central directory and MFA | Single sign-on, MFA (often phishable), basic reviews |
| **3 Defined** | Standards-based identity architecture | OIDC and SCIM across applications, passkeys for key groups, assurance levels defined, workload identity started |
| **4 Measured** | Risk-driven and automated | Phishing-resistant authentication broadly, continuous evaluation, automated governance, PKI automation, wallet acceptance ready |
| **5 Optimizing** | Trust-centric and resilient | Credential-based, privacy-preserving interactions, crypto-agility in practice, ecosystem trust frameworks, continuous improvement from incidents |

**Sustainability considerations**

- **Reuse of verified identity.** Verified credentials reduce repeated document checks, paper copies, in-person visits, and duplicate data stores, lowering resource use and data exposure. [Inference: realized benefits depend on adoption and process redesign.]
- **Passkeys on existing devices** avoid distributing dedicated tokens to everyone, reducing hardware production and e-waste. Dedicated hardware keys remain justified for high-risk roles.
- **Fewer copies of personal data.** Selective disclosure and verification-only models mean fewer databases to secure, back up, and eventually delete.
- **Crypto-agility and archiving** protect the long-term value of signed records and avoid costly emergency migrations.
- **Inclusion as sustainability.** Systems that exclude people shift costs to manual channels and erode trust, so accessible alternatives are part of a durable design.
- **Shared infrastructure.** Common trust anchors, trusted lists, and standards reduce duplicated integrations across organizations.
- **Device and provider dependence.** Wallets and synced passkeys concentrate trust in device and platform ecosystems, so portability, recovery, and exit options are resilience requirements.

**Conclusion**

Digital identity and trust services form a layered system: reliable proofing establishes who someone is, strong and phishing-resistant authentication shows it is really them, federation and wallets carry that confidence to services with minimal disclosure, and PKI-based trust services give signatures, seals, timestamps, and attestations lasting evidential value. The ecosystem is moving from passwords and account silos toward passkeys, verifiable credentials, and regulated wallets, with eIDAS 2.0 and NIST SP 800-63-4 as defining frameworks. Success depends as much on governance as on cryptography: clear assurance levels, strict token and certificate validation, protected signing keys, strong recovery, privacy-preserving design, inclusive alternatives, and trust frameworks that define accountability. Regulations and technical profiles evolve quickly, so verify current legal deadlines and specification versions before committing implementation plans.

**Common Pitfalls**

- Treating OAuth access tokens as proof of authentication, or skipping `aud`, `iss`, `nonce`, and signature checks.
- Deploying MFA that is phishable (SMS, push) and assuming the problem is solved.
- Leaving account recovery and help-desk reset weaker than the primary login.
- Storing IdP or code-signing keys in software without rotation, hardware protection, and monitoring.
- Choosing assurance levels by convenience instead of impact, or over-collecting identity data "just in case".
- Using universal identifiers across services, enabling cross-service tracking.
- Ignoring non-human identities, with long-lived static secrets and no ownership.
- Treating a cryptographic signature as a legally qualified signature without a qualified certificate and device.
- Letting certificates expire through manual management, and not planning for shortening lifetimes and algorithm migration.
- Designing wallet or biometric flows with no accessible alternative for people without compatible devices or who cannot use biometrics.
- Assuming that a wallet or trust-list rollout date means uniform, interoperable availability across all Member States.

**Related Topics**

- Passkey deployment, credential-manager recovery, and attestation policies
- OAuth 2.0 security best practices, FAPI, and sender-constrained tokens
- Identity governance and administration, privileged access management, and zero trust architecture
- SPIFFE/SPIRE, workload identity federation, and secretless architecture
- Remote identity proofing, deepfake and injection-attack defenses, and biometric performance testing
- eIDAS 2.0 implementing acts, the Architecture and Reference Framework, and relying-party registration
- OpenID4VCI and OpenID4VP, SD-JWT VC, ISO/IEC 18013-5 mdoc, and credential status mechanisms
- Zero-knowledge proofs, BBS signatures, and unlinkable credential presentation
- Qualified electronic signatures, remote signing, long-term validation, and electronic archiving
- Public key infrastructure operations, Certificate Transparency, and ACME automation
- Post-quantum migration for PKI and signature services
- Data protection impact assessments for identity systems and biometric processing
- Digital inclusion, assisted digital services, and accessibility in identity design
- National digital identity programs and cross-border recognition of electronic identification