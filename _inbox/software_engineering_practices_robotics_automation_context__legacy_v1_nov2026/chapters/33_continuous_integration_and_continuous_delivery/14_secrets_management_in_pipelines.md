## Secrets Management in Pipelines


### Overview and Motivation

A **secret** is any value whose disclosure grants access or capability to someone who should not have it: passwords, API tokens, SSH keys, cloud credentials, database credentials, TLS private keys, code-signing keys, and device-identity keys. **Secrets management** is the discipline of controlling the full lifecycle of those values: generation, storage, distribution, use, rotation, revocation, and audit.

A CI/CD pipeline is an unusually attractive target because it concentrates privilege. A single pipeline typically can read source code, pull dependencies, push to artifact registries, deploy to production, and sign releases. An attacker who controls a pipeline step inherits all of that. Real incidents illustrate the pattern: in 2021 the Codecov Bash Uploader script was tampered with so that it exfiltrated environment variables (which in CI commonly hold credentials) from the customers that ran it.

Robotics and automation add specific concerns:

- **Signing keys protect entire fleets.** A key that signs firmware or OTA updates can push malicious code to every robot that trusts it; field devices cannot easily be re-keyed.
- **Physical devices hold identity secrets** (device certificates, fleet-enrollment tokens, MQTT or VPN credentials) that may sit in unattended locations.
- **Hardware-in-the-loop (HIL) rigs and self-hosted runners** are persistent machines with physical access, attached networks, and sometimes production-adjacent connectivity.
- **Build and test artifacts are unusually rich** (container images, rosbags, simulator logs, crash dumps) and can accidentally embed secrets.
- **Mixed trust**: open-source contributions, third-party actions, vendor SDKs, and commercial simulators with license servers all execute inside or beside the pipeline.

**Key Points**

- Prefer **identity-based, short-lived credentials** (workload identity federation, dynamic secrets) over **stored, long-lived secrets**.
- Keep secrets **out of source control, images, logs, and artifacts**; inject them **just in time**, scoped to the **single step** that needs them.
- Never expose secrets to **untrusted code** (fork pull requests, unreviewed third-party actions, shared runners without isolation).
- Keep signing keys in **KMS or HSM** so the private key never leaves the protected boundary, and gate signing behind **approvals**.
- Assume leaks will happen: deploy **secret scanning**, short lifetimes, audit logging, and a rehearsed **revoke-first** incident procedure.

---

### Threat Model

| Threat | Example | Primary mitigations |
| --- | --- | --- |
| Secret committed to repository | API token in a config file; `.env` committed; keystore checked in | Pre-commit and push-time scanning; secret stores; revoke and rotate on discovery |
| Secret printed to logs | `set -x`, verbose tool output, crash dumps | Masking (best effort), avoid debug tracing near secrets, log scanning |
| Secret baked into artifact | Docker `ARG`/`ENV`, copied credentials file, rosbag with tokens in topics | Build-time secret mounts, multi-stage builds, artifact and image scanning |
| Untrusted code reads secrets | Fork pull request modifies workflow or test script | No secrets for fork PRs; two-stage workflows; environment approvals |
| Script injection | Pull-request title interpolated into a shell step | Pass untrusted values via environment variables; static analysis of workflows |
| Compromised third-party dependency or action | Tampered action or tool exfiltrates environment | Pin by commit hash; allowlists; least privilege; egress restrictions |
| Compromised or shared runner | Persistent workspace, residual credentials, noisy neighbors | Ephemeral runners; isolation; no secrets on disk after job |
| Over-privileged token | One token with admin rights across repositories | Least privilege, per-environment scoping, short TTL |
| Long-lived credential theft | Stolen laptop, leaked backup, former employee | Rotation, dynamic secrets, revocation, offboarding automation |
| Signing key compromise | Attacker signs malicious firmware | KMS/HSM, approval gates, key separation, transparency logs, key rotation plan |
| Insider misuse | Engineer reads production credentials | Separation of duties, audit logging, just-in-time access |
| Cache and artifact poisoning | Malicious cache entry restored in privileged job | Cache scoping by trust level; verify artifacts; separate caches for PR and release |

---

### Core Principles

1. **No secrets in source control**, including history. Treat any committed secret as compromised.
2. **Least privilege**: each credential grants only what one job needs, on one resource, for one purpose.
3. **Short-lived over long-lived**: credentials that expire in minutes shrink the useful window of any leak.
4. **Identity over secrets**: let the pipeline *prove who it is* (workload identity) instead of *holding a shared password*.
5. **Just-in-time delivery**: fetch at the moment of use, scope to the step, discard afterward.
6. **Separation of duties**: the people and processes that write code, approve releases, and hold signing authority are distinct.
7. **Defense in depth**: scanning, masking, isolation, egress control, and audit complement each other because each has gaps.
8. **Auditability**: every access to a high-value secret produces a log entry that can be correlated to a pipeline run.
9. **Rotation and revocation are designed in**, not retrofitted.
10. **Assume breach**: design so that a single leaked credential has limited reach and a known recovery procedure.

**Entropy refresher.** A secret that is randomly generated from an alphabet of $N$ symbols with length $L$ has strength in bits:

$$H = L \log_2 N$$

For example, 32 characters drawn uniformly from the 62-character alphanumeric set give $H = 32 \times 5.954 \approx 190.5$ bits, far beyond brute-force reach. The weak points of secrets are therefore not guessing but **exposure and lifetime**, which is why storage, scoping, and expiry dominate the design. Always generate secrets from a cryptographically secure source:

```python
import secrets

token = secrets.token_urlsafe(32)   # 32 random bytes (256 bits), URL-safe encoded
```

**Exposure window refresher.** If a static secret is rotated every $T$ days and a leak occurs at a uniformly random moment, the expected time until the leaked value stops working is:

$$E[\text{remaining validity}] = \frac{T}{2}$$

A 90-day rotation leaves an expected 45 days of usefulness to an attacker, whereas a 10-minute token leaves an expected 5 minutes (assuming the leak is detected or expires without intervention).

---

### Secrets in a Robotics Pipeline

| Secret | Used for | Sensitivity | Preferred approach |
| --- | --- | --- | --- |
| CI platform job token | Repository access, publishing status | Medium | Platform-issued, short-lived, minimal permissions |
| Container registry credentials | Push/pull images | Medium to high | OIDC federation or short-lived tokens |
| Cloud credentials | Storage, artifact hosting, infrastructure | High | OIDC workload identity to a narrowly scoped role |
| Package index / mirror tokens | Private dependencies | Medium | Read-only scoped tokens; secret mounts at build time |
| Firmware, image, and package signing keys | Authenticity of releases | Critical | KMS/HSM-backed keys; approval-gated signing; keyless signing where applicable |
| OTA server credentials | Publishing update campaigns | Critical | Separate from build credentials; approval required |
| Device provisioning/enrollment tokens | Registering robots | High | One-time, short-lived, per-device or per-batch tokens |
| Device identity keys and certificates | Robot authenticates to fleet services | High | Generated on device (TPM/secure element); never in build artifacts |
| Fleet messaging credentials (MQTT, VPN) | Telemetry and command channels | High | Per-device credentials with topic-level authorization |
| HIL rig access (SSH keys, VPN) | Running tests on hardware | Medium to high | Short-lived certificates; ephemeral access; separate rigs by trust level |
| Simulator or tool license keys | Commercial simulators, EDA, toolchains | Low to medium | Secret store; scoped to jobs that need them |
| Third-party API keys | Maps, cloud inference, notification services | Varies | Scoped keys; per-environment keys; quotas |
| Test database and service credentials | Integration tests | Low (if isolated) | Ephemeral, per-run credentials against throwaway environments |

Classify secrets by **blast radius** (what an attacker can do and how many systems are affected) and **recoverability** (how quickly and completely the secret can be revoked). Fleet signing keys rank highest on both because compromise spreads across devices in the field and recovery may require on-device trust-store updates.

---

### Storage and Delivery Options

| Option | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| CI platform secret store | Encrypted variables at repository, organization, or environment level (for example GitHub Actions secrets, GitLab CI/CD variables, Jenkins credentials, Azure DevOps variable groups) | Easy, integrated, masked in logs | Usually static and long-lived; masking is best effort; limited audit and rotation features |
| External secrets manager | Central service (for example HashiCorp Vault or its open-source fork OpenBao, AWS Secrets Manager, Google Secret Manager, Azure Key Vault, Conjur, Doppler, Infisical) | Central policy, audit, rotation, dynamic secrets | Operational overhead; the pipeline still needs a way to authenticate |
| Workload identity federation (OIDC) | Pipeline presents a short-lived signed token; target system exchanges it for short-lived credentials | No stored cloud keys; fine-grained claims-based trust | Requires configuring trust policies; depends on correct claim conditions |
| KMS / HSM | Keys held in managed hardware or service; the pipeline requests *operations* (sign, decrypt), not key material | Private key never leaves; strong audit | Latency, cost, vendor specifics; availability dependency |
| Encrypted secrets in Git | Secrets stored encrypted alongside code (SOPS with age/KMS/PGP, git-crypt, Sealed Secrets for Kubernetes) | Versioned, reviewable changes; works with GitOps | Decryption key management still required; history retains old ciphertext |
| Kubernetes-native | Kubernetes Secrets plus encryption at rest, External Secrets Operator, Secrets Store CSI driver, Vault Agent injection | Integrates with cluster workloads | Plain Kubernetes Secrets are only base64-encoded, not encrypted, unless encryption at rest and RBAC are configured |

A common progression: CI platform secrets (bootstrap) → external secrets manager with OIDC authentication → dynamic, short-lived secrets and KMS-backed signing.

---

### Workload Identity Federation (OIDC)

**OpenID Connect (OIDC) federation** removes the need to store cloud credentials in the CI system. The CI platform acts as an identity provider: each job can request a **JSON Web Token (JWT)** signed by the platform, containing **claims** that describe the job. A target system (cloud IAM, Vault) validates the signature against the platform's published public keys (a JWKS endpoint) and checks the claims against a trust policy, then issues short-lived credentials.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 300" role="img" aria-label="OIDC workload identity exchange">
<title>OIDC Workload Identity Exchange (svg_diagram)</title>
<rect x="0" y="0" width="860" height="300" fill="#ffffff" />
<text x="430" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">OIDC Workload Identity Exchange (svg_diagram)</text>
<rect x="20" y="110" width="150" height="80" rx="8" fill="#e3f2fd" stroke="#333333" />
<text x="95" y="143" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CI Job</text>
<text x="95" y="163" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ephemeral runner</text>
<rect x="330" y="35" width="170" height="60" rx="8" fill="#fff9c4" stroke="#333333" />
<text x="415" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">CI OIDC Issuer</text>
<text x="415" y="80" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">signs job JWT</text>
<rect x="650" y="110" width="190" height="80" rx="8" fill="#e8f5e9" stroke="#333333" />
<text x="745" y="143" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Cloud IAM / Vault</text>
<text x="745" y="163" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">checks claims vs policy</text>
<rect x="330" y="225" width="170" height="60" rx="8" fill="#f3e5f5" stroke="#333333" />
<text x="415" y="252" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">KMS / Registry / OTA</text>
<text x="415" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">target resources</text>
<line x1="170" y1="125" x2="328" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#oarr)" />
<text x="165" y="82" font-family="sans-serif" font-size="11" fill="#111111">1. request token</text>
<line x1="170" y1="145" x2="648" y2="145" stroke="#333333" stroke-width="2" marker-end="url(#oarr)" />
<text x="410" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">2. present signed JWT</text>
<line x1="648" y1="168" x2="172" y2="168" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#oarr)" />
<text x="410" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">3. short-lived credentials</text>
<line x1="130" y1="190" x2="328" y2="255" stroke="#333333" stroke-width="2" marker-end="url(#oarr)" />
<text x="140" y="262" font-family="sans-serif" font-size="11" fill="#111111">4. use credentials (TTL: minutes)</text>
<line x1="650" y1="115" x2="502" y2="75" stroke="#333333" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#oarr)" />
<text x="545" y="66" font-family="sans-serif" font-size="11" fill="#111111">verify signature (JWKS)</text>

<text x="520" y="262" font-family="sans-serif" font-size="12" fill="`#111111`">No long-lived cloud keys stored in CI</text>

</svg>

**Typical claims** (names vary by platform; GitHub Actions examples): `iss` (issuer), `sub` (subject, such as `repo:acme/robot-stack:environment:production`), `aud` (audience), `repository`, `ref`, `sha`, `environment`, `job_workflow_ref`. Trust policies should pin **issuer, audience, and subject** (and where possible the workflow reference), because a loose condition (for example any repository in an organization) lets unintended jobs obtain credentials.

#### Example: GitHub Actions to AWS

AWS trust policy for the role (account identifier is a placeholder):

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::123456789012:oidc-provider/token.actions.githubusercontent.com"
      },
      "Action": "sts:AssumeRoleWithWebIdentity",
      "Condition": {
        "StringEquals": {
          "token.actions.githubusercontent.com:aud": "sts.amazonaws.com",
          "token.actions.githubusercontent.com:sub": "repo:acme/robot-stack:environment:production"
        }
      }
    }
  ]
}
```

Workflow job:

```yaml
jobs:
  publish:
    runs-on: ubuntu-latest
    environment: production
    permissions:
      id-token: write       # allow the job to request an OIDC token
      contents: read
    steps:
      - uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::123456789012:role/ci-artifact-publisher
          aws-region: eu-west-1
          role-duration-seconds: 900
      - run: aws s3 cp out/firmware.bin s3://acme-firmware/releases/
```

#### Example: HashiCorp Vault with JWT Authentication

```bash
vault auth enable jwt

vault write auth/jwt/config \
    oidc_discovery_url="https://token.actions.githubusercontent.com" \
    bound_issuer="https://token.actions.githubusercontent.com"

vault write auth/jwt/role/ci-release \
    role_type="jwt" \
    user_claim="actor" \
    bound_audiences="vault.acme.example" \
    bound_claims_type="glob" \
    bound_claims='{"sub":"repo:acme/robot-stack:environment:production"}' \
    policies="ci-release" \
    ttl="10m"
```

```yaml
      - uses: hashicorp/vault-action@v3
        with:
          url: https://vault.acme.example
          method: jwt
          role: ci-release
          jwtGithubAudience: vault.acme.example
          secrets: |
            secret/data/ci/registry token | REGISTRY_TOKEN
```

The audience requested by the job must match the role's bound audience. Parameter names, defaults, and syntax differ between versions of the Vault plugin, action, and CLI; verify against current documentation.

#### Example: GitLab CI ID Token with Vault

```yaml
deploy:
  id_tokens:
    VAULT_ID_TOKEN:
      aud: https://vault.acme.example
  secrets:
    DB_PASSWORD:
      vault: ci/fleet-api/db/password@secrets
      token: $VAULT_ID_TOKEN
  script:
    - ./deploy.sh
```

GitLab's secret retrieval syntax has evolved across versions; confirm against current documentation.

---

### Dynamic and Short-Lived Secrets

A **dynamic secret** is generated on demand with a **time-to-live (TTL)** and an associated **lease**; the secrets manager creates the credential in the target system (for example a database user), returns it, and **revokes it automatically** at expiry or when the lease is revoked.

| Property | Static secret | Dynamic secret |
| --- | --- | --- |
| Lifetime | Weeks to years | Minutes to hours |
| Uniqueness | Shared across jobs | Unique per job or per request |
| Rotation | Manual or scheduled | Not needed; expiry replaces rotation |
| Attribution | Hard to tell who used it | Lease identifies requester and job |
| Leak impact | Open-ended until rotated | Bounded by TTL |
| Dependencies | None beyond the store | The secrets manager must be available |

For integration tests, create **ephemeral per-run credentials** against **throwaway environments** (containerized databases, simulated cloud services) so that tests never touch production data or credentials.

---

### Injection Patterns Inside the Job

| Method | Notes |
| --- | --- |
| Environment variable | Convenient, but readable via `/proc/<pid>/environ` by the same user or root, inherited by child processes, and often dumped by diagnostic tools and crash reports. Scope to the one step that needs it |
| File on tmpfs (mode 0600) | Avoids environment inheritance; delete after use; keep out of workspace directories that become artifacts |
| Standard input or named pipe | Minimizes persistence; requires tool support |
| Credential helper or agent (SSH agent, Docker credential helper) | Keeps material out of files and command lines; clean up the agent after the job |
| Command-line argument | **Avoid**: visible in process listings and shell history |
| Build argument or image environment | **Avoid for secrets**: persists in image metadata and layers |

**Build-time secrets for containers.** Use build secret mounts, which expose the secret to a single `RUN` instruction without writing it to any image layer:

```dockerfile
# syntax=docker/dockerfile:1
FROM ubuntu:24.04 AS build
RUN --mount=type=secret,id=pip_token \
    PIP_INDEX_URL="https://__token__:$(cat /run/secrets/pip_token)@pypi.internal.example/simple" \
    pip install -r requirements.txt
```

```bash
# Secret supplied from an environment variable or a file (option support varies by buildx version)
docker buildx build --secret id=pip_token,env=PIP_TOKEN -t robot-stack:ci .
docker buildx build --secret id=pip_token,src=./pip_token.txt -t robot-stack:ci .
```

Use **multi-stage builds** so that credentials used in an early stage never appear in the final image, and scan images for embedded secrets before publishing.

**Log hygiene**

- CI log masking works by **exact-match substitution** of registered secret values. Transformations (base64, URL-encoding, splitting, case changes) defeat it.
- Do not print secrets; avoid shell tracing (`set -x`) in steps that handle them; be careful with verbose flags in tools that echo configuration.
- Register derived values (for example a token extracted from a JSON response) as masked using the platform's mask command where available.
- Multi-line secrets such as private keys can be masked per line, which leaves fragments and can still leak structure; prefer files and avoid echoing.
- Logs, test reports, and **rosbags** can capture secrets published on topics, parameters, or in command lines; apply redaction and scanning to recorded data before storage or sharing.

**Scope narrowly**

```yaml
# Good: the secret exists only in the one step that needs it
steps:
  - uses: actions/checkout@<full-commit-sha>
    with:
      persist-credentials: false      # do not leave the token in .git/config
  - name: Upload coverage
    env:
      COVERAGE_TOKEN: ${{ secrets.COVERAGE_TOKEN }}
    run: ./ci/upload_coverage.sh
```

Avoid declaring secrets in workflow-level or job-level `env:` where every step (including third-party actions) can read them.

---

### Untrusted Code, Pull Requests, and Runners

**Fork pull requests and the "pwn request" pattern.** Triggers that run in the context of the *target* repository with access to secrets (for example GitHub's `pull_request_target`) become dangerous if the workflow also checks out and executes code from the pull request. The untrusted code then runs with secrets. Safer designs:

```mermaid
flowchart TD
    A["Pull request from untrusted contributor"] --> B["Workflow 1: build and test, no secrets, read-only token"]
    B --> C["Upload results as artifact"]
    C --> D["Workflow 2: trusted, from default branch"]
    D --> E["Treat artifact strictly as data: never execute it"]
    E --> F["Post comment or status with limited token"]
    G["Maintainer review and approval"] --> H["Privileged workflow with environment protection"]
    H --> I["Secrets via OIDC, scoped to protected ref"]
```

- Do not expose secrets to workflows triggered by forks.
- Require **manual approval** to run workflows for first-time or external contributors.
- Use **environment protection rules** (required reviewers, restricted branches or tags) for any job that touches production secrets.
- On GitLab, mark variables as **protected** so they are available only on protected branches and tags; also use **masked** for log hiding.
- Restrict who can modify workflow files (code-owner review for `.github/workflows/` and CI configuration), because editing the pipeline is equivalent to obtaining its secrets.

**Script injection.** Expressions that interpolate attacker-controlled fields (pull-request titles, branch names, issue text) directly into shell commands allow command injection.

```yaml
# Vulnerable: the title is pasted into the script text
- run: echo "Title: ${{ github.event.pull_request.title }}"

# Safer: pass it as data through an environment variable
- env:
    PR_TITLE: ${{ github.event.pull_request.title }}
  run: echo "Title: $PR_TITLE"
```

**Third-party actions and tools**

- **Pin by full commit hash**, not mutable tags, and update deliberately (using Dependabot or Renovate).
- Maintain an **allowlist** of permitted actions and reusable workflows.
- Declare **minimal permissions** explicitly (default to read-only, grant `id-token: write` or `contents: write` only to the jobs that need them).
- Restrict **network egress** from runners where feasible so a compromised step cannot send secrets to arbitrary hosts.

**Runner security**

| Practice | Rationale |
| --- | --- |
| Ephemeral runners (fresh VM or container per job) | No residual files, tokens, or processes between jobs |
| Separate runner pools by trust level | Fork PRs and release jobs never share machines |
| Self-hosted HIL rigs: dedicated, network-segmented, not reachable by untrusted PR code | Physical hardware with persistent state and lab network access is high risk |
| Clean up credentials at job end (`docker logout`, remove cloud config, kill agents) | Prevents leftovers on reused machines |
| Do not cache directories containing credentials (`~/.aws`, `~/.docker/config.json`, SSH keys) | Caches are shared and restored by later jobs |
| Cache scoping by branch and trust level | Prevents cache poisoning from low-trust jobs into release jobs |
| Short job timeouts and resource limits | Reduces time available to an attacker |

---

### Code Signing and Release Keys

Signing keys establish trust: devices accept only images signed by keys they trust. Their compromise enables malicious code distribution at fleet scale, so they warrant the strongest controls.

**Design patterns**

1. **KMS/HSM-backed signing.** The private key is generated inside and cannot be exported. The pipeline authenticates (via OIDC) and asks the service to sign a digest.
2. **Approval-gated signing.** The signing job runs in a protected environment requiring human approval (ideally two-person for production), after all quality gates have passed.
3. **Keyless signing (Sigstore).** For container images and other artifacts, the signer obtains a short-lived certificate tied to the pipeline's OIDC identity, signs, and records the event in a public transparency log; verifiers check identity and log inclusion rather than holding a long-lived key. This suits software distribution but may not satisfy device secure-boot requirements, which typically need keys anchored in hardware roots of trust.
4. **Role separation with delegated keys** (the model used by The Update Framework and Uptane for secure updates): an **offline root key** (kept in cold storage, used rarely) delegates to **online keys** with narrower roles (targets, snapshot, timestamp) so that compromise of an online key can be contained and recovered through the root.
5. **Key separation by purpose and environment**: development, test, and production keys differ; production devices never trust development keys.
6. **Rotation plan from day one**: devices need a way to learn new trusted keys (signed metadata updates, multiple key slots, revocation mechanisms). Some secure-boot hardware has one-time-programmable key slots or limited revocation capacity, so key-slot strategy is a hardware design decision [verify with the specific silicon vendor documentation].

**Example: Signing a Firmware Digest with a KMS Key (AWS CLI)**

```bash
# Compute the digest locally; only the digest is sent to KMS
openssl dgst -sha256 -binary firmware.bin > digest.bin

aws kms sign \
  --key-id alias/fleet-fw-signing \
  --message-type DIGEST \
  --message fileb://digest.bin \
  --signing-algorithm ECDSA_SHA_256 \
  --query Signature --output text | base64 --decode > firmware.sig
```

The KMS key must be an asymmetric signing key compatible with the chosen algorithm (for example an ECC NIST P-256 key for `ECDSA_SHA_256`). Device-side verification uses the corresponding public key, which can be retrieved from KMS.

**Example: Container Image Signing with a KMS-Held Key (cosign)**

```bash
cosign sign --key awskms:///alias/fleet-image-signing \
  ghcr.io/acme/robot-stack@sha256:<digest>

cosign verify --key awskms:///alias/fleet-image-signing \
  ghcr.io/acme/robot-stack@sha256:<digest>
```

Sign by **digest**, never by mutable tag. Key reference formats and options vary by cosign version and KMS provider.

**Monitoring signing.** Every signature should correspond to a pipeline run for a tagged release. Alert on signing calls that originate outside the expected role, repository, or protected ref, or that occur without a matching release event.

---

### Device and Robot Secrets

**Provisioning principles**

- Build **generic images** that contain **no per-device secrets**. A fleet-wide shared secret baked into an image is extracted once and compromises every robot.
- Generate device keys **on the device**, ideally inside a **TPM or secure element**, and send only a certificate signing request to the fleet's certificate authority.
- Use **one-time, short-lived enrollment (claim) tokens** for initial registration; bind them to a device identifier or batch.
- Issue **per-device credentials** with narrow authorization (for example per-device MQTT topic permissions) so that one stolen robot cannot impersonate or read others.
- Support **certificate renewal and revocation**: short-lived device certificates with automatic renewal (protocols such as EST are used for this) limit exposure, but robots that stay offline may let certificates expire; define a grace and re-bootstrap procedure.
- Protect secrets at rest on the device: sealing to the TPM, encrypted storage, restricted file permissions, and the kernel keyring.

**ROS 2 security (SROS2)**

ROS 2 can use DDS-Security with a keystore containing a certificate authority, per-node identities (**enclaves**), and signed governance and permissions files.

```bash
ros2 security create_keystore demo_keystore
ros2 security create_enclave demo_keystore /talker_listener/talker

export ROS_SECURITY_KEYSTORE=$(pwd)/demo_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
```

Pipeline implications:

- **Never commit** a production keystore or private keys to the repository.
- For automated tests, **generate an ephemeral keystore per run** with a throwaway CA, so test identities can never authenticate against real robots.
- Keep the production CA key in KMS/HSM or an offline store; issue enclave certificates through a controlled process, not from CI workspaces.

---

### Kubernetes and GitOps

- Kubernetes `Secret` objects are **base64-encoded, not encrypted**, by default. Enable **encryption at rest** (ideally with a KMS provider), restrict access with RBAC, and avoid exposing secrets in pod specifications or logs.
- Use **External Secrets Operator**, the **Secrets Store CSI driver**, or **Vault Agent** injection to sync or mount secrets from an external manager so they are not stored in Git.

```yaml
apiVersion: external-secrets.io/v1beta1     # API version depends on operator release
kind: ExternalSecret
metadata:
  name: fleet-api-db
spec:
  refreshInterval: 1h
  secretStoreRef:
    name: vault-backend
    kind: ClusterSecretStore
  target:
    name: fleet-api-db
  data:
    - secretKey: password
      remoteRef:
        key: ci/fleet-api/db
        property: password
```

- For secrets that must live in Git (GitOps), **encrypt them first**. SOPS encrypts values while leaving keys readable, so diffs remain reviewable:

```yaml
# .sops.yaml
creation_rules:
  - path_regex: secrets/.*\.yaml$
    age: age1exampleexampleexampleexampleexampleexampleexampleexample
```

```bash
sops --encrypt --in-place secrets/prod.yaml     # encrypt before committing
sops secrets/prod.yaml                           # edit in place (decrypts in the editor)
```

The decryption key itself becomes the critical secret; store it in KMS or a secrets manager, and restrict which pipeline or cluster identity can use it. Old ciphertext persists in Git history, so rotating the underlying secret remains necessary if a decryption key leaks.

---

### Reference Pipeline: Signed Firmware Release

This example combines isolation of build from signing, an approval gate, OIDC to a role with signing permission only, short credential lifetime, minimal default permissions, and pinned actions (placeholders mark where full commit hashes belong).

```yaml
name: release-firmware

on:
  push:
    tags: ["v[0-9]+.[0-9]+.[0-9]+"]

permissions: {}            # default: no permissions; each job requests its own

jobs:
  build:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@<full-commit-sha>
        with:
          persist-credentials: false
      - name: Build firmware (no secrets available in this job)
        run: ./ci/build_firmware.sh
      - uses: actions/upload-artifact@<full-commit-sha>
        with:
          name: firmware
          path: out/firmware.bin

  sign:
    needs: build
    runs-on: ubuntu-latest
    environment: production-signing        # required reviewers, restricted to tags
    permissions:
      contents: read
      id-token: write
    steps:
      - uses: actions/download-artifact@<full-commit-sha>
        with:
          name: firmware
      - uses: aws-actions/configure-aws-credentials@<full-commit-sha>
        with:
          role-to-assume: arn:aws:iam::123456789012:role/fw-signer
          aws-region: eu-west-1
          role-duration-seconds: 900
      - name: Sign digest with KMS (private key never leaves KMS)
        run: |
          openssl dgst -sha256 -binary firmware.bin > digest.bin
          aws kms sign --key-id alias/fleet-fw-signing \
            --message-type DIGEST --message fileb://digest.bin \
            --signing-algorithm ECDSA_SHA_256 \
            --query Signature --output text | base64 --decode > firmware.sig
      - uses: actions/upload-artifact@<full-commit-sha>
        with:
          name: firmware-signed
          path: |
            firmware.bin
            firmware.sig
```

Corresponding IAM policy for `fw-signer` should allow only `kms:Sign` (and `kms:GetPublicKey` if needed) on the single signing key, and its trust policy should require the `production-signing` environment subject claim. Action versions and parameters change; verify against current documentation.

---

### Detection and Prevention of Leaks

**Layered scanning**

| Layer | Tooling examples | What it catches |
| --- | --- | --- |
| Developer workstation | Pre-commit hooks (gitleaks, detect-secrets, TruffleHog) | Secrets before they reach the repository |
| Server-side push protection | Platform features such as GitHub push protection, GitLab secret detection | Blocks pushes containing known token formats |
| CI scan of repository and history | gitleaks, TruffleHog | Older leaks, new patterns |
| Image and artifact scanning | Image scanners, file scanners over build outputs | Secrets baked into layers, packages, firmware, rosbags, logs |
| Runtime and log scanning | Log pipeline redaction and alerts | Secrets printed during execution |
| Egress monitoring | Runner network policies and monitoring | Exfiltration attempts |

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/gitleaks/gitleaks
    rev: <pinned-release-tag>
    hooks:
      - id: gitleaks
```

```toml
# .gitleaks.toml -- custom rule for an internal token format
[[rules]]
id = "acme-fleet-enrollment-token"
description = "Acme fleet enrollment token"
regex = '''acme_fl_[A-Za-z0-9]{32}'''
keywords = ["acme_fl_"]
```

**Make internal secrets detectable.** Issue tokens with a distinctive, documented **prefix** (and optionally a checksum) so scanners can match them with low false-positive rates, as many major platforms do for their own tokens.

**Static analysis of pipeline definitions.** Tools such as actionlint and zizmor analyze GitHub Actions workflows for injection patterns and risky configurations, and the OpenSSF Scorecard evaluates practices such as pinned dependencies, token permissions, and dangerous workflow patterns [verify current checks and coverage]. Policy-as-code (for example Open Policy Agent with Conftest) can enforce rules such as "no `pull_request_target` with checkout of PR code", "all actions pinned", and "permissions declared".

#### Incident Response for a Leaked Secret

```mermaid
flowchart TD
    A["Secret exposure detected"] --> B["Revoke or disable the credential immediately"]
    B --> C["Issue replacement and update consumers"]
    C --> D["Audit usage logs for the exposure window"]
    D --> E{"Evidence of misuse?"}
    E -->|"yes"| F["Declare incident: contain, notify, assess impact"]
    E -->|"no"| G["Document findings"]
    F --> G
    G --> H["Remove from history, caches, artifacts, forks"]
    H --> I["Root cause: why was it exposed?"]
    I --> J["Add detection or control to prevent recurrence"]
```

Order matters: **revoke first**, then clean up. Removing a secret from Git history (for example with `git filter-repo`) does not un-leak it, because clones, forks, CI caches, and logs may retain it. For signing keys, the response includes revoking trust (publishing revocation metadata, rotating to a backup key) and assessing which artifacts were signed during the exposure window.

---

### Rotation, Revocation, and Lifecycle

| Mechanism | Description | Notes |
| --- | --- | --- |
| Dynamic secrets | New credential per request, automatic expiry | Removes most rotation work |
| Dual-credential overlap | Two valid versions at once; rotate one while consumers use the other | Avoids downtime for static secrets |
| Staged versions | Versioned secrets with labels such as current and pending (supported by some secrets managers) | Allows validation before cutover |
| Scheduled rotation | Automated at fixed intervals | Choose interval from risk and operational cost |
| On-demand rotation | Triggered by incidents, personnel changes, or suspected exposure | Requires automation and runbooks to be fast and safe |
| Certificate renewal | Short-lived certificates auto-renewed by agents or protocols | Monitor expiry; handle offline devices |
| Expiry alerts | Warn before certificates and tokens expire | Prevents outages from silent expiry |

**Inventory** every secret with owner, purpose, scope, creation date, rotation schedule, and consumers. Unknown or ownerless secrets are a primary source of long-lived exposure. **Offboarding** should automatically revoke an individual's tokens, keys, and access.

---

### Auditing and Metrics

- Enable **audit logging** on the secrets manager (for example Vault audit devices) and on KMS (for example cloud audit trails recording each signing operation), and ship logs to an append-only, access-controlled store.
- Correlate secret access with **pipeline run identifiers** (commit, workflow, actor) to explain every access.
- Alert on anomalies: secret reads from unexpected refs or runners, role assumptions outside normal hours, signing without a release, repeated authorization failures.

| Metric | Meaning |
| --- | --- |
| Number and age of static long-lived secrets | Exposure surface; target is a decreasing trend |
| Share of access via OIDC or dynamic credentials | Progress toward identity-based access |
| Mean time to revoke after detection | Responsiveness of incident procedure |
| Rotation compliance rate | Secrets rotated within policy |
| Scanner findings and time to remediate | Effectiveness of prevention and response |
| Signing events without matching release | Possible unauthorized signing |
| Percentage of workflows with pinned actions and explicit permissions | Pipeline hardening coverage |

---

### Maturity Model

| Level | Characteristics |
| --- | --- |
| 0: Ad hoc | Secrets in code or config files; shared passwords; no scanning |
| 1: Centralized | Secrets in CI platform store; masking; basic scanning; manual rotation |
| 2: Governed | External secrets manager; scoped per environment; audit logs; protected branches and approvals; pinned actions |
| 3: Identity-based | OIDC federation; short-lived and dynamic credentials; ephemeral runners; KMS-backed signing; policy-as-code |
| 4: Resilient | Continuous leak detection; automated rotation and revocation drills; offline root keys with delegated roles; hardware roots of trust on devices; measured metrics and regular incident exercises |

---

### Choosing a Mechanism

| Need | Recommended approach |
| --- | --- |
| Pipeline accessing cloud resources | OIDC federation to a narrowly scoped role |
| Pipeline accessing a database or internal service | Dynamic credentials from a secrets manager, authenticated via OIDC |
| Private package or registry access during builds | Read-only scoped token via build secret mount |
| Signing firmware or OTA metadata | KMS/HSM key, approval-gated job, offline root with delegated roles |
| Signing container images | Keyless signing or KMS-held key, sign by digest |
| Secrets in a GitOps repository | SOPS or Sealed Secrets, or reference external secrets instead of storing them |
| Robot identity and fleet credentials | Per-device keys generated in TPM or secure element, short-lived certificates, one-time enrollment tokens |
| Integration test dependencies | Ephemeral, per-run credentials against throwaway environments |
| Third-party SaaS API key with no federation support | Store in secrets manager, scope tightly, rotate regularly, restrict by IP or quota where supported |

---

### Common Pitfalls and Best Practices

**Pitfalls**

- **Long-lived, broadly scoped tokens** stored as repository secrets and reused everywhere.
- **Secrets at workflow level**, visible to every step and third-party action.
- **Assuming masking is protection**: masking is a convenience that fails against any transformation of the value.
- **Baking credentials into images** through build arguments, copied files, or environment variables.
- **Running fork PR code with secrets**, or checking out PR code in a privileged trigger.
- **Mutable action tags** that let upstream changes alter pipeline behavior.
- **Shared, persistent runners** with leftover credentials, especially self-hosted HIL rigs.
- **Signing keys as files in CI variables**, exportable and copyable.
- **One shared fleet-wide device secret** embedded in images.
- **Deleting a leaked secret from Git without revoking it.**
- **No rotation path for trust anchors** on devices, so a compromised signing key cannot be retired.
- **Unmonitored secret access** leaving no evidence of misuse.

**Best Practices**

- Make **OIDC federation and short-lived credentials** the default; keep static secrets as documented exceptions with owners and expiry.
- **Scope** every secret to a single step, environment, and purpose, and every token to least privilege.
- Hold **signing keys in KMS or HSM**, gate use behind approvals, separate dev and production keys, and plan key rotation and revocation before shipping devices.
- **Isolate trust levels**: separate runners, caches, and credentials for untrusted PR validation versus release jobs.
- Treat **pipeline definitions as security-critical code**: require review, pin dependencies, declare minimal permissions, and analyze them statically.
- **Scan continuously** (pre-commit, push, CI, images, artifacts, recorded data) and use distinctive token formats to improve detection.
- Prepare and **rehearse** the revoke-first incident procedure, including key-compromise scenarios for fleet signing.
- Keep an **inventory** with owners and expiry, track the metrics above, and review them regularly.
- Never bake secrets into **robot images**; provision identity at first boot or in a controlled factory step using per-device keys.

---

**Conclusion**

Secrets management in pipelines reduces the chance that a single leak or compromised step turns into compromise of production systems or an entire robot fleet. The strongest posture replaces stored credentials with verifiable workload identity and short-lived, narrowly scoped access; keeps signing keys inside KMS or HSM behind approvals; isolates untrusted code from privileged jobs; scans for and logs everything; and plans for rotation, revocation, and incident response before they are needed. In robotics, the added stakes of physical devices, fleet-wide update authority, and hard-to-rekey hardware make early design of key hierarchies, device identity, and trust-anchor rotation as important as the pipeline mechanics.

**Related Topics**

- Workload identity federation and OIDC trust policy design
- HashiCorp Vault / OpenBao: auth methods, dynamic secrets, audit devices
- Cloud KMS and HSM integration for signing
- Sigstore (cosign, Fulcio, Rekor) and artifact provenance
- The Update Framework (TUF) and Uptane for secure updates
- Secure boot, TPM, and secure elements on robot hardware
- SROS2 and DDS-Security key management
- GitHub Actions / GitLab CI hardening and policy-as-code
- Software supply chain security: SLSA, SBOM, dependency pinning
- Secret scanning tools and leak response runbooks
- Kubernetes secrets: encryption at rest, External Secrets Operator, SOPS
- Device provisioning and certificate lifecycle management (EST, renewal, revocation)