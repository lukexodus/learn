## Package Managers (apt, pip, Conan, vcpkg, Cargo, Nix, Conda)


### Overview

A **package manager** automates acquiring, verifying, installing, upgrading, and removing software components together with the components they depend on. In robotics and automation projects, one product commonly spans several dependency ecosystems at once:

- OS-level libraries, drivers, and middleware (for example, ROS 2 binary packages) on the robot's Linux image.
- Python for perception, ML inference, tooling, and test harnesses.
- C and C++ third-party libraries (Eigen, spdlog, protobuf, OpenCV) that the control stack links against.
- Rust crates for safety-oriented services or embedded firmware.
- Whole-environment reproducibility across developer laptops, CI, simulation hosts, and robot computers.

No single manager covers all of these well, so teams choose a **layered strategy** and pin every layer.

| Manager | Ecosystem | Primary unit | Typical delivery | Typical use in robotics |
| --- | --- | --- | --- | --- |
| **apt** (with `dpkg`) | Debian, Ubuntu | `.deb` package | Prebuilt binaries | OS libraries, ROS 2 binaries, drivers, toolchains |
| **pip** | Python (PyPI) | Wheel or sdist | Prebuilt wheels or source builds | Python libraries, tooling, test dependencies |
| **Conan** | C and C++ | Recipe plus binary package | Prebuilt binaries (built on demand) | Third-party C++ libraries with per-configuration binaries |
| **vcpkg** | C and C++ | Port (build recipe) | Source builds with binary caching | C++ libraries pinned by a registry baseline |
| **Cargo** | Rust (crates.io) | Crate | Source builds | Rust services, embedded firmware, tools |
| **Nix** | Language-agnostic | Derivation | Source builds with binary caches | Fully reproducible dev shells, builds, and images |
| **Conda** | Language-agnostic (strong in Python and scientific stacks) | Conda package | Prebuilt binaries in isolated environments | ML and scientific stacks, GPU libraries, cross-platform environments |

**Key Points**

- Managers differ along several axes: system-wide versus per-project scope, binary versus source distribution, whether a lockfile is a first-class feature, and how they treat ABI and cross-compilation.
- A lockfile records the exact resolved versions (and often hashes). It gives repeatability that a version range alone cannot.
- Commands and defaults change across versions, for example Conan 1 versus Conan 2 and pip's handling of externally managed environments. Verify against the versions pinned in your CI.

### Core Concepts

#### Version Constraints and Semantic Versioning

Most ecosystems interpret versions with some form of **Semantic Versioning** (`MAJOR.MINOR.PATCH`), where a major bump signals breaking changes. Constraint syntax differs per tool:

| Constraint intent | Cargo | pip (PEP 440) | Conan 2 | apt |
| --- | --- | --- | --- | --- |
| Exact | `=1.2.3` | `==1.2.3` | `pkg/1.2.3` | `pkg=1.2.3-1` |
| Compatible range | `1.2.3` or `^1.2.3` | `~=1.2.3` | `pkg/[>=1.2.3 <2]` | package `Depends:` field |
| Minimum | `>=1.2.3` | `>=1.2.3` | `pkg/[>=1.2.3]` | `pkg (>= 1.2.3)` in `Depends:` |

In Cargo, the caret range `^1.2.3` denotes the half-open interval:

$$[1.2.3,\ 2.0.0)$$

Caret semantics differ for `0.x` versions: `^0.2.3` allows `[0.2.3, 0.3.0)`.

#### Dependency Resolution

Resolution selects one version for each required package such that all constraints hold. Formally, for each package $p$ with candidate version set $V_p$, the solver seeks an assignment $x_p \in V_p \cup \{\bot\}$ (where $\bot$ means "not installed") that satisfies every dependency and conflict clause. General dependency resolution is NP-complete, since it can encode Boolean satisfiability. Production solvers therefore use SAT-style or PubGrub-style algorithms plus heuristics such as preferring newest versions.

Practical consequences:

- Solvers can report unsatisfiable constraints, and error messages vary in quality.
- Adding one loose constraint can change many resolved versions, which is why lockfiles matter.
- Some managers allow multiple versions of one package in a build (Cargo across incompatible semver majors, Nix by design), while others require a single version (Python site-packages, apt).

#### Lockfiles, Pinning, and Reproducibility

| Manager | Lock mechanism |
| --- | --- |
| apt | Exact versions in install commands, `apt-mark hold`, pinning in `/etc/apt/preferences.d/`, or repository snapshots |
| pip | Fully pinned `requirements.txt` with hashes (for example, from `pip-compile --generate-hashes`), plus constraints files |
| Conan | `conan.lock` (lockfile), recipe and package revisions |
| vcpkg | `builtin-baseline` (a registry commit hash) and `overrides` in `vcpkg.json` |
| Cargo | `Cargo.lock` (with checksums) |
| Nix | `flake.lock` (pinned input revisions and hashes) |
| Conda | Explicit spec files (`conda list --explicit`) or tools such as `conda-lock` |

#### Binary Versus Source Distribution and ABI

Prebuilt binaries are fast to install but depend on ABI compatibility: CPU architecture, OS and libc version, compiler, C++ standard library, build type, and options. A C++ package built with GCC's old `libstdc++` ABI can fail to link against code built with the new dual ABI (`_GLIBCXX_USE_CXX11_ABI` mismatch). Conan encodes settings and options into a **package ID** so each configuration gets its own binary. vcpkg and Nix build from source (Nix caches results), which gives control at the cost of build time. apt and Conda provide binaries for a defined platform.

```mermaid
flowchart TD
    A[Need a dependency] --> B{What kind of artifact?}
    B -- OS library, daemon, or ROS 2 binary --> C[apt and rosdep]
    B -- Python library --> D{Native ML or CUDA stack needed?}
    D -- yes --> E[Conda or micromamba]
    D -- no --> F[pip in a venv with hashes]
    B -- C or C++ library not in the distro --> G{Prebuilt binaries preferred?}
    G -- yes --> H[Conan]
    G -- source builds from a pinned baseline --> I[vcpkg]
    B -- Rust crate --> J[Cargo]
    B -- Entire environment must be reproducible --> K[Nix]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="t5">
<title id="t5">Layered Dependency Strategy for a Robot Stack (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Layered Dependency Strategy for a Robot Stack (svg_diagram)</text>
<rect x="40" y="40" width="640" height="40" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="360" y="65" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Application: controller node, perception service, firmware</text>
<rect x="40" y="90" width="150" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="115" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Conan / vcpkg</text>
<text x="115" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">C++ libraries</text>
<rect x="200" y="90" width="150" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="275" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">pip / Conda</text>
<text x="275" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Python environments</text>
<rect x="360" y="90" width="150" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="435" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Cargo</text>
<text x="435" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Rust crates</text>
<rect x="520" y="90" width="160" height="50" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="600" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Nix (optional)</text>
<text x="600" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">reproducible shells</text>
<rect x="40" y="155" width="640" height="45" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="360" y="182" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">apt + rosdep: system libraries, ROS 2 binaries, compilers, drivers</text>
<rect x="40" y="210" width="640" height="40" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="360" y="235" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">OS image: kernel, libc, init system (Ubuntu / Debian / Yocto)</text>
<text x="360" y="275" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Each layer pins its own inputs: versions, hashes, lockfiles, or snapshots</text>
</svg>

### apt

#### Model

**apt** is the high-level front end to **dpkg** on Debian-family systems. Packages (`.deb` files) come from repositories described in source lists and are verified with repository signing keys. The dependency solver installs, upgrades, and removes packages system-wide. Version numbers follow Debian policy (`epoch:upstream-revision`), and the distribution release (for example, an Ubuntu LTS) largely fixes the available versions.

#### Repository Configuration

Modern systems support the deb822 format in `/etc/apt/sources.list.d/*.sources`, with a per-repository key reference instead of the deprecated global `apt-key`:

```text
# /etc/apt/sources.list.d/ros2.sources
Types: deb
URIs: http://packages.ros.org/ros2/ubuntu
Suites: jammy
Components: main
Architectures: amd64 arm64
Signed-By: /usr/share/keyrings/ros-archive-keyring.gpg
```

The `Suites` value must match your Ubuntu or Debian release codename. The deb822 format requires a sufficiently recent apt [version-dependent]. Older systems use one-line `deb [signed-by=...] URL suite component` entries in `/etc/apt/sources.list.d/*.list`.

#### Everyday Commands

| Command | Purpose |
| --- | --- |
| `apt-get update` | Refresh package indexes |
| `apt-get install -y --no-install-recommends pkg` | Install without optional "Recommends" |
| `apt-cache policy pkg` | Show installed and candidate versions and their sources |
| `apt-cache madison pkg` | List available versions |
| `apt-get install pkg=1.2.3-1ubuntu1` | Install an exact version |
| `apt-mark hold pkg` | Prevent upgrades |
| `apt-get download pkg` | Fetch the `.deb` without installing |
| `dpkg -L pkg` / `dpkg -S /path` | List package files / find owning package |
| `apt-get build-dep pkg` | Install build dependencies (needs source entries enabled) |
| `apt-get remove` / `purge` / `autoremove` | Remove, remove with config, remove orphans |

#### Pinning

Preferences files can bias version selection:

```text
# /etc/apt/preferences.d/ros-pin
Package: ros-humble-*
Pin: origin packages.ros.org
Pin-Priority: 900

Package: *
Pin: release a=jammy-backports
Pin-Priority: 100
```

A higher `Pin-Priority` wins. Priorities above 1000 permit downgrades, so use them carefully. Inspect the result with `apt-cache policy`.

#### Multiarch and Cross-Compilation

```bash
sudo dpkg --add-architecture arm64
# Restrict existing amd64 sources with [arch=amd64] and add an arm64 mirror
# (on Ubuntu, arm64 packages typically live on ports.ubuntu.com), then:
sudo apt-get update
sudo apt-get install -y crossbuild-essential-arm64 libeigen3-dev:arm64
```

Multiarch installs `:arm64` libraries into architecture-specific paths (for example, `/usr/lib/aarch64-linux-gnu`). Mixing architectures can create file conflicts for packages that are not marked as multiarch-compatible, and some `-dev` packages cannot be co-installed across architectures. Such cases are often solved with a separate sysroot built through `debootstrap` or `mmdebstrap`.

#### rosdep and ROS 2

`rosdep` maps abstract dependency keys (in `package.xml`) to system packages and installs them through the platform's manager (apt on Ubuntu, and pip for Python keys where the rules define it):

```bash
rosdep update
rosdep install --from-paths src --ignore-src -r -y
```

#### Container and CI Practice

```dockerfile
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      build-essential cmake ninja-build pkg-config \
 && rm -rf /var/lib/apt/lists/*
```

- Combine `update` and `install` in one layer so stale indexes are not cached.
- Pin base images by digest, and pin critical package versions or use a repository snapshot. Availability and retention of snapshot services vary by distribution.
- A distribution's package versions shift within a release only through security and stable-update channels, so results can drift between two builds made months apart unless pinned.

**Key Points**

- apt provides one version per package per system and integrates with the OS's security update flow.
- It is the right layer for shared libraries the OS and ROS 2 already expect, and the wrong layer for per-project dependency versions.
- Avoid installing third-party debs that replace core system libraries without understanding the ABI consequences.

### pip

#### Model

**pip** installs Python distributions from PyPI or other indexes. Distributions are **wheels** (prebuilt, tagged by Python version, ABI, and platform) or **sdists** (source archives built on install through a PEP 517 build backend). Environments are typically isolated with `venv`.

#### Environments and Externally Managed Python

Recent Debian and Ubuntu releases mark the system Python as externally managed (PEP 668), so a bare `pip install` into the system interpreter is refused with an error. The intended approaches are virtual environments or apt packages:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

Overriding the protection with `--break-system-packages` risks corrupting packages that apt manages. ROS 2 Python nodes typically need access to apt-installed ROS Python packages. A venv created with `--system-site-packages` allows both, while keeping pip-installed packages in the venv [Inference: this is a common pattern, and conflicts can still arise if the same package exists in both places].

#### Project Metadata and Locking

```toml
# pyproject.toml
[build-system]
requires = ["setuptools>=68"]
build-backend = "setuptools.build_meta"

[project]
name = "robot-perception"
version = "0.3.0"
requires-python = ">=3.10"
dependencies = [
  "numpy>=1.24,<2",
  "opencv-python-headless>=4.8",
  "pyyaml>=6",
]

[project.optional-dependencies]
dev = ["pytest>=8", "mypy>=1.8"]
```

Ranges express compatibility. Exact pins with hashes express repeatability:

```bash
python -m pip install pip-tools
pip-compile --generate-hashes --output-file requirements.lock pyproject.toml
python -m pip install --require-hashes -r requirements.lock
```

Other useful controls:

| Mechanism | Purpose |
| --- | --- |
| `-c constraints.txt` | Constrain versions without requesting installation |
| `--only-binary=:all:` | Refuse source builds (fail rather than compile unexpectedly) |
| `pip download --platform manylinux2014_aarch64 --python-version 3.11 --only-binary=:all: -d wheels/ -r requirements.lock` | Fetch target-platform wheels on a different host (offline deployment) |
| `pip install --no-index --find-links wheels/ -r requirements.lock` | Offline install from a local wheelhouse |
| `pip check` | Report broken requirements in the environment |
| `pip freeze` | Print installed versions (does not capture hashes or the full resolution reasoning) |

Newer tools such as `uv` and Poetry provide faster resolution and integrated lock files [Unverified: feature parity and stability differ by version, so evaluate before adopting].

#### Native Extensions

Wheels tagged `manylinux` bundle or expect a baseline glibc, so they run on most modern Linux distributions but require a compatible architecture. Packages without a wheel for your platform, common on aarch64 for niche libraries, compile from source and need compilers and headers on the target. Pre-building wheels in CI (`pip wheel`) for the robot's exact architecture avoids building on the robot.

**Key Points**

- Use a virtual environment per project, and treat `requirements.lock` (with hashes) as the source of truth for deployments.
- Prefer `--index-url` pointing to a controlled mirror. Adding `--extra-index-url` alongside the public index opens a **dependency confusion** risk where a same-named public package can win resolution over an internal one.
- Pinned wheels for numerics and CV libraries reduce surprises, since some releases change numerical behavior.

### Conan

#### Model

**Conan** (version 2 is described here) is a decentralized C and C++ package manager. A **recipe** (`conanfile.py` or `conanfile.txt`) describes a package, and binaries are keyed by a **package ID** computed from settings (OS, architecture, compiler, build type), options, and dependency versions. Conan integrates with build systems through generators (for example, `CMakeDeps` and `CMakeToolchain`), so it does not replace CMake or Meson.

#### Consumer Recipe

```ini
# conanfile.txt
[requires]
eigen/3.4.0
spdlog/1.14.1
gtest/1.14.0

[tool_requires]
cmake/[>=3.25 <4]

[generators]
CMakeDeps
CMakeToolchain

[layout]
cmake_layout
```

Package names and versions are illustrative. Available versions come from ConanCenter or your remote.

```bash
conan profile detect --force                  # create a default host/build profile
conan install . --build=missing               # resolve, download or build, generate files
cmake --preset conan-release                  # preset generated by CMakeToolchain
cmake --build --preset conan-release
```

With `CMakeDeps`, the CMake project consumes packages naturally:

```cmake
find_package(Eigen3 REQUIRED)
find_package(spdlog REQUIRED)
target_link_libraries(controller PRIVATE Eigen3::Eigen spdlog::spdlog)
```

#### Profiles and Cross-Compilation

Conan uses two profiles: the **host** profile (where the output runs) and the **build** profile (where tools run).

```ini
# profiles/aarch64-linux
[settings]
os=Linux
arch=armv8
compiler=gcc
compiler.version=11
compiler.libcxx=libstdc++11
compiler.cppstd=17
build_type=Release

[conf]
tools.build:compiler_executables={"c": "aarch64-linux-gnu-gcc", "cpp": "aarch64-linux-gnu-g++"}
tools.cmake.cmaketoolchain:system_name=Linux
tools.cmake.cmaketoolchain:system_processor=aarch64
```

```bash
conan install . -pr:h=profiles/aarch64-linux -pr:b=default --build=missing
```

Packages in `[tool_requires]` (code generators such as `protobuf` tooling, `cmake`) resolve against the build profile, so native tools run on the workstation while libraries target the robot.

#### Lockfiles, Remotes, and Binary Reuse

```bash
conan lock create . -pr:h=profiles/aarch64-linux -pr:b=default    # writes conan.lock
conan install . --lockfile=conan.lock -pr:h=profiles/aarch64-linux -pr:b=default

conan remote add internal https://artifacts.example.com/artifactory/api/conan/robotics
conan upload "*" -r=internal --confirm
```

An internal remote (Artifactory or another Conan server) lets CI publish prebuilt binaries per profile, so developers skip compiling dependencies. Changing a setting that participates in the package ID (compiler version, `libcxx`, build type) triggers a rebuild for that configuration.

#### Authoring a Recipe (Producer Side)

```python
# conanfile.py
from conan import ConanFile
from conan.tools.cmake import CMake, cmake_layout

class MotionConan(ConanFile):
    name = "motion"
    version = "0.3.0"
    settings = "os", "arch", "compiler", "build_type"
    options = {"shared": [True, False]}
    default_options = {"shared": False}
    generators = "CMakeDeps", "CMakeToolchain"
    exports_sources = "CMakeLists.txt", "src/*", "include/*"

    def requirements(self):
        self.requires("eigen/3.4.0")

    def layout(self):
        cmake_layout(self)

    def build(self):
        cmake = CMake(self)
        cmake.configure()
        cmake.build()

    def package(self):
        CMake(self).install()

    def package_info(self):
        self.cpp_info.libs = ["motion"]
```

**Key Points**

- Conan's strength is per-configuration binary management with a private server, which suits organizations that need many compiler and architecture combinations.
- Conan 1 and Conan 2 differ substantially in CLI, generators, and profiles, and recipes from one may not work in the other [version-dependent].
- Recipes on ConanCenter are maintained by the community and may lag upstream. Check recipe revisions when reproducibility matters.

### vcpkg

#### Model

**vcpkg** is a C and C++ package manager built on **ports** (recipes that download, build, and install a library from source) in a Git-based registry. **Manifest mode** (`vcpkg.json` in the project) is the recommended workflow. Builds are parameterized by **triplets** (target architecture, OS, linkage, and CRT settings, for example `x64-linux` or `arm64-linux`). Binary caching avoids rebuilding identical ports.

#### Manifest with Baseline

```json
{
  "name": "robot-motion",
  "version": "0.3.0",
  "builtin-baseline": "<40-character commit hash of the vcpkg repository>",
  "dependencies": [
    "eigen3",
    "spdlog",
    { "name": "fmt", "version>=": "10.2.1" }
  ],
  "overrides": [
    { "name": "fmt", "version": "10.2.1" }
  ],
  "features": {
    "tests": {
      "description": "Unit test dependencies",
      "dependencies": ["gtest"]
    }
  }
}
```

The **baseline** fixes the minimum version of every port to what that registry commit contained, and it makes the resolution deterministic. `version>=` constraints and `overrides` refine it. Update the baseline deliberately with `vcpkg x-update-baseline` [command name is experimental-prefixed; verify in your version].

#### Using vcpkg with CMake

```bash
git clone https://github.com/microsoft/vcpkg.git
./vcpkg/bootstrap-vcpkg.sh
export VCPKG_ROOT=$PWD/vcpkg

cmake -S . -B build -G Ninja \
  -DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake \
  -DVCPKG_TARGET_TRIPLET=x64-linux
cmake --build build
```

The vcpkg toolchain file installs the manifest's dependencies at configure time into a project-local directory. The project's `find_package` calls work unchanged.

#### Cross-Compilation with Custom Triplets

vcpkg's own toolchain file can chain-load your platform toolchain:

```cmake
# triplets/arm64-linux-robot.cmake
set(VCPKG_TARGET_ARCHITECTURE arm64)
set(VCPKG_CMAKE_SYSTEM_NAME Linux)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE ${CMAKE_CURRENT_LIST_DIR}/../toolchain/aarch64-linux.cmake)
```

```bash
cmake -S . -B build-arm64 -G Ninja \
  -DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake \
  -DVCPKG_TARGET_TRIPLET=arm64-linux-robot \
  -DVCPKG_OVERLAY_TRIPLETS=$PWD/triplets
```

Ports that run code during their own build (generators, tests) need host tools, and vcpkg handles many of these through a separate host triplet. Some ports need extra work for unusual targets [Unverified: coverage varies per port].

#### Binary Caching and Registries

```bash
export VCPKG_BINARY_SOURCES="clear;files,/mnt/ci-cache/vcpkg,readwrite"
```

Binary cache entries are keyed by an ABI hash that covers the port, its dependencies, the triplet, and compiler details, so sharing a cache between machines is safe when toolchains match. Private registries (`vcpkg-configuration.json`) and **overlay ports** (`--overlay-ports`) let teams add or patch libraries, for example a vendor SDK, without forking the main registry.

**Key Points**

- vcpkg gives strong source-level control and a simple Git-based baseline model, but first-time builds are slower than downloading binaries.
- On some hosts (for example, certain ARM Linux systems) vcpkg needs system-provided tools and an override such as `VCPKG_FORCE_SYSTEM_BINARIES=1` [version-dependent].
- Keep the vcpkg checkout revision consistent with the manifest baseline in CI to avoid tool and port mismatches.

### Cargo

#### Model

**Cargo** is Rust's build system and package manager. Crates are fetched from a registry (crates.io by default, through a sparse HTTP protocol in current versions), compiled from source, and cached. Cargo integrates dependency resolution, building, testing, documentation, and publishing.

#### Manifest and Lockfile

```toml
# Cargo.toml
[package]
name = "servo-driver"
version = "0.3.0"
edition = "2021"
rust-version = "1.75"

[dependencies]
serde = { version = "1", features = ["derive"] }
tokio = { version = "1", default-features = false, features = ["rt", "time"] }
nalgebra = "0.32"

[dev-dependencies]
proptest = "1"

[features]
default = []
hardware = []        # gate code that talks to real devices

[profile.release]
lto = true
codegen-units = 1
panic = "abort"
```

`Cargo.lock` records the exact resolved graph with checksums. Commit it for binaries (applications, firmware). Libraries traditionally leave flexibility to their consumers.

```bash
cargo build --release --locked      # fail if Cargo.lock would need changes
cargo tree -d                       # show duplicated crate versions
cargo update -p nalgebra            # update one dependency in the lockfile
cargo test --features hardware      # enable a feature
```

Features are additive: enabling a feature anywhere in the dependency graph enables it for everyone, since features are unified per crate.

#### Workspaces

```toml
[workspace]
resolver = "2"
members = ["crates/driver", "crates/kinematics", "crates/cli"]
```

A workspace shares one `Cargo.lock` and one `target/` directory across its member crates.

#### Cross-Compilation and Embedded

```bash
rustup target add aarch64-unknown-linux-gnu thumbv7em-none-eabihf
cargo build --release --target aarch64-unknown-linux-gnu
```

```toml
# .cargo/config.toml
[target.aarch64-unknown-linux-gnu]
linker = "aarch64-linux-gnu-gcc"

[target.thumbv7em-none-eabihf]
runner = "probe-rs run --chip STM32F407VGTx"
rustflags = ["-C", "link-arg=-Tlink.x"]
```

Embedded targets use `#![no_std]` crates, and crates that depend on `std` will not build for them. C dependencies (through `-sys` crates and `build.rs`) need a matching C cross toolchain, which can be selected through variables such as `CC_aarch64_unknown_linux_gnu` [Inference: conventions come from the `cc` crate and may vary by crate].

#### Vendoring and Supply Chain

```bash
cargo vendor > .cargo/config.toml     # copy all dependencies into ./vendor
```

```toml
# .cargo/config.toml (generated by cargo vendor)
[source.crates-io]
replace-with = "vendored-sources"
[source.vendored-sources]
directory = "vendor"
```

With vendored sources, `cargo build --offline --locked` works without network access. Complementary tools include `cargo audit` (checks the RustSec advisory database) and `cargo deny` (licenses, bans, advisories, sources).

**Key Points**

- Cargo's lockfile, checksum verification, and workspace model make it one of the more reproducible language-level managers by default.
- Crates compile from source, so build times and memory use matter on constrained machines. Use a shared build cache such as `sccache` in CI.
- Rust's safety guarantees do not extend to `unsafe` blocks or linked C libraries, so audit both.

### Nix

#### Model

**Nix** is a purely functional package manager. Every package is a **derivation**, a build description whose output is placed in the immutable Nix store under a path containing a hash of all its inputs (`/nix/store/<hash>-name`). Consequences:

- Multiple versions and configurations coexist without conflict.
- Builds run in a sandbox (no network, restricted filesystem) so undeclared inputs are unavailable.
- Identical inputs map to identical store paths, enabling binary caches (`cache.nixos.org`, or private caches such as Cachix or a self-hosted cache).
- Environments are described declaratively and can be recreated on any machine that has Nix.

**Flakes** provide a standard project structure (`flake.nix`) with explicit inputs and a lock file (`flake.lock`). Flakes are still enabled through an experimental feature setting in upstream Nix (`experimental-features = nix-command flakes`) [version-dependent].

#### Development Shell and Package

```nix
# flake.nix
{
  description = "Robot motion stack";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";   # illustrative pin

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          cmake ninja gcc gdb pkg-config
          eigen spdlog
          (python3.withPackages (ps: [ ps.numpy ps.pyyaml ]))
        ];
      };

      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "motion";
        version = "0.3.0";
        src = ./.;
        nativeBuildInputs = [ pkgs.cmake pkgs.ninja ];
        buildInputs = [ pkgs.eigen ];
      };
    };
}
```

```bash
nix develop                # enter the pinned dev shell
nix build                  # build the package (sandboxed)
nix flake lock             # create or refresh flake.lock
nix flake update           # bump all inputs deliberately
```

`nativeBuildInputs` are tools that run on the build machine, and `buildInputs` are libraries for the target. This distinction is how Nix models cross-compilation.

#### Cross-Compilation

Nixpkgs offers cross package sets, for example `pkgs.pkgsCross.aarch64-multiplatform`, whose packages are built for aarch64 using an x86-64 build machine:

```bash
nix build nixpkgs#pkgsCross.aarch64-multiplatform.hello
```

Coverage varies by package, and unusual packages may need fixes [Unverified: check the specific packages you need].

#### Robotics Context

Nix can define a complete workstation or CI environment (compilers, CMake, Python, libraries) that is identical for every developer, and it can build container images or OS images (`dockerTools`, NixOS) from the same definitions. ROS 2 integration is provided by community overlays rather than the core project [Unverified: maintenance status and distribution coverage change over time, so evaluate before committing].

**Key Points**

- Nix delivers the strongest reproducibility of the listed managers, at the cost of a steep learning curve, a functional configuration language, and unconventional filesystem layout (binaries do not live in `/usr/lib`, so prebuilt third-party binaries often need patching).
- Pinning `nixpkgs` gives a fixed snapshot of thousands of packages with one hash.
- Teams commonly adopt Nix only for dev shells and CI first, and expand later.

### Conda

#### Model

**Conda** (and the faster reimplementations **mamba** and **micromamba**) installs prebuilt binary packages, including non-Python software such as compilers, CUDA runtime components, and system libraries, into isolated **environments**. Packages are distributed through **channels** (`conda-forge` is a widely used community channel). Because Conda packages carry their own native dependencies, environments are largely independent of the host's system libraries, apart from the kernel, glibc baseline, and drivers.

#### Environment Definition

```yaml
# environment.yml
name: perception
channels:
  - conda-forge
dependencies:
  - python=3.11
  - numpy=1.26
  - opencv
  - pytorch
  - pip
  - pip:
      - some-pypi-only-package==1.2.3
```

```bash
conda env create -f environment.yml
conda activate perception
conda env export --from-history > environment.yml      # only explicitly requested packages
conda list --explicit > spec-linux-64.txt               # exact URLs, reproducible for one platform

micromamba create -n perception -f environment.yml
conda-lock lock -f environment.yml -p linux-64 -p linux-aarch64
```

`conda-lock` and similar tools generate per-platform lock files with hashes, which is useful when workstations (`linux-64`) and robots (`linux-aarch64`) differ. Setting strict channel priority (`conda config --set channel_priority strict`) avoids mixing incompatible builds from different channels.

#### Robotics Context

Conda suits perception and ML work that depends on specific NumPy, OpenCV, PyTorch, or CUDA-related versions, and it isolates those from the OS. Community projects such as RoboStack distribute ROS packages through Conda channels, which enables ROS on systems without native apt packages [Unverified: check current supported distributions and platforms].

#### Cautions

- Mixing `pip` inside a Conda environment can bypass the Conda solver's consistency checks. Install everything possible from Conda first, then use pip for the remainder, and avoid later Conda installs into the same environment.
- Do not combine a Conda environment with a sourced apt-based ROS 2 workspace without care, since library paths (`LD_LIBRARY_PATH`, `PYTHONPATH`) can load the wrong shared libraries.
- Review licensing terms of any channel you use in a commercial setting (for example, Anaconda's `defaults` channel has its own terms, while conda-forge is community-operated).

### Comparison and Selection Guide

| Criterion | apt | pip | Conan | vcpkg | Cargo | Nix | Conda |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Scope | System-wide | Per-environment | Per-project | Per-project | Per-project | Per-profile or shell | Per-environment |
| Delivery | Binary | Binary (wheel) or source | Binary plus source fallback | Source plus binary cache | Source | Source plus binary cache | Binary |
| Lock mechanism | Versions, pins, snapshots | Hash-pinned lock files | Lockfile, revisions | Baseline plus overrides | `Cargo.lock` | `flake.lock` | Explicit specs, `conda-lock` |
| Multiple versions coexisting | No | Per venv | Yes (per project) | Per project | Yes (semver-incompatible) | Yes | Per environment |
| Cross-compilation | Multiarch, sysroots | Wheels per platform | Profiles (host and build) | Triplets and chain-loaded toolchains | `--target` plus linker config | Cross package sets | Platform-specific packages |
| Non-language dependencies | Yes | Limited | C and C++ only | C and C++ only | Via `-sys` crates | Yes | Yes |
| Reproducibility strength | Low to moderate | Moderate (with hashes) | Moderate to high | Moderate to high | High | Very high | Moderate to high |
| Learning curve | Low | Low | Medium | Medium | Low | High | Low to medium |

**Suggested layering for a robotics product**

1. **OS and middleware**: apt and rosdep on a pinned base image, or a Yocto/Buildroot-built image for the robot.
2. **C++ third-party libraries**: Conan or vcpkg with a lockfile or baseline, feeding CMake through the platform toolchain file.
3. **Python**: venv plus hash-locked pip for services and tooling. Conda or micromamba for ML environments with heavy native stacks.
4. **Rust components**: Cargo with `Cargo.lock` committed and `--locked` in CI, plus vendoring for offline builds.
5. **Environment definition**: a container image or Nix flake so that all of the above is created identically everywhere.

### Supply Chain and Security

| Concern | Mitigation |
| --- | --- |
| Malicious or typosquatted packages | Review new dependencies, restrict to allow-listed registries and mirrors |
| Dependency confusion | Use one controlled index (`--index-url` for pip, registry replacement in Cargo, single-source remotes in Conan) rather than merging public and private indexes |
| Tampered artifacts | Hash pinning (`--require-hashes`, `Cargo.lock` checksums, vcpkg source hashes, Nix fixed-output hashes), signed repositories (apt `Signed-By`) |
| Vulnerabilities | Scan continuously: `cargo audit`, `pip-audit`, distribution security notices, SBOM tooling (for example, generating CycloneDX or SPDX documents) |
| Availability of upstream | Internal mirrors or proxies (Artifactory, Nexus, `bazel-remote`-style caches for other tools), vendoring, offline caches |
| License compliance | Collect license metadata from lockfiles and SBOMs, and enforce policies (`cargo deny`) |
| Unattended upgrades on robots | Disable or control automatic upgrades on deployed fleets, and roll out tested image versions instead |

### Best Practices for Robotics and Automation Projects

- **Pin at every layer**: base image digest, apt package versions or snapshot, `requirements.lock` with hashes, Conan lockfile or vcpkg baseline, `Cargo.lock`, and `flake.lock`.
- **Separate build-time and runtime dependencies**, and install only runtime packages on the robot to minimize attack surface and image size.
- **Build once, promote artifacts**: produce binaries and wheels in CI and deploy them, instead of resolving dependencies again on each robot.
- **Keep the sysroot and dependency binaries ABI-consistent** with the target OS (glibc version, `libstdc++` ABI, floating-point ABI).
- **Use a private mirror or artifact repository** so builds survive upstream outages, yanked releases, and network-restricted factory environments.
- **Test dependency updates in isolation**: automate update PRs (bump one lock entry, run the full test suite, run sanitizers), rather than allowing silent drift.
- **Prefer a single source of truth per language**: avoid installing the same library through both apt and Conan or vcpkg in one build, because mixed copies cause ODR violations and link-time surprises.
- **Record provenance**: emit an SBOM with each release build, and store the lockfiles with the release artifacts.
- **Plan for offline and air-gapped deployment** (wheelhouses, `cargo vendor`, Conan and vcpkg binary caches, local apt mirrors).
- **Gate hardware-specific dependencies** (vendor SDKs, drivers) behind options or features so simulation builds do not require them.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `error: externally-managed-environment` from pip | System Python is managed by apt (PEP 668) | Use a venv, or install through apt |
| Build works locally, fails in CI | Unpinned dependencies resolved to different versions | Add lockfiles, `--locked`, hash-pinned requirements |
| `GLIBCXX_...` or `GLIBC_...` not found on the robot | Binary built against newer libstdc++ or glibc than the target has | Build in a container or sysroot matching the target OS; check `readelf -d` and symbol versions |
| Undefined references after mixing libraries | Different C++ ABI or compiler versions across packages | Align `compiler.libcxx` and versions (Conan profiles), rebuild all dependencies with the same toolchain |
| Wrong architecture library linked | Host paths leaking into a cross build | Restrict search to the sysroot, set `PKG_CONFIG_LIBDIR`, verify with `file` |
| pip builds a wheel from source on aarch64 for hours | No prebuilt wheel for the platform | Pre-build wheels in CI, or choose a package version that ships aarch64 wheels |
| Conda environment breaks after `pip install` | pip overwrote a Conda-managed package | Prefer Conda packages, keep pip installs last, recreate the environment from the spec file |
| apt refuses to install a required version | Conflicting pin or held package | `apt-cache policy pkg`, review `/etc/apt/preferences.d/`, `apt-mark showhold` |
| Cargo rebuilds the world unexpectedly | Changed flags, features, or toolchain invalidate the cache | Use consistent `RUSTFLAGS`, share cache with `sccache`, check `cargo build -v` |
| vcpkg reports version conflicts | `version>=` constraints without an appropriate baseline | Set `builtin-baseline`, add `overrides`, then update the baseline deliberately |
| Nix build fails on a prebuilt vendor binary | Binary expects standard paths (`/lib64/ld-linux...`) | Patch with `patchelf` or use `autoPatchelfHook`, or run in an FHS-compatible environment |
| `Conan: package ID mismatch, binary not found` | Profile settings differ from those used for the uploaded binaries | Compare `conan inspect` and profiles, and standardize profiles in the repository |

### Practical Exercise

**Example**: assemble a pinned, layered dependency setup for a small robot project

Project layout:

```text
robot_stack/
├── Dockerfile               # pins base image digest; apt layer
├── pyproject.toml
├── requirements.lock        # generated with hashes
├── conanfile.txt            # C++ dependencies
├── profiles/aarch64-linux   # Conan host profile
├── Cargo.toml
├── Cargo.lock
└── flake.nix                # optional: dev shell
```

```bash
# 1. System layer (inside the pinned base image)
apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake ninja-build pkg-config python3-venv

# 2. Python layer with hashes
python3 -m venv .venv && . .venv/bin/activate
pip install pip-tools
pip-compile --generate-hashes -o requirements.lock pyproject.toml
pip install --require-hashes -r requirements.lock

# 3. C++ layer: lock, then resolve for the robot's aarch64 profile
conan profile detect --force
conan lock create . -pr:h=profiles/aarch64-linux -pr:b=default
conan install . --lockfile=conan.lock -pr:h=profiles/aarch64-linux -pr:b=default --build=missing

# 4. Rust layer: reproducible and offline-capable
cargo vendor > .cargo/config.toml
cargo build --release --locked --offline --target aarch64-unknown-linux-gnu

# 5. Optional: reproducible developer shell
nix develop

# 6. Verify results before shipping
pip check
cargo tree -d
file build/Release/controller
```

**Output** (abbreviated)

```text
$ pip check
No broken requirements found.

$ cargo build --release --locked --offline --target aarch64-unknown-linux-gnu
   Compiling servo-driver v0.3.0
    Finished `release` profile [optimized] target(s) in 41.20s

$ file build/Release/controller
build/Release/controller: ELF 64-bit LSB pie executable, ARM aarch64, ...
```

Timings, messages, and output formats vary by tool version and hardware.

**Conclusion**

Package managers differ in scope, distribution model, and reproducibility guarantees. apt supplies the OS and ROS 2 foundation. pip and Conda handle Python environments, with Conda better suited to heavy native stacks. Conan and vcpkg solve the C and C++ library problem with configuration-aware binaries or pinned source builds. Cargo provides an integrated, lockfile-first workflow for Rust. Nix offers the most rigorous reproducibility across all languages. For robotics and automation products, the practical approach is a deliberate layering of these tools, with every layer pinned by hashes, lockfiles, baselines, or snapshots, private mirrors for availability, ABI-consistent toolchains for cross-compilation, and security scanning that produces an SBOM with each release.

**Related Topics**

- Repository snapshots and private apt mirrors (`aptly`, `apt-mirror`, Artifactory, Nexus)
- Debian packaging and `bloom` for publishing ROS 2 packages as `.deb`
- PEP 517, PEP 621, and PEP 668 in depth; `uv`, Poetry, and `pip-audit`
- Conan 2 lockfiles, `conan create`, package revisions, and Conan with Meson
- vcpkg registries, overlay ports, and binary cache backends
- `cargo-deny`, `cargo-audit`, `sccache`, and Rust embedded toolchains (`probe-rs`, `cargo-binutils`)
- Nix flakes, `dockerTools`, NixOS for robot images, and community ROS overlays
- Pixi, micromamba, `conda-lock`, and RoboStack
- Yocto and Buildroot as image-level dependency management
- Software Bill of Materials (SPDX, CycloneDX) and supply chain frameworks such as SLSA
- Dependency update automation (Renovate, Dependabot) and policy gating in CI
- Hermetic builds with Bazel as an alternative to language-level package managers