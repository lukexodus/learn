## Reproducible Builds


### Overview

A **reproducible build** is a build process that, given the same source code, the same declared build environment, and the same build instructions, produces **bit-for-bit identical** output artifacts, regardless of who builds them, when, or on which machine. The definition adopted by the Reproducible Builds project is that a build is reproducible if independent parties can recreate identical artifacts from the same inputs.

This differs from two related properties:

| Property | Meaning | Example |
| --- | --- | --- |
| **Repeatable** | The same person on the same machine gets the same result | Two consecutive builds in one working directory |
| **Reproducible** | Independent parties on different machines get identical artifacts | CI runner and an auditor's laptop produce equal SHA-256 digests |
| **Hermetic** | The build depends only on declared inputs (no ambient host state) | Sandboxed Bazel or Nix build |
| **Deterministic (tool)** | A single tool gives the same output for the same input | A compiler emitting identical object files |

Hermeticity is a strong *enabler* of reproducibility, but neither implies the other. A hermetic build can still embed a timestamp, and a reproducible build can still read undeclared files if they happen not to vary.

In robotics and automation software (motion controllers, safety PLC logic, perception services, firmware, and fleet images), reproducibility matters because:

- **Incident analysis**: a field failure must be traceable to an exact binary that can be rebuilt from a release tag.
- **Safety and certification**: standards such as ISO 26262, IEC 61508, IEC 62304, and ISO 13849 expect controlled, repeatable toolchains and configuration management. [Inference] Independent rebuild capability strengthens the evidence, though the standards do not necessarily mandate bit-for-bit reproducibility.
- **Supply-chain trust**: independent rebuilds can detect a compromised build server or tampered dependency.
- **Fleet consistency**: identical artifacts across thousands of robots simplify rollout, rollback, and cache reuse.
- **Efficient caching**: remote build caches (Bazel, Nix, ccache) hit more often when outputs and cache keys are stable.

**Key Points**

- Reproducibility requires controlling **inputs** (source, dependencies, toolchain) and eliminating **non-determinism** (time, paths, ordering, randomness).
- It is a spectrum. Many teams aim first for "same artifact from the same CI image", then for cross-machine and cross-organization reproducibility.
- Behavior of specific compilers, linkers, and packaging tools varies by version and flags, so verify empirically in your pipeline.

### The Reproducibility Model

A build can be viewed as a function of everything it reads:

$$\text{Artifact} = B(\text{Source},\ \text{Deps},\ \text{Toolchain},\ \text{Env},\ \text{Flags},\ \text{Path},\ \text{Time},\ \text{Order},\ \text{Randomness})$$

A build is reproducible when every argument that can vary between builders is either **fixed** (pinned or normalized) or **excluded** from the output. The *build environment* (toolchain, container image, environment variables) is often treated as an explicit part of the build's input, recorded in a **buildinfo** file so others can reconstruct it.

Two verification approaches exist:

| Approach | Description |
| --- | --- |
| **Rebuild-and-compare** | Build twice (ideally on different machines/paths/times) and compare digests |
| **Verification against a published artifact** | An independent party rebuilds from source and compares to the vendor's binary |

```mermaid
flowchart TD
    A[Source at a commit] --> R[Reproducible build process]
    B[Pinned dependencies: lockfiles and hashes] --> R
    C[Pinned toolchain: container digest or hermetic toolchain] --> R
    D[Normalized environment: TZ, LANG, umask, paths] --> R
    E[SOURCE_DATE_EPOCH: fixed timestamp] --> R
    R --> F[Artifact digest X]
    A --> R2[Independent builder]
    B --> R2
    C --> R2
    D --> R2
    E --> R2
    R2 --> G[Artifact digest Y]
    F --> H{X equals Y?}
    G --> H
    H -- yes --> I[Reproducible: publish digest and provenance]
    H -- no --> J[Diagnose with diffoscope]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 290" width="720" height="290" role="img" aria-labelledby="t7">
<title id="t7">Sources of Build Variance (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Sources of Build Variance (svg_diagram)</text>
<rect x="20" y="45" width="150" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="67" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Timestamps</text>
<rect x="20" y="90" width="150" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Absolute build paths</text>
<rect x="20" y="135" width="150" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="157" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">File ordering</text>
<rect x="20" y="180" width="150" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Locale, timezone</text>
<rect x="20" y="225" width="150" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="247" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Randomness, UUIDs</text>
<rect x="270" y="110" width="180" height="70" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="140" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Build process</text>
<text x="360" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">compile, link, package</text>
<rect x="550" y="110" width="150" height="70" rx="8" fill="#fee2e2" stroke="#991b1b" />
<text x="625" y="140" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Differing bytes</text>
<text x="625" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">digest mismatch</text>
<line x1="170" y1="62" x2="270" y2="135" stroke="#111" stroke-width="1.5" />
<line x1="170" y1="107" x2="270" y2="140" stroke="#111" stroke-width="1.5" />
<line x1="170" y1="152" x2="270" y2="145" stroke="#111" stroke-width="1.5" />
<line x1="170" y1="197" x2="270" y2="152" stroke="#111" stroke-width="1.5" />
<line x1="170" y1="242" x2="270" y2="158" stroke="#111" stroke-width="1.5" />
<line x1="450" y1="145" x2="550" y2="145" stroke="#111" stroke-width="2" />
</svg>

### Sources of Non-Reproducibility

| Source | How it enters the artifact | Typical fix |
| --- | --- | --- |
| **Timestamps** | `__DATE__` / `__TIME__` macros, build dates in version strings, file mtimes inside archives, PE/ELF/`.pyc` headers, `ar` and `tar` metadata | Set `SOURCE_DATE_EPOCH`, avoid the macros, normalize archive mtimes |
| **Build paths** | Absolute paths in debug info (`DW_AT_comp_dir`), `__FILE__`, assertion messages, RPATHs | `-ffile-prefix-map`, `-fdebug-prefix-map`, build in a fixed directory (for example, in a container) |
| **File ordering** | Directory listing order, `glob()` results, hash-map iteration order, parallel link order | Sort inputs, deterministic build rules, stable archive tools |
| **Archive metadata** | UID/GID, user and group names, permissions, mtimes in `tar`, `zip`, `.deb`, `.whl` | Normalize owner (`--owner=0 --group=0 --numeric-owner`), `--sort=name`, `--mtime` |
| **Locale and timezone** | Sort order and formatting differ by `LANG`, `LC_ALL`, `TZ` | `LC_ALL=C`, `TZ=UTC` |
| **Randomness** | Random seeds, temporary file names, UUIDs, ASLR-derived values baked in, hash randomization (`PYTHONHASHSEED`) | Fixed seeds, deterministic naming, `PYTHONHASHSEED=0` |
| **Parallelism** | Race-dependent output order, non-deterministic link inputs | Deterministic scheduling, sorted inputs, avoid shared mutable state in generators |
| **Toolchain variance** | Different compiler, linker, or library versions | Pin toolchain via container digest, hermetic toolchain, or Nix |
| **Environment variables** | Variables leaked into outputs (`USER`, `HOSTNAME`, `HOME`, `PATH`) | Clean environment (`env -i`), record required variables only |
| **Network fetches at build time** | Content changes between builds | Vendor or mirror inputs, verify hashes, disable network in sandbox |
| **Embedded VCS or host info** | Git hash is fine (deterministic), but `git describe --dirty` or hostname is not | Use clean-tree checks, avoid hostname and username |
| **Link-time and PGO/LTO nondeterminism** | Some LTO and profile-guided setups are sensitive to input order or profile data | Fix profile files, deterministic LTO settings, verify empirically [version-dependent] |
| **Code generators** | Generated code with timestamps, dict-order iteration, or random identifiers | Fix generators to sort keys and omit timestamps |
| **Compressed data** | Compression level or library version differences | Pin compressor version and parameters |

### Core Controls

#### `SOURCE_DATE_EPOCH`

`SOURCE_DATE_EPOCH` is a de facto standard environment variable holding a UNIX timestamp (seconds since 1970-01-01 UTC). Build tools that honor it use that value instead of the current time when embedding dates or setting file mtimes.

```bash
# Derive from the last commit for stable, meaningful values
export SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
export TZ=UTC
export LC_ALL=C
```

Support varies by tool. GCC and Clang use it for `__DATE__` and `__TIME__` (GCC 7 and newer honors it for those macros [version-dependent]), and many packaging tools (Debian tooling, Python `wheel`, `zip` variants, Sphinx, and others) support it. Tools that do not support it need explicit flags or post-processing.

#### Path Normalization

```bash
# GCC and Clang
CFLAGS="-ffile-prefix-map=$PWD=/src -fdebug-prefix-map=$PWD=/src -fmacro-prefix-map=$PWD=/src"
CXXFLAGS="$CFLAGS"

# Also forbid the timestamp macros so accidental use fails loudly
CFLAGS="$CFLAGS -Wdate-time -Werror=date-time"
```

`-ffile-prefix-map` combines `-fdebug-prefix-map` and `-fmacro-prefix-map` in one flag on compilers that support it (GCC 8+, Clang 10+ [version-dependent]). Also strip or normalize paths in RPATH/RUNPATH and in generated build metadata.

An alternative to prefix maps is building in a **fixed path** inside a container (for example, always `/build/src`), so absolute paths are identical for everyone.

#### Deterministic Archives

```bash
# Reproducible tarball
tar --sort=name \
    --mtime="@${SOURCE_DATE_EPOCH}" \
    --owner=0 --group=0 --numeric-owner \
    --pax-option=exthdrs=invalid,delete=atime,delete=ctime \
    -cf - stage/ | gzip -n -9 > robot-release.tar.gz

# Reproducible zip-style content (example using Python's zipfile, sorted and fixed timestamps)
python3 - <<'PY'
import os, zipfile, time
epoch = int(os.environ["SOURCE_DATE_EPOCH"])
ts = time.gmtime(epoch)[:6]
with zipfile.ZipFile("out.zip", "w", zipfile.ZIP_DEFLATED) as z:
    for root, dirs, files in os.walk("stage"):
        dirs.sort()
        for f in sorted(files):
            p = os.path.join(root, f)
            info = zipfile.ZipInfo(os.path.relpath(p, "stage"), date_time=ts)
            info.external_attr = 0o644 << 16
            with open(p, "rb") as fh:
                z.writestr(info, fh.read(), compress_type=zipfile.ZIP_DEFLATED)
PY
```

`gzip -n` omits the filename and timestamp from the header. ZIP timestamps have a minimum representable date (1980), so `SOURCE_DATE_EPOCH` values earlier than that are clamped by many tools.

#### Sorting and Ordering

- Sort file lists explicitly (`find ... -print0 | sort -z`), never rely on filesystem order.
- In Python generators, iterate over `sorted(dict.items())` when output order matters, and set `PYTHONHASHSEED=0` if any hash-order dependence remains.
- In build systems, prefer declared source lists over unsorted wildcards. Meson and Bazel keep listed order, and CMake's `file(GLOB ...)` returns results in an order that should be sorted with `list(SORT ...)` if it influences output.

### Toolchain and Environment Pinning

A reproducible build needs the **same tools**. Options, from lightest to strongest:

| Method | Description | Strength | Notes |
| --- | --- | --- | --- |
| Container image pinned by digest | `FROM ubuntu@sha256:<digest>` plus pinned package versions or a snapshot | Moderate | Package indexes drift unless a snapshot or mirror is used |
| Distribution snapshot repositories | Frozen archive of a distro at a date | Moderate to high | Availability and retention vary by distribution |
| Hermetic toolchain (Bazel, Buck2) | Compiler and sysroot downloaded as checksummed artifacts | High | Requires toolchain configuration |
| Nix / Guix | Every input is content-addressed and built in a sandbox | Very high | Learning curve, ecosystem friction |
| Yocto / Buildroot | Whole-image builds from pinned recipes and sources | High for embedded images | Requires pinned layers and source mirrors |

```dockerfile
# Builder image pinned by digest; packages pinned or drawn from a snapshot
FROM ubuntu:22.04@sha256:<digest>

ARG SNAPSHOT_DATE=20250101T000000Z
# [Inference] Use a snapshot mirror or internal archive so package versions cannot drift
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      build-essential=12.9ubuntu3 cmake=3.22.1-1ubuntu1.22.04.2 ninja-build \
 && rm -rf /var/lib/apt/lists/*

ENV TZ=UTC LC_ALL=C
WORKDIR /build/src
```

The specific package versions above are illustrative and must match what your archive or snapshot serves.

**Dependency layer**: use lockfiles with hashes (Python `--require-hashes`, `Cargo.lock` with `--locked`, Conan lockfiles, vcpkg baselines, `flake.lock`, Bazel `MODULE.bazel.lock`), and fetch through a private mirror so upstream removal cannot break a rebuild.

### Reproducibility by Build System and Language

#### C and C++ with CMake, Ninja, or Meson

```bash
export SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
export TZ=UTC LC_ALL=C

cmake -S . -B /build/out -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_C_FLAGS="-ffile-prefix-map=$PWD=/src -Werror=date-time" \
  -DCMAKE_CXX_FLAGS="-ffile-prefix-map=$PWD=/src -Werror=date-time" \
  -DCMAKE_EXE_LINKER_FLAGS="-Wl,--build-id=sha1"
cmake --build /build/out
```

Points to note:

- `-Wl,--build-id=sha1` makes the ELF build ID a hash of the output content instead of a random or time-based value (behavior depends on the linker).
- Use `ar` in deterministic mode (`ar D` or `ar --enable-deterministic-archives`, which many distributions enable by default) so static libraries omit timestamps and ownership.
- Avoid embedding `__DATE__`, `__TIME__`, or wall-clock time. Prefer embedding the Git commit hash and `SOURCE_DATE_EPOCH`-derived value.
- Link-Time Optimization and multithreaded linking can affect determinism in some toolchain versions, so verify.
- Meson provides `-Db_pch` and other options that can affect output. It generally supports reproducible builds when the toolchain does [Unverified: confirm in your Meson and compiler versions].

**Example**: embedding version info deterministically

```cmake
execute_process(COMMAND git rev-parse --short=12 HEAD
                OUTPUT_VARIABLE GIT_SHA OUTPUT_STRIP_TRAILING_WHITESPACE)
configure_file(version.h.in version.h @ONLY)   # contains GIT_SHA, not a timestamp
```

#### Rust

```bash
export SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
RUSTFLAGS="--remap-path-prefix=$PWD=/src --remap-path-prefix=$HOME/.cargo=/cargo" \
  cargo build --release --locked
```

- `--locked` ensures `Cargo.lock` is used as-is.
- `--remap-path-prefix` removes absolute paths from panic messages and debug info.
- Rust builds are commonly reproducible with pinned toolchain (`rust-toolchain.toml`) and remapped paths. Build scripts (`build.rs`) that embed time or environment data break this.
- Vendor dependencies (`cargo vendor`) for offline, verifiable inputs.

#### Python

- Wheels and `.pyc` files may contain timestamps. Set `SOURCE_DATE_EPOCH`, and consider `PYTHONHASHSEED=0` and `PYTHONDONTWRITEBYTECODE=1` where appropriate.
- Build wheels in a clean environment with pinned build backends (`pyproject.toml` `[build-system] requires` with exact versions).
- Compare wheels by unpacking and diffing, because the zip container may differ even when file contents match.

```bash
export SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
python -m pip wheel --no-deps --no-build-isolation -w dist/ .
```

`--no-build-isolation` requires you to install and pin build backends yourself, which is typically the point in a locked environment.

#### Java, Go, and Others (Brief)

- **Go**: builds are largely reproducible with `-trimpath` and a pinned toolchain (`go build -trimpath`), and VCS stamping (`-buildvcs`) can be controlled.
- **Java/Maven/Gradle**: set a fixed `project.build.outputTimestamp` and use reproducible archive tasks.
- These are outside the core robotics stack but frequently appear in tooling and fleet back-ends.

#### ROS 2 and colcon

ROS 2 packages built with `ament_cmake` inherit CMake reproducibility properties. Practical steps:

- Build in a container with a pinned ROS 2 base image and a fixed workspace path.
- Pin source repositories with a `.repos` file using full commit hashes.
- Pass path-prefix flags through `--cmake-args -DCMAKE_CXX_FLAGS=...`.
- Generated code (`rosidl` typesupport, Python generators) may embed paths or ordering. Test with a rebuild-and-compare step.
- Debian packaging via `bloom` and `dpkg-buildpackage` can leverage Debian's reproducible-builds tooling (`SOURCE_DATE_EPOCH`, `dh` compat behaviors). [Unverified: full reproducibility of every ROS 2 package is not guaranteed and depends on each package's build scripts.]

#### Bazel

Bazel targets hermetic, reproducible outputs by construction (sandboxing, explicit inputs), and provides tooling for verification:

```bash
bazel build //motion:controller --config=release --nostamp
sha256sum bazel-bin/motion/controller > first.sha
bazel clean --expunge
bazel build //motion:controller --config=release --nostamp
sha256sum -c first.sha
```

`--nostamp` (the default) avoids embedding volatile workspace-status values. Stamping (`--stamp`) is for release targets that intentionally embed version data, and those values should themselves be deterministic (commit hash and `SOURCE_DATE_EPOCH`, not wall-clock time). Remote caching relies on stable action digests, so non-determinism reduces cache hit rates.

#### Nix and Guix

In Nix, every derivation builds in a sandbox with a fixed timestamp (files in the store carry mtime 1) and no network access. Nix provides `nix build --rebuild` and `--check` options to rebuild and compare outputs:

```bash
nix build .#controller
nix build .#controller --rebuild          # rebuild and fail if the output differs
```

Community reports and nixpkgs statistics show a high fraction of reproducible packages, but reproducibility is not guaranteed for every derivation [Unverified: current percentages change over time].

#### Embedded Firmware

- Pin the cross toolchain (`arm-none-eabi-gcc`) by exact version and archive it with the release.
- Use `-ffile-prefix-map`, avoid `__DATE__`/`__TIME__`, and fix the linker script and map handling.
- Beware of **CRC/checksum and signature steps**: signing with random nonces (ECDSA) produces different signatures each time, so compare *unsigned* images for reproducibility, then verify signatures separately.
- Bootloader and OTA image generators should embed no wall-clock timestamps.
- Record the hex/bin digest and the ELF build ID together in release metadata.

#### Yocto and Buildroot Images

Yocto supports reproducible builds with `SOURCE_DATE_EPOCH` derived from recipes or the last commit, and provides reproducibility test targets and configuration (for example, `reproducible_build` class support and a `selftest` for reproducibility [version-dependent]). Buildroot provides `BR2_REPRODUCIBLE=y`. In both, pin layers or the Buildroot tree by commit, and mirror source downloads (`PREMIRRORS`, `BR2_PRIMARY_SITE`).

### Verification and Diagnosis

#### Verification Workflow

1. **Build A** in environment 1 (for example, CI).
2. **Build B** in a different environment: different hostname, username, working directory (or the same fixed one), time, and CPU count.
3. **Compare digests**. If they match, record the digest and provenance.
4. **If they differ**, diagnose with `diffoscope`, which recursively unpacks archives, disassembles binaries, and shows human-readable differences.

```bash
sha256sum build_a/controller build_b/controller

# Deep comparison of two artifacts or directories
diffoscope build_a/robot-release.tar.gz build_b/robot-release.tar.gz \
  --html report.html
```

Useful additional tools:

| Tool | Use |
| --- | --- |
| `diffoscope` | In-depth comparison of archives, binaries, images, and documents |
| `strip-nondeterminism` | Post-process archives (jar, zip, gzip, ar, pyc) to normalize known metadata |
| `reprotest` | Automatically varies environment aspects (time, path, locale, user, file ordering, kernel version) across two builds to reveal hidden dependencies |
| `readelf -n`, `objdump -s` | Inspect ELF notes (build IDs) and sections |
| `faketime`, `disorderfs` | Simulate different clocks and filesystem ordering to reveal sensitivity |
| `strings -a` | Find embedded paths, dates, hostnames |

```bash
# Detect environment sensitivity by varying build conditions
reprotest 'sh ./ci/build.sh' 'out/controller'

# Look for leaked build paths or hostnames
strings -a build_a/controller | grep -E "/home/|/tmp/|$(hostname)"
```

#### Interpreting Differences

| Where the diff is | Likely cause |
| --- | --- |
| `.comment`, `.note.gnu.build-id` | Toolchain version differs, or build ID derived from non-content data |
| `.debug_*` sections | Absolute paths (`DW_AT_comp_dir`), differing compilation directories |
| `.rodata` strings | `__DATE__`, `__TIME__`, `__FILE__`, hostnames, version strings |
| Archive headers (tar, ar, zip) | mtime, uid/gid, ordering |
| Symbol order in a static library or link map | Nondeterministic file ordering or parallel link inputs |
| `.pyc`, jar manifest | Timestamps and paths |
| Compressed blobs only | Compressor version or level differs |

#### CI Gate Example

```bash
#!/usr/bin/env bash
set -euo pipefail

export SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
export TZ=UTC LC_ALL=C

build() {
  local out="$1"
  rm -rf "$out"
  cmake -S . -B "$out" -G Ninja -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_CXX_FLAGS="-ffile-prefix-map=$PWD=/src -Werror=date-time"
  cmake --build "$out"
}

build /tmp/build1
build /tmp/build2

if ! cmp /tmp/build1/controller /tmp/build2/controller; then
  echo "Non-reproducible build detected" >&2
  diffoscope /tmp/build1/controller /tmp/build2/controller || true
  exit 1
fi
sha256sum /tmp/build1/controller | tee controller.sha256
```

Note that the two builds use different output directories, so the script also validates that build directory paths do not leak into the binary (thanks to the prefix maps).

### Provenance, Attestation, and Transparency

Reproducibility proves that a rebuild *can* match. **Provenance** records how an artifact *was* built so others can check it.

| Mechanism | Purpose |
| --- | --- |
| **SBOM** (SPDX, CycloneDX) | Inventory of components and versions in the artifact |
| **SLSA provenance** (in-toto attestation) | Signed statement of source, builder, build parameters, and output digests. SLSA defines increasing assurance levels [version-dependent: check the current specification]. |
| **Sigstore (cosign)** | Signing and verifying artifacts and attestations, with a transparency log |
| **Buildinfo files** | Debian-style record of the exact build environment (packages and versions) |
| **Signed release manifests** | Listing of artifact digests, signed with an offline or hardware-protected key |
| **Transparency logs / rebuilders** | Independent parties publish whether they reproduced an artifact |

```bash
# Illustrative: sign and attach provenance to a release artifact
cosign sign-blob --yes controller --output-signature controller.sig
sha256sum controller > controller.sha256
```

Reproducible builds and provenance complement one another: provenance says who built what from which inputs, and independent rebuilds confirm that the claim is true.

### Reproducible Builds in the Safety and Release Process

- **Baseline the toolchain**: record compiler, linker, libc, and build-tool versions and checksums in the release record. Archive the toolchain (or a container image) alongside the source.
- **Configuration management**: tag the exact commit, lockfiles, `.repos` files, and build configuration used for each release.
- **Independent verification**: have a second CI system, or a separate team, rebuild each release candidate and compare digests before deployment.
- **Qualification evidence**: reproducibility results (matching digests over repeated builds and different hosts) can support tool qualification arguments. [Inference] Certification bodies may still require additional tool-confidence evidence.
- **Separate what is signed**: sign after reproducibility verification, and verify the signature on the robot at install or boot.
- **Retention**: store source archives, dependency mirrors, toolchains, and build logs for the product's support lifetime, which for industrial robots can span a decade or more.

### Cost, Trade-offs, and Limits

| Consideration | Discussion |
| --- | --- |
| **Effort** | Initial investment to normalize paths, pin toolchains, and fix generators. Effort falls as tooling defaults improve. |
| **Build performance** | Hermetic and sandboxed builds add overhead, but caching often offsets it. |
| **Debug information** | Path remapping changes debug paths, so configure debuggers with substitute paths (`set substitute-path /src /actual/path` in GDB). |
| **Incremental developer builds** | Developers need not reproduce bit-for-bit locally. Enforce reproducibility in CI release builds. |
| **Non-deterministic upstream software** | Some third-party libraries embed time or randomness. Patch, wrap, or post-process, and track upstream fixes. |
| **Hardware-dependent outputs** | Auto-tuned or profile-guided artifacts (PGO data, ML model training with nondeterministic GPU kernels) may be inherently non-reproducible. Treat the *inputs* (profile data, trained weights) as pinned artifacts instead. |
| **Bootstrapping trust** | Reproducible builds do not eliminate trust in the compiler itself (the "trusting trust" problem). Diverse double-compiling and bootstrappable toolchains address it, and are advanced topics. |

**Machine learning artifacts**: training runs on GPUs are often non-deterministic (atomic operations, nondeterministic kernels, library autotuning). Reproducibility of *model weights* usually requires fixed seeds, deterministic algorithm flags, and identical hardware and library versions, and may still be imperfect. Many teams instead version and hash the *trained model file* as an immutable input to the robot build. [Inference] This is a pragmatic approach rather than a guarantee of retraining reproducibility.

### Best Practices for Robotics and Automation Projects

- **Define the target level explicitly**: (1) same CI image reproduces, (2) different machines reproduce, (3) independent organization reproduces. Track progress against it.
- **Pin every input**: source commit, lockfiles with hashes, `.repos` commit hashes, container digests, toolchain archives, firmware SDKs, and trained model files.
- **Normalize the environment**: `SOURCE_DATE_EPOCH`, `TZ=UTC`, `LC_ALL=C`, fixed umask, clean environment variables, and a fixed or remapped build path.
- **Ban timestamp macros** with `-Werror=date-time`, and never embed hostnames or usernames.
- **Use deterministic archive and image tools** with sorted entries and normalized metadata.
- **Sign after verifying**, and keep signatures out of the reproducibility comparison for non-deterministic signature schemes.
- **Add a reproducibility check to CI**: build twice with varied conditions (`reprotest`) and fail on digest mismatch. Keep `diffoscope` reports as CI artifacts.
- **Mirror and archive** all dependencies and toolchains, and test rebuilding from the archive periodically, not only when needed.
- **Generate SBOM and provenance** for every release and store them with the artifact digest.
- **Track and fix non-reproducible dependencies upstream**, and keep a list of known exceptions with justification.
- **Rebuild old releases** on a schedule (for example, yearly) to confirm the archive remains sufficient for field support.
- **Keep debug symbols** in a separate archive with the matching build ID so field crash dumps can be symbolicated.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Binaries differ only in `.rodata` strings | `__DATE__`, `__TIME__`, version string with time | `-Werror=date-time`, embed commit hash and `SOURCE_DATE_EPOCH` |
| Differences in `.debug_info` | Absolute paths differ between builds | `-ffile-prefix-map`, fixed build directory |
| Archives differ but contents match | mtime, ordering, owner metadata | `tar --sort=name --mtime --owner=0`, `strip-nondeterminism` |
| Static library differs | Non-deterministic `ar` mode | `ar D`, `--enable-deterministic-archives` |
| Reproducible locally but not in CI | Different toolchain version, locale, or path | Pin container digest, set `LC_ALL=C`, `TZ=UTC` |
| Reproducible in CI on one runner but not another | CPU count or parallel ordering affects output | Test with different `-j`, fix generators and link ordering |
| Wheel differs between builds | Timestamps in zip, `.pyc`, build backend version | `SOURCE_DATE_EPOCH`, pin backend, compare unpacked contents |
| Firmware image differs each build | Random padding, signature nonce, embedded date | Compare unsigned image, remove timestamps, fix padding pattern |
| Rebuild fails months later | Upstream package removed or snapshot unavailable | Mirror dependencies and toolchains internally |
| Different output after a compiler patch update | Toolchain not pinned precisely | Pin exact compiler build, record in release metadata |
| Generated code differs | Generator iterates unordered maps or embeds time | Sort keys, remove timestamps, use fixed seeds |
| `git describe --dirty` in version string differs | Uncommitted or untracked files in the build tree | Build from a clean checkout, fail CI when the tree is dirty |
| Debugger cannot find sources after path remap | Debug paths rewritten | Configure `substitute-path` or ship source with the symbols |
| ML model differs after retraining | GPU non-determinism | Version trained weights as artifacts, use deterministic-mode flags where available |

### Practical Exercise

**Example**: make a small C++ controller reproducible, verify it, and record provenance

Project snippet with a deliberate defect:

```cpp
// src/main.cpp (defect: embeds build date and time)
#include <cstdio>
int main() {
    std::printf("controller built %s %s\n", __DATE__, __TIME__);
    return 0;
}
```

Steps:

```bash
# 1. Observe non-reproducibility
cmake -S . -B /tmp/a -G Ninja -DCMAKE_BUILD_TYPE=Release && cmake --build /tmp/a
sleep 61
cmake -S . -B /tmp/b -G Ninja -DCMAKE_BUILD_TYPE=Release && cmake --build /tmp/b
sha256sum /tmp/a/controller /tmp/b/controller     # digests differ
diffoscope /tmp/a/controller /tmp/b/controller | head -n 30

# 2. Fix the source: embed only deterministic metadata
#    (replace __DATE__/__TIME__ with a GIT_SHA definition from CMake)

# 3. Rebuild with normalization and different paths
export SOURCE_DATE_EPOCH=$(git log -1 --pretty=%ct)
export TZ=UTC LC_ALL=C
FLAGS="-ffile-prefix-map=$PWD=/src -Werror=date-time"

cmake -S . -B /tmp/a2 -G Ninja -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_CXX_FLAGS="$FLAGS" && cmake --build /tmp/a2
sleep 61
cmake -S . -B /tmp/b2 -G Ninja -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_CXX_FLAGS="$FLAGS" && cmake --build /tmp/b2

# 4. Compare
cmp /tmp/a2/controller /tmp/b2/controller && echo "reproducible"

# 5. Record the digest and produce a deterministic release archive
sha256sum /tmp/a2/controller | tee controller.sha256
tar --sort=name --mtime="@${SOURCE_DATE_EPOCH}" --owner=0 --group=0 --numeric-owner \
    -cf - -C /tmp/a2 controller | gzip -n > controller-release.tar.gz
sha256sum controller-release.tar.gz
```

**Output** (abbreviated)

```text
# Step 1
1b9c...e04  /tmp/a/controller
77aa...c31  /tmp/b/controller
--- /tmp/a/controller
+++ /tmp/b/controller
├── strings
│ -controller built Jan 15 2025 10:41:07
│ +controller built Jan 15 2025 10:42:08

# Step 4
reproducible
```

The exact compiler behavior for `__DATE__`/`__TIME__` when `SOURCE_DATE_EPOCH` is set varies by compiler and version, and digests and messages will differ on your system. The `-Werror=date-time` flag turns the original defect into a compile error, which is the intended safeguard.

**Conclusion**

Reproducible builds make software artifacts verifiable: anyone with the same inputs can recreate identical bytes and compare digests. Achieving this requires pinning all inputs (source, dependencies, toolchain, base image), normalizing the environment (time, locale, paths, ordering, archive metadata), removing intentionally non-deterministic elements from build outputs, and continuously verifying with rebuild-and-compare checks supported by tools such as `diffoscope` and `reprotest`. For robotics and automation products, where binaries control physical machines, are deployed for many years, and may be subject to safety certification, reproducibility supports incident analysis, independent verification, supply-chain integrity, and fleet consistency. It is most effective when combined with hermetic toolchains, hash-pinned dependencies, private mirrors, signed provenance, and SBOMs attached to every release.

**Related Topics**

- The Reproducible Builds project, `SOURCE_DATE_EPOCH` specification, and Debian reproducible-builds infrastructure
- `diffoscope`, `strip-nondeterminism`, `reprotest`, `disorderfs`, and `faketime`
- Hermetic builds with Bazel, Nix, and Guix
- Bootstrappable builds and diverse double-compiling
- SLSA, in-toto attestations, Sigstore (`cosign`, Rekor), and SBOM standards (SPDX, CycloneDX)
- Compiler determinism: GCC/Clang prefix-map flags, LTO and PGO determinism
- Yocto and Buildroot reproducibility features
- Deterministic firmware signing, secure boot, and OTA update pipelines
- Deterministic ML training, model artifact versioning, and hash-pinned model registries
- Toolchain qualification and configuration management for functional safety (ISO 26262, IEC 61508)
- Repository snapshots, private mirrors, and long-term source and toolchain archiving
- Independent rebuilders and transparency logs for release verification