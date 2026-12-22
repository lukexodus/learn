## Build Caching (ccache, sccache, Remote Caches)


### Overview

**Build caching** avoids repeating work whose result is already known. Instead of recompiling a translation unit, relinking a library, or rerunning a test, the build system (or a wrapper around the compiler) computes a **cache key** from everything that can influence the result, looks the key up in a cache, and on a hit reuses the stored output.

This is different from **incremental building**, which decides what to rebuild by comparing timestamps or digests against the *previous local build*. A cache is keyed by content and can be shared across build directories, branches, machines, and CI runs.

| Mechanism | Scope | Key | Typical tool |
| --- | --- | --- | --- |
| **Incremental build** | One build directory | Timestamps or file digests vs. last build | Make, Ninja, MSBuild |
| **Compiler cache** | One machine (or shared) | Hash of preprocessed source, flags, compiler identity | ccache, sccache |
| **Action cache (build-system level)** | Per-action across users | Digest of command, inputs, environment, toolchain | Bazel, Buck2, Pants |
| **Remote cache** | Shared across team and CI | Same keys, stored on a server or object store | Bazel remote cache, sccache remote backends, ccache remote storage |
| **Remote execution** | Actions run on a worker pool | Same keys, plus execution on remote workers | Bazel RBE, Buildbarn, BuildBuddy |
| **Content-addressed store** | Whole packages or derivations | Hash of all inputs | Nix binary caches, Conan/vcpkg binary caches |

In robotics and automation projects, caching is valuable because:

- C++ workloads are heavy: template-rich libraries (Eigen, Boost, rclcpp, PCL, OpenCV) make clean builds take tens of minutes to hours.
- ROS 2 workspaces contain many packages plus generated interface code (`rosidl`), so clean CI builds are common and expensive.
- The same code is built for several targets (x86-64, aarch64, microcontrollers) and configurations (Debug, Release, sanitizers), multiplying total compile work.
- Robot-side or edge builds run on constrained hardware where compile time is very costly.
- Developer iteration loops (edit, build, test on a bench robot) depend on fast rebuilds.

**Key Points**

- A cache is only as good as its key. Anything that changes output but is missing from the key produces **wrong hits** (stale or incorrect binaries). Anything in the key that does not change output produces **needless misses**.
- Cache effectiveness depends on **determinism and path independence**, which are the same properties that support reproducible builds.
- A cache accelerates builds and must never change results. Treat any behavioral difference between cached and uncached builds as a bug.
- Command names, options, defaults, and supported backends vary across tool versions. Verify against the versions pinned in your CI.

### How Compiler Caching Works

```mermaid
flowchart TD
    A[Compiler invocation via wrapper] --> B[Parse arguments and detect cacheable compile]
    B --> C{Cacheable?}
    C -- no --> D[Run real compiler]
    C -- yes --> E[Compute key: preprocessed source or manifest, flags, compiler identity, env]
    E --> F{Lookup in local cache}
    F -- hit --> G[Restore object file, dependency file, diagnostics]
    F -- miss --> H{Remote cache configured?}
    H -- hit --> G
    H -- miss --> D
    D --> I[Store outputs under key]
    I --> J[Optionally upload to remote cache]
    G --> K[Return as if compiled]
    J --> K
```

A compiler cache such as ccache or sccache is a **wrapper** invoked in place of the compiler. For each compile it:

1. Recognizes a cacheable invocation (a single source file compiled to an object with `-c`).
2. Computes a hash covering the compiler, its arguments, and the input content.
3. On a **hit**, copies the stored object (and dependency file and diagnostics) to the requested output path without running the compiler.
4. On a **miss**, runs the real compiler, then stores the result.

Cacheable outputs are typically object files (`.o`), dependency files (`.d`), and warning text. Linking is generally *not* cached by compiler caches, so link time remains, while compile time (usually the bulk) is saved.

#### Cache Key Modes

Because the correct hash of a compile depends on all included headers, there are two approaches:

| Mode | Idea | Trade-off |
| --- | --- | --- |
| **Preprocessor mode** (ccache default) | Run the preprocessor and hash its output plus flags | Always correct, but preprocessing costs time even on hits |
| **Direct mode** (ccache) | Hash the source file and a recorded list of headers it included last time (a *manifest*), skipping the preprocessor on hits | Faster hits, correctness relies on tracking all header inputs and on macros/time-dependent behaviors being handled |
| **Depend mode** (ccache) | Use the compiler's dependency output (`-MD`) to hash included files, without preprocessing | Fast, but does not work with precompiled headers in some setups and needs compatible compiler flags [version-dependent] |
| **Preprocess-and-hash** (sccache) | Preprocess and hash, then look up | Simple and robust, similar cost profile to ccache preprocessor mode |

The key includes, at minimum:

$$K = H\big(\text{compiler id},\ \text{argv (normalized)},\ \text{preprocessed source or (source + headers)},\ \text{relevant env},\ \text{cwd (if debug info)}\big)$$

Because absolute paths appear in debug info and `__FILE__`, the **current working directory** can enter the key when debug information is enabled. This is the most common cause of poor hit rates across checkouts (see "Improving Hit Rates").

### ccache

#### Model

**ccache** is a compiler cache for C, C++, Objective-C, and CUDA (and can wrap some other compilers). It stores results in a local directory (`~/.cache/ccache` or `~/.ccache` by default, depending on version and XDG settings), organized by hash. Recent versions (4.x) can also use **remote storage** backends [version-dependent].

#### Installation and Basic Use

```bash
# Debian/Ubuntu
sudo apt-get install -y ccache

# Option 1: prefix the compiler explicitly
ccache g++ -c src/pid.cpp -o pid.o

# Option 2: symlink masquerading (works with build systems that hardcode the compiler name)
sudo ln -s "$(command -v ccache)" /usr/local/bin/g++
sudo ln -s "$(command -v ccache)" /usr/local/bin/gcc
# Ensure /usr/local/bin precedes /usr/bin in PATH

ccache -s          # show statistics (use -sv for verbose)
ccache -z          # zero statistics
ccache -C          # clear the cache (careful on shared caches)
```

#### Integrating With Build Systems

**CMake** (launcher variables, 3.4 and newer):

```bash
cmake -S . -B build -G Ninja \
  -DCMAKE_C_COMPILER_LAUNCHER=ccache \
  -DCMAKE_CXX_COMPILER_LAUNCHER=ccache
```

Or in CMake code (for projects that want it automatic):

```cmake
find_program(CCACHE_PROGRAM ccache)
if(CCACHE_PROGRAM)
  set(CMAKE_C_COMPILER_LAUNCHER   ${CCACHE_PROGRAM})
  set(CMAKE_CXX_COMPILER_LAUNCHER ${CCACHE_PROGRAM})
endif()
```

**colcon / ROS 2**:

```bash
colcon build \
  --cmake-args \
    -DCMAKE_C_COMPILER_LAUNCHER=ccache \
    -DCMAKE_CXX_COMPILER_LAUNCHER=ccache \
    -DCMAKE_BUILD_TYPE=RelWithDebInfo
```

**Meson**: Meson can detect and use ccache automatically when it is installed and the compiler is not already wrapped [version-dependent], or you can set `CC='ccache gcc' CXX='ccache g++'` on the first `meson setup`.

**Make and Autotools**: `make CC="ccache gcc" CXX="ccache g++"`, or `./configure CC="ccache gcc" CXX="ccache g++"`.

**Bazel**: Bazel has its own action cache, and wrapping compilers with ccache is generally not recommended because it undermines the sandbox and hermeticity model [Inference: some teams do it for legacy reasons, but Bazel's native caching is designed to replace it].

#### Configuration

Configuration lives in `ccache.conf` (per-user, per-cache, or via environment variables prefixed `CCACHE_`):

```ini
# ~/.config/ccache/ccache.conf  (path varies by version)
max_size = 20G
compression = true
compression_level = 3
base_dir = /home/dev/robot_ws
hash_dir = false
sloppiness = time_macros,include_file_mtime,include_file_ctime,pch_defines
cache_dir = /var/cache/ccache
```

| Setting | Purpose |
| --- | --- |
| `max_size` | Cache size limit. Least-recently-used entries are evicted |
| `compression`, `compression_level` | Trade CPU for disk space and remote transfer size |
| `base_dir` | Rewrites absolute paths under this directory to relative ones before hashing, so different checkouts share hits |
| `hash_dir` | Whether the current directory enters the hash. Setting `false` improves sharing but changes debug-info path behavior |
| `sloppiness` | Relaxes strictness to gain hits (see caution below) |
| `run_second_cpp` | When true (default), the compiler runs on preprocessed output for consistent diagnostics. Disabling can speed misses but changes some warnings |
| `direct_mode` / `depend_mode` | Selects hashing mode |
| `namespace` | Partition the cache logically, for example per toolchain or branch group |
| `remote_storage` | Remote backend (HTTP, Redis, or a file/NFS path) [version-dependent] |

**Caution on `sloppiness`**: options such as `time_macros` allow caching of files that use `__DATE__` and `__TIME__`, meaning a cached object may carry a stale timestamp. Only enable relaxations that you understand, and remember they reduce correctness guarantees. A safer approach is to remove timestamp macros entirely.

#### Remote Storage in ccache 4.x

Recent ccache versions support a **secondary storage** layer for sharing between machines [version-dependent]:

```ini
# Shared read-write HTTP cache, with a local cache still used first
remote_storage = http://cache.example.com:8080|layout=bazel|read-only=false
# Or Redis
# remote_storage = redis://cache.example.com:6379
# Or shared filesystem
# remote_storage = file:/mnt/nfs/ccache|shards=a,b,c
```

Local cache is checked first, then remote. On a remote hit, the entry is copied into the local cache. Typical policy: CI writes, developers read only (`read-only=true` in developer configuration).

**Example**: measuring benefit

```bash
ccache -z
cmake --build build --clean-first     # cold: mostly misses
ccache -s
ccache -z
cmake --build build --clean-first     # warm: mostly hits
ccache -s
```

**Output** (abbreviated, format varies by version)

```text
Cacheable calls:   412 / 412 (100.0%)
  Hits:            389 / 412 ( 94.4%)
    Direct:        372 / 389 ( 95.6%)
    Preprocessed:   17 / 389 (  4.4%)
  Misses:           23 / 412 (  5.6%)
Local storage:
  Cache size (GB):  3.1 / 20.0 (15.5%)
```

### sccache

#### Model

**sccache** (Mozilla, now maintained as an open-source project) is a compiler-caching wrapper written in Rust. It runs a **client/server** architecture: the wrapper talks to a background server process that performs hashing and cache operations, which speeds repeated invocations. It supports **C, C++, Rust (`rustc`), CUDA (`nvcc`), and some other compilers**, and offers many **storage backends** natively, making it convenient for cloud CI.

| Backend | Configuration (environment variables, illustrative) |
| --- | --- |
| **Local disk** (default) | `SCCACHE_DIR`, `SCCACHE_CACHE_SIZE` |
| **Amazon S3 / S3-compatible** (MinIO, Ceph, R2) | `SCCACHE_BUCKET`, `SCCACHE_REGION`, `SCCACHE_ENDPOINT` |
| **Google Cloud Storage** | `SCCACHE_GCS_BUCKET`, `SCCACHE_GCS_KEY_PATH` |
| **Azure Blob Storage** | `SCCACHE_AZURE_CONNECTION_STRING` |
| **Redis / Memcached** | `SCCACHE_REDIS`, `SCCACHE_MEMCACHED` |
| **GitHub Actions cache** | `SCCACHE_GHA_ENABLED=true` |
| **WebDAV / HTTP** | `SCCACHE_WEBDAV_ENDPOINT` |

Backend names and variable names change between releases, so check the current documentation of your version.

#### Rust and C++ Integration

```bash
# Rust: wrap rustc for all crates
export RUSTC_WRAPPER=sccache
cargo build --release --locked

# C++ with CMake
cmake -S . -B build -G Ninja \
  -DCMAKE_C_COMPILER_LAUNCHER=sccache \
  -DCMAKE_CXX_COMPILER_LAUNCHER=sccache

sccache --show-stats
sccache --zero-stats
sccache --stop-server
```

Cargo can also be configured through `.cargo/config.toml`:

```toml
[build]
rustc-wrapper = "sccache"
```

**Rust specifics**:

- Only crate compilations are cached, and **incremental compilation must be disabled** (`CARGO_INCREMENTAL=0`) for sccache to cache crates, since incremental artifacts are not cached [version-dependent].
- Crates with build scripts (`build.rs`) that run at build time execute normally, and the compiled result is cached if the inputs are unchanged.
- Absolute paths appear in Rust output, so use `--remap-path-prefix` (via `RUSTFLAGS`) for cross-machine hits.

#### S3-Backed CI Example

```bash
export SCCACHE_BUCKET=robot-build-cache
export SCCACHE_REGION=eu-central-1
export SCCACHE_S3_KEY_PREFIX=ci/linux-x86_64-gcc11
export SCCACHE_S3_USE_SSL=true
export CARGO_INCREMENTAL=0
export RUSTC_WRAPPER=sccache
# Credentials from the CI environment (IAM role, not hard-coded keys)

sccache --start-server
cargo build --release --locked
cmake --build build
sccache --show-stats
```

Using a **key prefix** per toolchain and target partitions the cache, which prevents accidental cross-contamination and makes eviction and auditing simpler.

#### Distributed Compilation

sccache can also **distribute compilation jobs** to a pool of build servers (`sccache-dist`), with a scheduler and authenticated workers. It targets Linux workers and specific toolchain packaging, and its maturity and supported scenarios vary [Unverified: evaluate carefully before adopting for production]. For many teams, Bazel remote execution, `distcc`, or `icecream` are more established options for distributed compilation.

#### ccache vs sccache

| Aspect | ccache | sccache |
| --- | --- | --- |
| Languages | C, C++, Objective-C, CUDA | C, C++, Rust, CUDA, others |
| Architecture | Per-invocation wrapper, no daemon | Client with background server |
| Local cache | Mature, very fast direct mode | Supported |
| Remote storage | HTTP, Redis, filesystem (4.x, [version-dependent]) | S3, GCS, Azure, Redis, Memcached, GHA, WebDAV |
| Hashing modes | Direct, depend, preprocessor | Preprocessor-based |
| Best fit | Developer machines, single CI runners, C/C++ ROS workspaces | Mixed C++ and Rust, cloud object-store CI |
| Windows/MSVC | Supported to a degree | Commonly used with MSVC |
| Setup effort | Very low | Low (more with remote) |

### Build-System-Level Remote Caches

Compiler caches operate at the compiler boundary. **Build-system caches** operate at the **action** boundary and can cache any deterministic step (compile, link, code generation, test).

#### Bazel Remote Cache

Bazel computes an **action digest** from the command line, input file digests, declared environment variables, and platform properties. It stores action results in an **action cache (AC)** and file contents in a **content-addressable store (CAS)**, using the Remote Execution API.

```bash
# .bazelrc
build:ci --remote_cache=grpcs://cache.example.com
build:ci --remote_upload_local_results=true
build:ci --remote_timeout=60
build:ci --remote_download_toplevel        # avoid downloading intermediate outputs

# Developers: read-only
build:dev --remote_cache=grpcs://cache.example.com
build:dev --remote_upload_local_results=false

# Local disk cache in addition (shared between workspaces)
build --disk_cache=~/.cache/bazel-disk
```

```bash
bazel build //... --config=ci
bazel test //motion/... --config=dev
```

Cache servers include `bazel-remote` (open-source), BuildBuddy, EngFlow, Buildbarn, and cloud offerings. Options range from a simple HTTP server (`--remote_cache=http://host:8080`) to a gRPC service with authentication.

Effective use requires **hermetic actions** so that action digests match across machines: pinned toolchains, `--incompatible_strict_action_env`, path-independent flags, and no undeclared inputs. Otherwise the cache still functions but hit rates drop.

Useful diagnostics:

```bash
bazel build //... --execution_log_json_file=/tmp/exec.json      # or compact execution log
bazel build //... --profile=/tmp/profile.gz
bazel aquery '//motion:controller' --output=text                 # inspect action inputs and env
```

Comparing execution logs from two machines reveals which input or environment value caused different digests.

#### Other Build Systems With Remote Caches

| System | Remote cache support |
| --- | --- |
| **Buck2** | Remote execution and cache using the Remote Execution API |
| **Pants** | Remote cache via the Remote Execution API |
| **Gradle** | Build cache (local and HTTP remote) |
| **Turborepo / Nx** | Task-level caches (mostly JavaScript tooling) |
| **Ninja / Make / CMake** | No native cache. Use ccache/sccache for compiles, and `ninja` wrappers such as `ninjatracing` for analysis |
| **Meson** | No native remote cache. Use ccache/sccache |
| **Nix** | Binary caches (`cache.nixos.org`, Cachix, self-hosted) keyed by derivation output hash |
| **Conan / vcpkg** | Binary package caches for third-party libraries |

#### Package-Level Binary Caches

Caching third-party dependencies at the **package** level removes the largest recurring compile cost before compiler caches even apply:

```bash
# vcpkg binary cache on a shared directory or HTTP/NuGet feed
export VCPKG_BINARY_SOURCES="clear;files,/mnt/ci-cache/vcpkg,readwrite"

# Conan remote for prebuilt binaries per profile
conan remote add internal https://artifacts.example.com/artifactory/api/conan/robotics
conan upload "*" -r=internal --confirm
```

Cache keys for these systems include the package recipe or port, dependency versions, compiler, settings, and triplet or profile, so a change in any of them triggers a rebuild for that configuration.

### Cache Keys and Correctness

#### What Must Be in the Key

| Input | Why |
| --- | --- |
| Compiler binary identity (path, size, mtime, or `--version` hash) | A new compiler can generate different code |
| Full argument list (normalized) | Flags change output |
| Source content and all included header content | Any change alters output |
| Relevant environment variables (`CPATH`, `SOURCE_DATE_EPOCH` if used by the compiler, `GCC_COLORS` if affecting diagnostics) | Compilers read them |
| Target triple and sysroot | Cross builds differ |
| Current directory (when debug info present) | Paths are embedded |
| Language standard, defines, include paths | Encoded in arguments |
| Precompiled header content | Included implicitly |

#### Correctness Hazards

| Hazard | Consequence | Mitigation |
| --- | --- | --- |
| `__DATE__` / `__TIME__` / `__TIMESTAMP__` | Stale or rejected caching | Remove usage, or use `-Werror=date-time`. Only relax with `sloppiness` knowingly |
| Toolchain changed in place (same path, new contents) | Wrong hits if identity is judged by path only | Use content-based compiler check (`compiler_check = content` in ccache) |
| Headers modified without mtime change (for instance, restored by a tool) | Direct-mode misses or wrong hits in edge cases | Use content hashing, avoid mtime-preserving restores in the include path |
| Generated headers with unstable content | Constant misses | Make generators deterministic |
| Environment variables leaking into output | Wrong hits across environments | Restrict environment, include variables in the key when needed |
| Cache poisoning | Malicious or corrupted object served to others | Restrict who may write to shared caches, verify integrity, isolate untrusted (fork) builds |
| Uncacheable flags (`-fprofile-generate`, coverage, some `-Xclang` flags) | No hits or incorrect behavior | Understand tool limits, exclude those builds from the cache |
| Sanitizer or debug configurations mixed | Confusing hits across configs | Flags are in the key, but partition with `namespace` or key prefix for clarity |

**Trust model**: a shared, writable cache is part of the trusted build infrastructure, because whatever is stored under a key is executed or shipped. Separate caches by trust level: trusted CI branches write, pull-request builds from untrusted forks read only or use a separate cache.

### Improving Hit Rates

1. **Normalize paths**. Different checkout directories give different absolute paths, which end up in debug info and `__FILE__`.

```bash
   # ccache: rewrite absolute paths under the workspace before hashing
   ccache --set-config base_dir=$PWD
   # compilers: make embedded paths identical
   CXXFLAGS="-ffile-prefix-map=$PWD=/src"
```

Alternatively, build in a fixed directory inside a container (always `/build/src`).

2. **Pin the toolchain** (container digest, hermetic toolchain) so compiler identity is the same everywhere.

3. **Keep flags stable**. Avoid injecting per-build values (timestamps, random numbers, job IDs, temporary directories) into compile commands or defines.

4. **Make generators deterministic** so generated headers hash identically.

5. **Use precompiled headers carefully**. They can help compile time but interact with caching (ccache needs specific sloppiness or compatible options) [version-dependent].

6. **Avoid `-Werror=date-time` violations** and other non-deterministic sources.

7. **Partition caches** by compiler version, target, and build type so eviction does not thrash unrelated entries.

8. **Size the cache** to hold at least a few full builds of each configuration, or LRU eviction destroys hits.

9. **Warm the cache** on main-branch CI so feature branches and developers get hits.

10. **Keep unity-build and include-what-you-use hygiene** reasonable: large translation units and widely-included headers that change often cause cascading misses.

A rough estimate of caching benefit, with hit rate $h$, average compile time $t_c$, average hit restore time $t_h$, and link/other serial time $T_s$ over $N$ compile jobs on $W$ workers:

$$T_{build} \approx \frac{N\left[(1-h)\,t_c + h\,t_h\right]}{W} + T_s$$

As $h \to 1$, wall-clock time approaches $T_s$ (linking, code generation, test time), so further speedups require attacking the serial portion (for example, a faster linker such as `lld` or `mold`, splitting libraries, or caching link and test actions with a build-system cache).

### CI and Deployment Patterns

#### GitHub Actions or Similar Hosted CI

```yaml
# Illustrative workflow fragment
env:
  SCCACHE_GHA_ENABLED: "true"
  RUSTC_WRAPPER: sccache
  CARGO_INCREMENTAL: "0"
steps:
  - uses: actions/checkout@v4
  - name: Install sccache
    run: |
      # install a pinned sccache release (checksum-verified)
  - name: Build
    run: |
      cmake -S . -B build -G Ninja \
        -DCMAKE_C_COMPILER_LAUNCHER=sccache \
        -DCMAKE_CXX_COMPILER_LAUNCHER=sccache
      cmake --build build
      sccache --show-stats
```

Action names, versions, and cache limits change over time, so consult the CI provider's documentation. Hosted CI cache services usually have size and retention limits, which may force use of an external object store for large C++ caches.

#### Self-Hosted CI With a Shared Cache Server

```mermaid
flowchart LR
    Dev[Developer machines: read-only] --> Cache[(Remote cache: S3, bazel-remote, Redis, HTTP)]
    CI1[CI runner x86-64] --> Cache
    CI2[CI runner aarch64] --> Cache
    PR[Untrusted PR builds: read-only or separate cache] --> Cache
    Cache --> Metrics[Hit-rate and size dashboards]
    Cache --> GC[Eviction / TTL policy]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 280" width="720" height="280" role="img" aria-labelledby="t8">
<title id="t8">Cache Hierarchy for a Robotics Build (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Cache Hierarchy for a Robotics Build (svg_diagram)</text>
<rect x="40" y="45" width="640" height="42" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="360" y="71" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Compile step: wrapper computes key (compiler, flags, preprocessed source)</text>
<rect x="40" y="100" width="640" height="42" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="360" y="126" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">L1: local cache (ccache dir / sccache local / Bazel disk cache), fastest</text>
<rect x="40" y="155" width="640" height="42" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="360" y="181" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">L2: remote cache (S3 / GCS / HTTP / gRPC), shared by team and CI</text>
<rect x="40" y="210" width="640" height="42" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Miss: run real compiler, then populate L1 and (if permitted) L2</text>
<line x1="360" y1="87" x2="360" y2="100" stroke="#111" stroke-width="2" />
<line x1="360" y1="142" x2="360" y2="155" stroke="#111" stroke-width="2" />
<line x1="360" y1="197" x2="360" y2="210" stroke="#111" stroke-width="2" />
</svg>

Operational considerations:

- **Write policy**: only trusted CI jobs on protected branches upload. Developers and untrusted builds download only.
- **Network locality**: a remote cache is only a win if fetching an object is faster than compiling it. Large objects over slow links (a remote office, VPN, or robot on cellular connectivity) can be slower than a local compile. Use compression and a nearby cache node.
- **Eviction and retention**: set size limits or TTLs (S3 lifecycle rules, `bazel-remote --max_size`), and monitor hit rates and storage growth.
- **Security**: authenticate access (TLS client certificates, tokens, or IAM roles), avoid embedding long-lived secrets in images, and log uploads.
- **Multi-architecture**: cross-compilation for aarch64 and native builds must not share keys accidentally. Compiler identity and target triple in the key normally separate them, and a per-target prefix makes it explicit.
- **Containerized builds**: mount a persistent cache volume (or use a remote cache), since caches inside ephemeral containers are lost on exit.

```bash
# Mount a persistent ccache directory into a build container
docker run --rm \
  -v "$PWD":/build/src -w /build/src \
  -v "$HOME/.cache/ccache":/root/.cache/ccache \
  -e CCACHE_BASEDIR=/build/src \
  builder:jammy \
  bash -lc 'cmake -S . -B build -G Ninja \
      -DCMAKE_CXX_COMPILER_LAUNCHER=ccache && cmake --build build && ccache -s'
```

### ROS 2 and Robotics-Specific Notes

- **colcon workspaces**: pass launcher flags through `--cmake-args`. Each package configures separately, so a workspace-level environment variable (`CMAKE_CXX_COMPILER_LAUNCHER=ccache`) applies to all CMake packages consistently.
- **Generated interfaces**: `rosidl` generates large amounts of C++ and Python for each message. These compile often and are good cache candidates, provided generators produce stable output. Verify by rebuilding twice and checking hit rates.
- **Header-heavy dependencies** (Eigen, Boost, PCL, rclcpp, Fast DDS headers): direct mode saves the most, because the preprocessing step is expensive.
- **Cross-compiled targets**: compilers named `aarch64-linux-gnu-g++` are cacheable like native ones. Keep `--sysroot` and target flags stable, and prefix keys per target.
- **Embedded firmware**: `arm-none-eabi-gcc` is supported by ccache and sccache as a GCC-compatible compiler. Linker-script and startup-file changes are not compile inputs, so they do not invalidate cached objects, and the link step reruns.
- **Sanitizer and coverage builds**: they use different flags, so they cache separately, and coverage or profile-instrumented builds may be uncacheable in some modes.
- **Hardware-in-the-loop tests**: do not cache the *results* of tests that depend on physical devices. In Bazel, tag them `no-cache` and `no-remote`. Caching compile actions is safe and still useful.

### Observability and Maintenance

| Task | Command or approach |
| --- | --- |
| ccache statistics | `ccache -sv` (verbose, shows per-reason miss counters) |
| ccache size and cleanup | `ccache -c` (cleanup to limits), `ccache -X` (recompress) [version-dependent] |
| ccache debugging | `CCACHE_DEBUG=1` (creates `.ccache-log` files), `CCACHE_LOGFILE=/tmp/ccache.log` |
| sccache statistics | `sccache --show-stats`, `sccache --show-stats --stats-format json` |
| sccache debugging | `SCCACHE_LOG=debug`, `SCCACHE_ERROR_LOG=/tmp/sccache.err` |
| Bazel cache behavior | `--execution_log_json_file`, `--profile`, `bazel info` for output base |
| Compare two machines | Diff Bazel execution logs, or ccache debug logs, to find the differing input |
| Build timing | `ninja -d stats`, `.ninja_log`, `ninjatracing`, `bazel --profile` |
| Dashboards | Export hit rate and cache size per job to CI metrics |

**Example**: diagnosing a low hit rate with ccache

```bash
export CCACHE_DEBUG=1
export CCACHE_DEBUGDIR=/tmp/ccache-debug
cmake --build build --clean-first

# Find why calls missed
ccache -sv | sed -n '1,40p'
grep -R "Result: cache_miss" /tmp/ccache-debug | head
grep -R -E "Hash|cwd|Compiler" /tmp/ccache-debug | head
```

Typical findings: differing `cwd` (fix with `base_dir` and prefix maps), a compiler binary that changes on every CI image build (fix with a pinned image or `compiler_check` by content), or a flag containing a temporary path (fix the build script).

### Best Practices for Robotics and Automation Projects

- **Cache at the right layer**: package-level binary caches (Conan, vcpkg, Nix) for third-party libraries, compiler caches (ccache, sccache) for first-party C/C++/Rust compiles, and build-system action caches (Bazel) when adopting a hermetic build.
- **Design for determinism first**: pinned toolchain, normalized paths, deterministic generators, no timestamp macros. This raises hit rates and supports reproducible builds at the same time.
- **Use read/write asymmetry**: protected CI branches populate the shared cache, developers and forks only read.
- **Key prefixes or namespaces per toolchain, target, and build type**, so `x86_64-gcc11-release` and `aarch64-gcc11-release` never mix.
- **Size caches deliberately** (several times the size of one full build per configuration), and monitor evictions.
- **Measure**: record hit rate and total build time per CI job, and alert when hit rate drops after a toolchain or flag change.
- **Validate cache correctness periodically**: run a scheduled uncached build, compare test results, and (for release builds) compare digests with the cached build. Release pipelines may reasonably build **without** the cache, or verify against it, since bit-exact reproducibility is a release requirement.
- **Do not cache non-deterministic or hardware-dependent test results**. Cache compilation, and tag hardware tests as uncacheable.
- **Secure the cache**: authenticate, encrypt in transit, restrict writes, and treat the cache as part of the supply chain.
- **Keep a cold-build path working**: do not let the project become impossible to build without the cache. Test clean builds regularly.
- **Combine with fast linking and modularity**: `lld` or `mold`, shared libraries in development, and finer-grained libraries improve both cache effectiveness and link times.
- **Document the setup** (environment variables, cache endpoints, credentials handling) in the repository so new developers get hits from their first build.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Hit rate near 0% in CI | Fresh container each run with no persistent cache, or wrong cache directory | Use a remote cache or persistent volume, verify the configured directory |
| Hits on one machine, misses on another | Different absolute paths, compiler versions, or flags | `base_dir`, `-ffile-prefix-map`, pinned toolchain image |
| Every build misses after a small change to a widely included header | Expected: all dependents change | Reduce header fan-out, forward declarations, split headers, PIMPL |
| Cache misses caused by `__DATE__` / `__TIME__` | Time macros in source or third-party code | Remove usage, enable `-Werror=date-time`, patch upstream |
| `ccache -s` shows "unsupported compiler option" or "called for link" | Invocation is not a plain compile (`-fprofile-*`, `-E`, link step) | Expected for those calls. Check flags if unexpected |
| "Could not use precompiled header" | PCH interaction | Adjust `sloppiness` (`pch_defines,time_macros`) or disable PCH for cached builds [version-dependent] |
| sccache Rust crates not cached | Incremental compilation enabled, or `crate-type` unsupported | `CARGO_INCREMENTAL=0`, check `sccache --show-stats` non-cacheable reasons |
| Cache server slower than compiling | Network latency or large objects | Local disk layer, compression, closer cache node, limit remote to large slow units |
| Remote cache uploads fail silently in builds | Credentials or permission errors | Check `SCCACHE_ERROR_LOG`, Bazel `--remote_cache` warnings, server logs |
| Wrong binary behavior after toolchain update | Compiler identity not in key (path-based check, same path) | `compiler_check = content` or version-suffixed toolchain paths |
| Cache growth without bound | No size limit or TTL | `max_size`, storage lifecycle rules, periodic cleanup |
| Corrupt or poisoned entries | Interrupted uploads, shared writer misconfiguration | Restrict writers, use atomic uploads, clear the affected namespace |
| Bazel remote hit rate low | Non-hermetic environment or paths | `--incompatible_strict_action_env`, compare execution logs, hermetic toolchain |
| Debugger shows wrong source paths after prefix mapping | Path remapping in debug info | GDB `set substitute-path /src <real path>`, or ship sources with symbols |

### Practical Exercise

**Example**: add ccache to a CMake and colcon workflow, measure it, and diagnose a miss source

```bash
# 1. Install and configure
sudo apt-get install -y ccache
ccache --set-config max_size=15G
ccache --set-config compression=true
ccache --set-config base_dir="$HOME/robot_ws"

# 2. Cold build (expect mostly misses)
cd ~/robot_ws
ccache -z
colcon build --cmake-args \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_C_COMPILER_LAUNCHER=ccache \
  -DCMAKE_CXX_COMPILER_LAUNCHER=ccache \
  -DCMAKE_CXX_FLAGS="-ffile-prefix-map=$HOME/robot_ws=/ws"
ccache -s

# 3. Warm build after wiping build outputs (expect mostly hits)
rm -rf build install log
ccache -z
colcon build --cmake-args \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_C_COMPILER_LAUNCHER=ccache \
  -DCMAKE_CXX_COMPILER_LAUNCHER=ccache \
  -DCMAKE_CXX_FLAGS="-ffile-prefix-map=$HOME/robot_ws=/ws"
ccache -s

# 4. Prove path independence: build from a second checkout location
cp -r ~/robot_ws/src ~/robot_ws2_src && mkdir -p ~/robot_ws2 && mv ~/robot_ws2_src ~/robot_ws2/src
cd ~/robot_ws2
ccache --set-config base_dir="$HOME/robot_ws2"     # illustrative: see note below
colcon build --cmake-args \
  -DCMAKE_C_COMPILER_LAUNCHER=ccache \
  -DCMAKE_CXX_COMPILER_LAUNCHER=ccache \
  -DCMAKE_CXX_FLAGS="-ffile-prefix-map=$HOME/robot_ws2=/ws"
ccache -s
```

Note on step 4: `base_dir` is a single setting, so hits across two different checkout roots need either a shared parent (`base_dir=$HOME` with checkouts beneath it) or identical fixed build paths (for example, both built as `/ws` inside containers). The prefix-map flag makes embedded paths identical, but the flag itself is part of the hash, so its text must be the same across builds, which is why a fixed in-container path is the most reliable approach.

**Output** (abbreviated, illustrative)

```text
# After cold build
Hits:      12 / 415 ( 2.9%)
Misses:   403 / 415 (97.1%)

# After warm rebuild
Hits:     398 / 415 (95.9%)
Misses:    17 / 415 ( 4.1%)

Wall-clock: 18m42s (cold) -> 2m05s (warm)
```

Timings and hit rates depend on hardware, workspace, and tool versions.

**Conclusion**

Build caching reduces build time by reusing results keyed on a hash of every input that affects the output. Compiler caches (ccache, sccache) provide immediate gains for C, C++, and Rust code with little change to the build system. Remote caches and build-system action caches (Bazel, Buck2, Pants) extend the gain across developers and CI, while package-level binary caches (Conan, vcpkg, Nix) remove the cost of rebuilding third-party libraries. The benefit depends on determinism: pinned toolchains, normalized paths, stable flags, and reproducible generators. Correctness and security depend on complete cache keys and a restricted write policy. For robotics and automation projects with heavy C++ dependencies, multi-target builds, and long clean-build times, a layered caching strategy with measured hit rates, read-only developer access, and a periodic uncached validation build offers a large productivity improvement without sacrificing trust in release artifacts.

**Related Topics**

- ccache direct, depend, and preprocessor modes, and `compiler_check` options
- sccache backends, distributed compilation (`sccache-dist`), and Rust caching constraints
- Bazel Remote Execution API, `bazel-remote`, BuildBuddy, EngFlow, and Buildbarn
- Buck2 and Pants remote caching
- Nix binary caches (Cachix, Attic) and content-addressed derivations
- Conan and vcpkg binary caching with private artifact repositories
- Precompiled headers, unity builds, and header hygiene for cache friendliness
- Fast linkers (`lld`, `mold`) and link-time optimization impact on caching
- Distributed compilation with `distcc` and `icecream`
- Build profiling and tracing (`ninjatracing`, Bazel `--profile`, `-ftime-trace`)
- Cache security: poisoning, signed artifacts, and access control
- Reproducible builds and their relationship to cache hit rates