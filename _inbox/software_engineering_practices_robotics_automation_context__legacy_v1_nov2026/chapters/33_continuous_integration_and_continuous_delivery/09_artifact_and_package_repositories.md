## Artifact and Package Repositories


### Overview

An **artifact repository** is a managed storage and distribution service for the binary outputs of a build pipeline: compiled libraries, executables, firmware images, container images, language packages, Debian/RPM packages, documentation bundles, test reports, simulation recordings, and software bills of materials. A **package repository** is the specialized form that speaks a particular package-manager protocol (APT, RPM/YUM, PyPI, npm, Maven, Conan, OCI registry, Cargo, Go modules, NuGet, Helm), so that standard client tools can resolve, download, and verify packages from it.

Source control stores what humans write. Artifact repositories store what machines produce. Separating the two gives a pipeline several properties that are hard to get otherwise:

- **Build once, promote many times.** The binary that passed tests is the same binary that is deployed, not a rebuild from the same commit.
- **Immutability and traceability.** Every artifact has an identity (name, version, digest) linked back to the commit, build, and test evidence that produced it.
- **Dependency isolation.** Builds fetch dependencies from a controlled mirror rather than the public internet, which protects against outages, deleted packages, and malicious uploads.
- **Distribution at fleet scale.** Robots, edge gateways, and simulation farms pull signed, versioned artifacts from a known endpoint.

In robotics and automation, repositories carry extra responsibilities. Deployed artifacts target heterogeneous architectures (amd64, arm64, armv7, microcontrollers), firmware images must be matched to hardware revisions, robots may be offline or on constrained links for long periods, ROS 2 workspaces span hundreds of interdependent packages, and field updates must be verifiable and reversible.

**Note:** Product names, configuration keys, URLs, and limits vary by vendor and version. Verify against current documentation before production use. Items tagged [Inference], [Speculation], or [Unverified] are less certain.

---

### Core Concepts Refresher

- **Artifact:** any file produced by a build or test run that is stored for later use.
- **Package:** an artifact bundled with metadata (name, version, dependencies, architecture, license) in a format understood by a package manager.
- **Repository / registry:** a service or directory exposing packages through a specific protocol. The word "registry" is conventional for container images (OCI registry) and for npm and Cargo.
- **Coordinates:** the identifying tuple of an artifact, such as `group:name:version` in Maven, `name/version@user/channel` in Conan (1.x) or `name/version` in Conan 2, or `name:tag` in an OCI registry.
- **Digest:** a cryptographic hash of content (for example `sha256:...`). Digests are content-addressed identities and cannot be changed without changing the identifier.
- **Tag:** a mutable human-readable pointer (for example `latest`, `1.4`). Tags can be moved to different content, while digests cannot.
- **Semantic versioning (SemVer):** the `MAJOR.MINOR.PATCH` scheme where a major bump signals incompatible API changes, a minor bump signals backward-compatible additions, and a patch bump signals backward-compatible fixes.
- **Immutable release:** a version that, once published, cannot be overwritten or deleted without explicit administrative action.
- **Snapshot / pre-release:** a mutable or ordered-below-release version used during development (for example `1.4.0-dev.7`, Maven `-SNAPSHOT`).
- **Proxy (remote) repository:** a repository that caches content fetched on demand from an upstream source.
- **Hosted (local) repository:** a repository that stores artifacts your organization uploads.
- **Virtual (group) repository:** a single endpoint that aggregates several hosted and proxy repositories behind one URL with a defined resolution order.
- **Promotion:** moving or re-labeling an artifact from one repository or channel to another as it passes quality gates, without rebuilding.
- **SBOM (Software Bill of Materials):** an inventory of the components inside an artifact, in SPDX or CycloneDX format.
- **Provenance:** signed metadata describing how, where, and from what source an artifact was built (for example SLSA provenance attestations).

---

### What Gets Stored: An Artifact Taxonomy for Robotics

| Artifact class | Examples | Typical format / protocol | Notes |
| --- | --- | --- | --- |
| Native libraries and executables | Perception libs, drivers, control daemons | Conan, vcpkg binary cache, raw tarballs, `.deb`/`.rpm` | Must be keyed by OS, architecture, compiler, ABI, build type |
| ROS 2 packages | `ros-jazzy-my-robot-pkg` | `.deb` via APT, or source via bloom/ros_buildfarm | Tied to a ROS distribution and Ubuntu release |
| Container images | Runtime stacks, simulation images, CI toolchain images | OCI registry | Use multi-arch manifest lists |
| Python packages and wheels | Tooling, SDKs, ML inference wrappers | PyPI (wheels per platform tag) | Compiled wheels need `manylinux`/arch tags |
| JavaScript packages | Fleet dashboards, web UIs | npm |  |
| Firmware images | `.elf`, `.bin`, `.hex`, `.uf2`, signed update bundles | Raw/generic repository, OTA server | Key by board, hardware revision, bootloader version |
| OTA update bundles | RAUC, Mender, SWUpdate bundles | Raw or vendor OTA service | Must be signed and often have a manifest |
| Models and datasets | Neural network weights, maps, calibration files | OCI artifacts, generic repository, DVC/LFS remotes | Large, versioned separately from code |
| Simulation assets | World files, robot meshes, scenario libraries | Generic repository, OCI artifacts |  |
| Test and CI outputs | JUnit XML, coverage, ROS bags, logs, traces | CI artifact storage | Short retention, often not "packages" |
| Documentation | Generated API docs, manuals | Static hosting, generic repository |  |
| Supply-chain metadata | SBOMs, signatures, attestations | OCI referrers, sidecar files | Linked to the artifact digest |
| Infrastructure packages | Helm charts, Terraform modules, Ansible collections | OCI registry, dedicated registries | Version fleet configuration like code |

---

### Repository Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="900" height="460" role="img" aria-labelledby="t1">
<title id="t1">Artifact Repository Topology (svg_diagram)</title>
<rect width="900" height="460" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Artifact Repository Topology (svg_diagram)</text>
<rect x="20" y="70" width="170" height="300" rx="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2" />
<text x="105" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0c4a6e">Producers</text>
<text x="105" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">CI build jobs</text>
<text x="105" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Release pipeline</text>
<text x="105" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Firmware builds</text>
<text x="105" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Model training jobs</text>
<rect x="270" y="70" width="360" height="300" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="450" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#064e3b">Artifact Manager</text>
<rect x="290" y="110" width="150" height="50" rx="5" fill="#ffffff" stroke="#059669" />
<text x="365" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Hosted: dev / staging</text>
<text x="365" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">(mutable-ish channels)</text>
<rect x="460" y="110" width="150" height="50" rx="5" fill="#ffffff" stroke="#059669" />
<text x="535" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Hosted: release</text>
<text x="535" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">(immutable, signed)</text>
<rect x="290" y="180" width="150" height="50" rx="5" fill="#ffffff" stroke="#059669" />
<text x="365" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Proxy: public upstreams</text>
<text x="365" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">(PyPI, apt, Docker Hub)</text>
<rect x="460" y="180" width="150" height="50" rx="5" fill="#ffffff" stroke="#059669" />
<text x="535" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Virtual: single URL</text>
<text x="535" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">(ordered resolution)</text>
<rect x="290" y="250" width="320" height="50" rx="5" fill="#ffffff" stroke="#059669" />
<text x="450" y="272" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Metadata: indexes, checksums, SBOMs, signatures</text>
<text x="450" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Access control, retention, replication</text>
<rect x="290" y="315" width="320" height="40" rx="5" fill="#ffffff" stroke="#059669" />
<text x="450" y="340" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">Object storage / filesystem backend</text>
<rect x="710" y="70" width="170" height="300" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="795" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#78350f">Consumers</text>
<text x="795" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Developer machines</text>
<text x="795" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">CI runners</text>
<text x="795" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Simulation farm</text>
<text x="795" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Robots and edge nodes</text>
<text x="795" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">OTA update service</text>
<line x1="190" y1="190" x2="270" y2="190" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="230" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">publish</text>
<line x1="630" y1="190" x2="710" y2="190" stroke="#374151" stroke-width="2" marker-start="url(#arr)" />
<text x="670" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">resolve / pull</text>
<text x="450" y="410" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Consumers talk to one controlled endpoint; public upstreams are reached only through proxy repositories.</text>
<text x="450" y="430" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Storage is typically replicated or cached near edge sites.</text>
</svg>

#### Repository types and resolution order

| Type | Purpose | Example |
| --- | --- | --- |
| Hosted dev | Fast feedback, short retention, overwritable pre-releases | `pypi-dev-local`, `conan-dev` |
| Hosted staging | Candidates that passed tests, awaiting promotion | `debs-staging` |
| Hosted release | Immutable, signed, long retention | `debs-release`, `firmware-release` |
| Proxy | Cache public upstreams and record what was fetched | `pypi-proxy`, `docker-hub-proxy`, `ubuntu-proxy` |
| Virtual | One URL combining hosted and proxy repos in priority order | `pypi-all` |

**Resolution-order warning (dependency confusion).** If a virtual repository lets a public upstream override an internal package of the same name, an attacker can publish a higher-versioned package under your internal name on the public index, and your builds may fetch it. Mitigations include prioritizing internal repositories, excluding internal namespaces from proxy resolution (many managers support "exclude patterns" or "routing rules"), reserving internal names on public indexes, and using namespaces or scoped names (npm scopes, Maven group IDs).

---

### Artifact Lifecycle and Promotion

```mermaid
flowchart LR
    A[Commit] --> B[Build once]
    B --> C[Publish to dev repo with build metadata]
    C --> D[Unit and SIL tests]
    D --> E{Pass?}
    E -- No --> X[Quarantine or expire per retention]
    E -- Yes --> F[Promote to staging]
    F --> G[HIL and integration tests]
    G --> H{Pass?}
    H -- No --> X
    H -- Yes --> I[Sign and attest]
    I --> J[Promote to release repo]
    J --> K[Fleet rollout channels: canary then stable]
    K --> L[Retire or yank superseded versions]
```

**The central principle: build once, promote the same bytes.** Promotion changes *where the artifact is visible* or *which label it carries*, not its content. The artifact's digest stays identical across the dev, staging, and release stages, so any test evidence collected against that digest applies to what is finally deployed.

Ways to implement promotion:

| Mechanism | How it works | Considerations |
| --- | --- | --- |
| Repository-to-repository copy or move | The manager copies the artifact (and metadata) from `staging` to `release` | Preserves the digest; permissions on the target can differ |
| Retagging (containers) | Add the tag `1.4.0` to the already-pushed digest | Pull by digest in deployments for immutability |
| Channel metadata | Same artifact, a "channel" or "suite" field changes (APT suites, Conan remotes, OTA channels) | Fits fleet rollout stages |
| Build-info promotion | A build record with artifacts, dependencies, and test results is promoted as a unit | Supported by some commercial managers |

**Example: container promotion by digest**

```bash
# Resolve the digest of the tested candidate (built from commit abc1234)
DIGEST=$(docker buildx imagetools inspect ghcr.io/example/robot-stack:abc1234 \
          --format '{{json .Manifest.Digest}}' | tr -d '"')

# Promote: add release tags to the same digest, with no rebuild
docker buildx imagetools create \
  -t ghcr.io/example/robot-stack:1.4.0 \
  -t ghcr.io/example/robot-stack:1.4 \
  "ghcr.io/example/robot-stack@${DIGEST}"
```

Deployment manifests should reference `@sha256:...` so a moved tag cannot change what runs on a robot.

---

### Versioning and Naming

#### Version schemes

| Scheme | Example | Use |
| --- | --- | --- |
| SemVer | `2.4.1` | Libraries, APIs, ROS packages |
| SemVer pre-release | `2.5.0-rc.1`, `2.5.0-dev.20261006+gabc1234` | Candidates and development builds |
| CalVer | `2026.10.1` | Fleet releases, applications, OS images |
| Build-number suffix | `2.4.1-17` (Debian revision) | Packaging-level rebuilds |
| Hardware-qualified | `fw-1.8.2-boardrevC` | Firmware keyed to hardware |

Rules that prevent trouble:

- **Never reuse a released version number** for different content. If a release is bad, publish a new version and mark the old one as withdrawn ("yanked" in PyPI and Cargo terminology) so resolvers stop selecting it by default but existing lockfiles still work.
- **Derive versions from tags**, not from manual edits scattered across files (tools such as `setuptools-scm`, `git describe`, or release automation).
- **Encode compatibility in the coordinate** when it matters: for native artifacts include OS, architecture, compiler, and ABI; for ROS include the distribution; for firmware include the board revision.
- **Treat message and interface changes as API changes.** A breaking `.msg` change requires a major version bump (or a new topic or type name) because deployed nodes of different versions communicate.

#### Debian version ordering

APT compares versions with a specific algorithm. For pre-release ordering use the tilde:

```text
1.4.0~rc1  <  1.4.0  <  1.4.0-1  <  1.4.0+hotfix1
```

`~` sorts before everything (including the empty string), which is why release candidates use `~rc1`. Check with `dpkg --compare-versions 1.4.0~rc1 lt 1.4.0 && echo ok`.

---

### Package Format Reference

#### APT repositories (`.deb`)

Used by ROS 2 binary distribution on Ubuntu and by most embedded Linux fleets.

Repository layout (simplified):

```text
pool/main/m/my-robot-pkg/my-robot-pkg_1.4.0-1_arm64.deb
dists/jazzy-stable/InRelease              # signed index (clearsigned)
dists/jazzy-stable/Release
dists/jazzy-stable/main/binary-arm64/Packages.gz
dists/jazzy-stable/main/binary-amd64/Packages.gz
```

Build and publish with `aptly` as an example of a self-managed publisher:

```bash
aptly repo create -distribution=jazzy -component=main robot-staging
aptly repo add robot-staging build/*.deb
aptly snapshot create robot-2026.10.1 from repo robot-staging
aptly publish snapshot -gpg-key="$KEY_ID" -architectures=amd64,arm64 robot-2026.10.1 robot
```

A snapshot is an immutable point-in-time set of packages, which gives reproducible fleet installs. Alternatives include `reprepro`, Pulp, Artifactory, Nexus, and cloud-hosted APT repositories.

Client configuration with a scoped key (avoid the deprecated global `apt-key`):

```bash
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://packages.example.com/keys/robot.gpg | sudo tee /etc/apt/keyrings/robot.gpg >/dev/null

echo "deb [arch=arm64 signed-by=/etc/apt/keyrings/robot.gpg] https://packages.example.com/robot jazzy main" \
| sudo tee /etc/apt/sources.list.d/robot.list
sudo apt-get update && sudo apt-get install -y ros-jazzy-my-robot-pkg
```

On newer Debian and Ubuntu releases the `.sources` (deb822) format is also supported and preferred [verify per release].

**Pinning** controls which source wins when several provide the same package:

```text
# /etc/apt/preferences.d/robot
Package: *
Pin: origin packages.example.com
Pin-Priority: 990
```

**ROS-specific considerations:**

- Official ROS 2 binaries come from the ROS apt repository, built by the ROS build farm, and are tied to a distribution and target Ubuntu release (REP 2000).
- Organizations typically either (a) mirror the ROS repository internally and add their own packages in a second repository, or (b) run their own build farm (`ros_buildfarm`) or a bloom-based release pipeline, producing `.deb` files for each distribution and architecture.
- `bloom` generates Debian packaging metadata from a ROS package, and `rosdep` resolves package dependencies to system packages using a database that can include private rules (`rosdep` source lists).

#### Python packages (PyPI protocol)

```toml
# pyproject.toml (excerpt)
[build-system]
requires = ["setuptools>=68", "setuptools-scm>=8", "wheel"]
build-backend = "setuptools.build_meta"

[project]
name = "acme-robot-sdk"
dynamic = ["version"]
requires-python = ">=3.10"
```

```bash
python -m build                      # produces sdist and wheel in dist/
twine check dist/*
twine upload --repository-url https://pypi.example.com/simple-upload/ dist/*   # endpoint is repository-specific
```

Client configuration (prefer one index with controlled resolution over `--extra-index-url`, which is the usual vector for dependency confusion):

```ini
# pip.conf
[global]
index-url = https://pypi.example.com/simple/
```

Wheel compatibility tags matter: `cp312-cp312-manylinux_2_28_aarch64` identifies interpreter, ABI, and platform. A pure-Python wheel is `py3-none-any`. For ARM robots, ensure the repository holds wheels for the target tag or the install will compile from source, which can fail on a device lacking toolchains.

Lock with hashes for reproducible installs:

```bash
pip-compile --generate-hashes requirements.in -o requirements.txt
pip install --require-hashes -r requirements.txt
```

#### C and C++ packages (Conan, vcpkg)

C++ binaries depend on compiler, standard library, build type, and architecture, so a package is a **family** of binaries keyed by a *package ID* derived from settings and options.

```ini
# ~/.conan2/profiles/jetson-arm64
[settings]
os=Linux
arch=armv8
compiler=gcc
compiler.version=11
compiler.libcxx=libstdc++11
build_type=Release
```

```bash
conan create . --profile:host=jetson-arm64 --profile:build=default
conan upload "acme-control/1.4.0" -r=release-local --confirm
conan install --requires=acme-control/1.4.0 -r=release-local -pr:h=jetson-arm64 -pr:b=default
```

Lockfiles pin the exact dependency graph:

```bash
conan lock create conanfile.py --profile:host=jetson-arm64 --lockfile-out=conan.lock
```

vcpkg offers binary caching (`VCPKG_BINARY_SOURCES`) to files, NuGet feeds, or object storage. Whichever tool is used, **upload only from CI** with a trusted environment so developer machines cannot publish unvetted binaries into shared caches.

#### Container images (OCI registries)

```bash
docker buildx build --platform linux/amd64,linux/arm64 \
  -t registry.example.com/robot/stack:1.4.0 --push .
```

Registry concerns include multi-arch manifest lists, immutable tags for releases, vulnerability scanning, signing (cosign, Notary v2), retention of untagged manifests, pull-through caches for upstream images, and rate limits on public registries (use an authenticated proxy cache to avoid CI failures). Robots on slow links benefit from layer reuse: order Dockerfile layers so frequently changing application layers are small and base layers stay stable across releases.

OCI registries can also store **non-image artifacts** (Helm charts, SBOMs, signatures, models, firmware bundles) using the OCI artifact specification, with `oras` as a common client:

```bash
oras push registry.example.com/robot/fw:1.8.2-revC \
  --artifact-type application/vnd.acme.firmware.v1 \
  firmware.bin:application/octet-stream manifest.json:application/json
oras pull registry.example.com/robot/fw:1.8.2-revC
```

#### Generic (raw) repositories

For firmware, calibration bundles, and tarballs without a dedicated package format, use a generic repository with a **disciplined path convention**:

```text
firmware/<product>/<board-rev>/<version>/firmware-<version>.bin
firmware/<product>/<board-rev>/<version>/firmware-<version>.bin.sha256
firmware/<product>/<board-rev>/<version>/firmware-<version>.bin.sig
firmware/<product>/<board-rev>/<version>/manifest.json
```

A manifest ties the artifact to its provenance:

```json
{
  "name": "mc-firmware",
  "version": "1.8.2",
  "board_revision": "C",
  "min_bootloader": "2.1.0",
  "sha256": "<digest>",
  "git_sha": "<commit>",
  "build_id": "gha-8841234",
  "built_at": "2026-10-06T09:12:44Z",
  "toolchain": "arm-none-eabi-gcc 13.2.1",
  "signing_key_id": "fw-release-2026",
  "hil_report": "reports/hil-8841234.xml"
}
```

#### Language ecosystems at a glance

| Ecosystem | Registry protocol | Lock/pin mechanism | Notes |
| --- | --- | --- | --- |
| Rust (Cargo) | Cargo registry (sparse index) | `Cargo.lock`, `cargo vendor` | Private registries and mirrors supported |
| Go | Go module proxy | `go.sum`, `GOFLAGS=-mod=mod`, `GOPROXY` | `GOPRIVATE` for internal modules |
| Java/Kotlin | Maven repository layout | Gradle/Maven version pins, dependency locking | Group IDs provide namespaces |
| JavaScript | npm registry | `package-lock.json` | Scopes (`@acme/pkg`) for internal packages |
| .NET | NuGet | `packages.lock.json` |  |
| Kubernetes/Helm | OCI or HTTP chart repo | `Chart.lock` | Charts as OCI artifacts |

---

### Publishing from CI

#### GitHub Actions: publish container, package, and metadata

```yaml
name: publish
on:
  push:
    tags: ["v*"]

permissions:
  contents: read

jobs:
  publish:
    runs-on: ubuntu-24.04
    permissions:
      contents: read
      packages: write
      id-token: write          # keyless signing and provenance via OIDC
      attestations: write
    steps:
      - uses: actions/checkout@v4          # pin to a full commit SHA in production
        with:
          persist-credentials: false

      - uses: docker/setup-buildx-action@v3
      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - id: build
        uses: docker/build-push-action@v6
        with:
          context: .
          platforms: linux/amd64,linux/arm64
          push: true
          tags: ghcr.io/${{ github.repository }}:${{ github.ref_name }}
          sbom: true
          provenance: mode=max

      - name: Install cosign
        uses: sigstore/cosign-installer@v3

      - name: Sign image by digest
        run: cosign sign --yes ghcr.io/${{ github.repository }}@${{ steps.build.outputs.digest }}

      - name: Build Python wheel
        run: |
          python -m pip install build twine
          python -m build

      - name: Upload wheel to internal index
        env:
          TWINE_USERNAME: __token__
          TWINE_PASSWORD: ${{ secrets.INTERNAL_PYPI_TOKEN }}
        run: twine upload --repository-url "${{ vars.INTERNAL_PYPI_UPLOAD_URL }}" dist/*
```

Notes:

- Prefer **short-lived credentials via OIDC federation** over long-lived tokens where the registry supports it. [Verify per provider.]
- Publish from a **protected, tag-triggered** workflow, and restrict who can create release tags.
- Sign the **digest**, not a mutable tag.
- `provenance: mode=max` and `sbom: true` instruct BuildKit to attach attestations. Verify current Buildx behavior and attestation formats.

#### Build metadata linking

Record, for every published artifact: commit SHA, CI run URL, build environment (image digest, toolchain versions), dependency lockfile hash, test report references, and the SBOM digest. This chain supports **traceability** (which source produced the binary on this robot?) and **impact analysis** (which deployed artifacts contain library X version Y?).

---

### Dependency Management and Proxying

A **pull-through proxy** is the most valuable early step in artifact management.

Benefits:

- **Availability:** builds survive upstream outages and deleted packages.
- **Speed:** local cache over LAN or within the cloud region.
- **Auditability:** a record of every external component entering the organization.
- **Control:** block specific versions, licenses, or packages with known vulnerabilities, and quarantine new upstream versions for a delay period before allowing use.
- **Rate-limit protection:** one authenticated fetch from upstream rather than hundreds from CI.

Practices:

1. **Route all dependency traffic** (apt, pip, npm, Docker, Cargo, Go, Conan) through the proxy via runner and developer configuration.
2. **Pin and lock.** Lockfiles with hashes make resolution deterministic.
3. **Vendor or mirror critical dependencies** for air-gapped robot deployments and for long-lived products whose upstream may disappear.
4. **Scan on ingest and on a schedule.** A package clean today may be flagged tomorrow, so rescan stored artifacts when vulnerability databases update.
5. **Apply a cool-down** for brand-new upstream releases where policy allows, to reduce exposure to compromised releases. [Inference: delay windows trade freshness for risk reduction and should be tuned per ecosystem.]
6. **Keep a documented exception process** for urgent security updates that must bypass the cool-down.

Example: an `npm` scope pointing at an internal registry while everything else resolves through a proxy:

```ini
# .npmrc
@acme:registry=https://npm.example.com/repository/npm-internal/
registry=https://npm.example.com/repository/npm-all/
```

---

### Security and Supply-Chain Integrity

| Threat | Mechanism | Mitigation |
| --- | --- | --- |
| Dependency confusion | Public package shadows an internal name | Internal namespaces, exclude patterns, single controlled index, reserved public names |
| Typosquatting / malicious packages | Look-alike package names | Allow-lists, proxy review gates, lockfiles with hashes |
| Compromised upstream release | Maintainer account takeover | Cool-down windows, hash pinning, SBOM diff review, provenance verification |
| Tag mutation | `latest` or `1.4` moved to different content | Immutable tags for releases, deploy by digest |
| Tampered artifact in transit or storage | Man-in-the-middle, storage compromise | TLS, checksums, signatures verified on the consumer |
| Stolen publish credentials | Leaked CI token | OIDC short-lived tokens, environment-scoped secrets, least privilege, audit logs |
| Unauthorized publication | Developer machine pushes unreviewed binary | Publish only from CI, branch and tag protection, separate publish identity |
| Unsigned or unverified updates reaching robots | OTA accepts any package | Mandatory signature verification on the device |
| Unknown component inventory | No SBOM | Generate SBOM per artifact and store alongside |
| Key compromise | Signing key theft | Hardware-backed keys (HSM/KMS), key rotation, separate keys per environment, revocation plan |

#### Signing and verification

**Containers and OCI artifacts (cosign):**

```bash
cosign sign --yes registry.example.com/robot/stack@sha256:<digest>
cosign verify \
  --certificate-identity-regexp 'https://github.com/example/robot/.github/workflows/publish.yml@refs/tags/.*' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  registry.example.com/robot/stack@sha256:<digest>
```

Admission policies on fleet orchestrators can then reject unsigned images (for example with Kubernetes policy engines, or a verification step in the robot's update agent).

**Debian repositories:** sign the `Release` file (`InRelease`) with a repository key, distribute the public key through a trusted channel, and configure `signed-by` on clients.

**Firmware and OTA bundles:** use asymmetric signatures (for example Ed25519 or ECDSA P-256), keep the private key in an HSM or KMS, and ensure the **device-side bootloader or update agent verifies** the signature against an embedded or provisioned public key before installing. Include **anti-rollback** protection (a monotonic version counter) so an attacker cannot reinstall an old vulnerable image. Tools and frameworks in this space include Mender, RAUC, SWUpdate, MCUboot, and Uptane-style designs for vehicle fleets [verify scope per project].

**SLSA** (Supply-chain Levels for Software Artifacts) provides a maturity framework for provenance. Higher levels expect that provenance is generated by the build service (not by user-controlled steps) and is difficult to forge. Map your pipeline to a target level and document gaps.

#### SBOM generation and use

```bash
syft packages registry.example.com/robot/stack:1.4.0 -o cyclonedx-json > sbom.cdx.json
grype sbom:sbom.cdx.json --fail-on high
```

Store the SBOM beside the artifact and key it to the artifact digest. When a vulnerability is announced, query SBOMs across releases to find affected versions rather than rebuilding to inspect.

#### Access control

- Separate **read**, **deploy (promote)**, and **publish** permissions. Robots and CI runners get read-only credentials scoped to the repositories they need.
- Use per-fleet or per-device credentials where feasible, so revoking a stolen device token does not break the fleet.
- Audit logging on download and publish events supports incident response.
- Segment internal-only repositories (proprietary controllers, calibration data) from partner-facing ones.

---

### Retention, Storage, and Cost

```mermaid
flowchart TD
    A[New artifact published] --> B{Which class?}
    B -- PR or branch build --> C[Retain 7 to 30 days]
    B -- Main branch snapshot --> D[Retain last N versions]
    B -- Release candidate --> E[Retain until release plus grace period]
    B -- Production release --> F[Retain per product support lifetime]
    C --> G[Garbage collect]
    D --> G
    E --> G
    F --> H[Archive tier after inactive period]
    G --> I[Reclaim unreferenced blobs]
```

| Artifact class | Suggested retention policy (example, tune per product and compliance needs) |
| --- | --- |
| PR / feature-branch builds | Days to a few weeks |
| Main-branch snapshots | Keep the last N builds, plus any referenced by a release candidate |
| Release candidates | Until the release ships plus a grace period |
| Production releases | At least the supported lifetime of the product and fleet, often years |
| Test outputs and bags | Short by default, with failures retained longer |
| Safety-relevant evidence | As required by the applicable standard and contracts |

Storage cost estimate for retained artifacts. If each build produces $a$ bytes, there are $b$ builds per day, and the average retention is $d$ days, then steady-state stored volume (ignoring deduplication) is approximately:

$$V \approx a \cdot b \cdot d$$

**Example:** 1.2 GB per build, 40 builds per day, 14 days of retention gives $V \approx 1.2 \times 40 \times 14 = 672$ GB. Content-addressed storage with layer and blob deduplication reduces this considerably for container images [Inference: savings depend on layer sharing].

Operational practices:

- **Garbage collection** removes unreferenced blobs. Container registries often require a separate GC step after deleting tags or manifests, so schedule and test it, because GC on a live registry can be disruptive on some implementations.
- **Never delete artifacts that deployed robots may still need** (for example a base image layer required for delta updates or rollback).
- **Tier storage:** hot (recent), warm, cold or archive for old releases.
- **Quotas** per team or project prevent runaway growth.
- **Backups and disaster recovery:** the release repository is part of your recovery plan, because you must be able to rebuild or roll back the fleet. Test restore procedures, and replicate release repositories across regions or sites.

---

### Distribution to Robots and Edge Sites

Constraints specific to robotics:

- **Intermittent or low-bandwidth connectivity** (cellular, warehouse Wi-Fi dead zones).
- **Large fleets** pulling the same update simultaneously.
- **Air-gapped or isolated networks** in industrial environments.
- **Limited device storage** that may not fit two full images plus caches.
- **Safety requirements** to apply updates only in safe states.

```mermaid
flowchart TD
    A[Central release repository] --> B[Regional replica or edge cache]
    B --> C[Site-local mirror or pull-through cache]
    C --> D1[Robot 1]
    C --> D2[Robot 2]
    C --> D3[Robot N]
    A -. signed manifest .-> E[Update orchestrator]
    E -->|assign channel and rollout wave| D1
    E -->|assign channel and rollout wave| D2
    D1 -->|health report| E
    D2 -->|health report| E
```

Patterns:

| Pattern | Description | Benefit |
| --- | --- | --- |
| **Edge caches / site mirrors** | A local server per facility caches artifacts after the first pull | Saves bandwidth, tolerates WAN outages |
| **Replication** | Release repos replicated to regional instances | Locality and resilience |
| **Delta updates** | Transfer only binary differences (rsync-style, `bsdiff`, OSTree, container layer reuse) | Lower data use on cellular links |
| **A/B (dual-slot) updates** | Write the new image to an inactive partition and switch atomically, with rollback on failed boot | Safe, reversible updates |
| **Staged rollout channels** | `canary` → `beta` → `stable`, with metrics gating promotion | Limits blast radius |
| **Offline bundles** | A signed archive containing artifacts and the manifest, installed from USB or local network | Air-gapped sites |
| **Pull-based agents** | Robots poll a manifest endpoint and pull when conditions allow | Works behind NAT and firewalls, no inbound ports |
| **Maintenance windows and safe-state checks** | Agents install only when the robot is docked or idle | Prevents mid-task disruption |

Update manifest example consumed by a device agent:

```json
{
  "channel": "stable",
  "release": "2026.10.1",
  "components": [
    {"name": "robot-stack", "type": "oci", "ref": "registry.example.com/robot/stack@sha256:<digest>"},
    {"name": "mc-firmware", "type": "file", "url": "https://updates.example.com/fw/1.8.2/revC/firmware.bin",
     "sha256": "<digest>", "min_bootloader": "2.1.0"}
  ],
  "constraints": {"hardware_revisions": ["C", "D"], "requires_safe_state": true},
  "signature": "<detached signature over canonical manifest>"
}
```

The agent must verify the manifest signature, check constraints against the device's hardware revision and current version, download and verify each component's digest, install to the inactive slot, reboot into it, run a health check, and either commit or roll back.

**Compatibility matrix.** A release is a *set* of versions that must work together (application stack, firmware, interface definitions, calibration data). Define compatibility rules in the manifest, and test the combinations you ship in HIL and simulation, since version skew across a fleet during a staged rollout is guaranteed to occur.

---

### Reproducibility and Rebuild Policy

- **Pin everything:** base image digests, compiler and toolchain versions, dependency lockfiles, and the build container image.
- **Record the build environment** in build metadata.
- **Reproducible builds:** where feasible, make builds bit-for-bit reproducible (fixed timestamps via `SOURCE_DATE_EPOCH`, normalized file ordering, `-ffile-prefix-map`, no embedded absolute paths). [Inference] Full reproducibility across different machines requires controlling the complete toolchain and is not guaranteed by default. Treat it as a goal to measure, for example by building twice on different runners and comparing digests.
- **Never rebuild a released version.** If a rebuild is unavoidable (for example a toolchain fix), assign a new version.
- **Archive source and build inputs** for long-lived products, because upstream sources and package indexes can disappear, and licensing may require providing source for some components.

---

### Repository Platforms

| Platform | Notes |
| --- | --- |
| **JFrog Artifactory** | Universal manager, many package types, virtual/remote/local repos, build-info promotion; commercial with free tiers [verify current offerings] |
| **Sonatype Nexus Repository** | Many formats, proxy/hosted/group model, community and commercial editions |
| **GitHub Packages / Container Registry** | Integrated with GitHub identity and Actions; supports containers, npm, Maven, NuGet, RubyGems [verify supported formats] |
| **GitLab Package and Container Registry** | Integrated per project and group, with dependency proxy for upstream images |
| **Cloud registries** (AWS ECR/CodeArtifact, Google Artifact Registry, Azure Container Registry/Artifacts) | Managed, IAM-integrated, regional replication options |
| **Harbor** | Open-source container registry with scanning, replication, and policy |
| **Pulp** | Open-source content management for RPM, APT, containers, Python, and more |
| **aptly / reprepro** | Focused Debian repository publishers |
| **devpi, Verdaccio, Gitea/Forgejo packages, Cloudsmith** | Lightweight or hosted options for specific ecosystems |
| **Plain object storage + CDN** | Simple, cheap hosting for static repository layouts (APT, firmware) with signing done at publish time |

[Inference] Selection criteria usually include: required formats, self-hosted versus managed, identity integration, replication and offline needs, policy and scanning features, cost at expected storage and egress volume, and vendor lock-in risk. A common robotics setup combines a general-purpose manager for dependencies and CI artifacts with a specialized OTA system for fleet delivery.

---

### Observability and Governance

Track:

- **Download and publish rates** per repository, and failed-request rates.
- **Cache hit ratio** on proxy repositories. A falling ratio suggests misconfiguration or cache eviction.
- **Storage growth** per repository and per team.
- **Time from commit to published artifact** and from publication to fleet adoption.
- **Version distribution across the fleet** (which robots run which release), to detect stragglers.
- **Vulnerability exposure:** count of deployed artifacts with known critical issues, and time-to-remediate.
- **Provenance coverage:** share of artifacts with a valid signature, SBOM, and attestation.

Governance policies worth defining: who may publish to each repository, required checks before promotion, naming and versioning rules, retention classes, license allow/deny lists, exception handling, and ownership for each repository.

---

### Troubleshooting

| Symptom | Likely cause | Check / fix |
| --- | --- | --- |
| `409 Conflict` or "already exists" on upload | Immutable release repo rejecting a republished version | Bump the version, never overwrite released artifacts |
| Wrong package version resolved | Virtual repo order, an upstream with a higher version, or an unpinned requirement | Inspect resolution order, add exclusion rules, use lockfiles |
| Install fails on ARM with compile errors | No prebuilt wheel/binary for the target platform tag | Publish arch-specific wheels or packages, or provide build toolchains |
| `GPG error: ... NO_PUBKEY` or `not signed` (APT) | Missing or mis-scoped repository key | Install the key under `signed-by`, confirm it matches the `InRelease` signature |
| `Hash Sum mismatch` (APT) | Index and pool out of sync, or a cache served stale metadata | Republish the snapshot, purge proxy caches, retry `apt-get update` |
| Robot pulls a different image than tested | Deployment used a mutable tag | Deploy by digest, make release tags immutable |
| Registry returns `429 Too Many Requests` from a public upstream | Anonymous pulls rate-limited | Authenticate through a pull-through proxy and cache |
| Disk full on the repository server | No retention policy or GC not run | Apply retention, run GC, monitor growth, add quotas |
| Tag deleted but storage not reclaimed | Registry GC not executed, blobs still referenced | Run the registry's garbage-collection procedure during a maintenance window |
| Signature verification fails on the device | Wrong key provisioned, key rotation not propagated, or manifest changed after signing | Verify the key ID, sign the canonical form, plan staged key rotation |
| CI publish step fails with auth errors | Expired token, wrong scope, or OIDC trust policy mismatch | Check token scope and trust conditions, and use short-lived credentials |
| Conan/vcpkg rebuilds everything every time | Package ID differs due to setting or option mismatch | Compare profiles, align compiler/libc++ settings, inspect the package ID |
| Slow downloads on cellular links | Full image transfer for every update | Delta updates, layer reuse, edge caches |
| Rollback impossible | Old versions garbage collected | Protect versions referenced by the fleet manifest from deletion |
| Duplicate packages with different digests for the "same" version | Rebuilt after release, non-reproducible build | Enforce immutability, investigate nondeterminism |
| Dependency vulnerability found after release | No SBOM or inventory | Generate SBOMs at build time, index them, and scan stored artifacts regularly |

---

**Key Points**

- Artifact and package repositories store the machine-produced outputs of a pipeline, including packages, containers, firmware, models, SBOMs, and attestations, and serve them through protocol-specific endpoints with access control and retention.
- The core principle is **build once, promote the same bytes**: promotion moves an artifact between repositories or channels without changing its digest, so test evidence stays valid through to deployment.
- Use **hosted, proxy, and virtual** repositories deliberately. Route all dependency traffic through a controlled proxy to gain availability, auditability, and policy control, and configure resolution order to prevent dependency confusion.
- Identify artifacts by **immutable digests** and treat tags as mutable pointers. Deploy by digest, never reuse released version numbers, and use withdrawal ("yank") rather than overwriting.
- Choose version schemes (SemVer, CalVer, Debian revisions) that encode compatibility, including architecture, ROS distribution, and hardware revision where relevant.
- Match the repository format to the artifact: APT for ROS and Linux fleets, wheels with correct platform tags for Python, Conan or vcpkg binary packages keyed by settings, OCI registries for containers and OCI artifacts, and disciplined generic repositories with manifests for firmware.
- Secure the supply chain with signed artifacts, SBOMs, provenance attestations, OIDC short-lived credentials, CI-only publishing, hardware-backed signing keys, and **device-side verification with anti-rollback** for firmware and OTA updates.
- Plan retention, garbage collection, quotas, replication, and backups, and never delete versions that deployed robots or rollback plans still depend on.
- Distribute to fleets with edge caches, replication, delta updates, A/B slots, staged channels, offline bundles, and compatibility matrices that account for version skew.
- Measure repository health through cache hit ratio, storage growth, provenance coverage, fleet version distribution, and vulnerability exposure.

**Conclusion**

Artifact and package repositories are the system of record between "the pipeline built it" and "the robot runs it." A well-designed repository layer makes releases reproducible, traceable, and reversible: every deployed binary has a digest, a signed provenance trail, an SBOM, and test evidence attached. For robotics teams, the added requirements of multi-architecture targets, firmware and hardware-revision pairing, intermittent connectivity, and safety-relevant update behavior make disciplined repository design and promotion workflows a foundation of reliable fleet delivery rather than a back-office convenience.

**Related Topics**

- Multi-architecture container builds and OCI manifest lists
- Software supply-chain security: SBOM, SLSA provenance, and artifact signing with cosign
- Over-the-air update systems for robot fleets (Mender, RAUC, SWUpdate, MCUboot, Uptane)
- ROS 2 release tooling: bloom, rosdep, ros_buildfarm, and REP 2000 platform support
- Conan 2, vcpkg, and binary compatibility management for C++
- Dependency confusion, typosquatting, and package-ingestion policy
- Reproducible builds and build attestation
- Semantic versioning, interface compatibility, and message schema evolution
- Fleet rollout strategies: canary releases, staged waves, and automatic rollback
- Registry operations: replication, garbage collection, backup, and disaster recovery