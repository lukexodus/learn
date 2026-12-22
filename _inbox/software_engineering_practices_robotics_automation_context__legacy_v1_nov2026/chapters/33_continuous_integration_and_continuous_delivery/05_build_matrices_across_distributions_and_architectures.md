## Build Matrices Across Distributions and Architectures


### Overview

A **build matrix** is a CI/CD construct that expands one job definition into many concrete jobs, one per combination of parameters such as operating system distribution, CPU architecture, compiler, language version, or dependency set. Instead of writing N near-identical jobs, you declare the axes once and the CI system computes the cross product (the **Cartesian product**) of the axis values.

In robotics and automation, matrices are essential because deployed software must run on heterogeneous targets:

- **Distributions:** ROS 2 releases are tied to specific Ubuntu releases (e.g., Humble with Ubuntu 22.04, Jazzy with Ubuntu 24.04). Industrial PCs may run Debian, RHEL-family, or Yocto-based images.
- **Architectures:** development machines are typically `x86_64` (amd64), while robots and edge devices are often `aarch64` (arm64), such as Jetson and Raspberry Pi boards, or 32-bit `armv7` on older hardware. Microcontroller targets add bare-metal triples such as `arm-none-eabi`. RISC-V is emerging.
- **Toolchain and dependency variants:** GCC vs Clang, Debug vs Release, with or without sanitizers, different library versions (PCL, OpenCV, Eigen, Boost).

A matrix catches "works on my machine" defects: an endianness assumption, a `char` signedness difference (`char` is signed on x86 but unsigned on many ARM ABIs), an unaligned access, a missing intrinsic, a glibc-version incompatibility, or a package that does not exist in one distribution's repositories.

**Note:** Syntax, runner availability, image tags, and platform limits vary by CI provider and change over time. Verify against current documentation before production use. Items tagged [Inference] or [Unverified] are less certain.

---

### Core Concepts Refresher

- **Cartesian product:** every combination of values across axes. Three axes with sizes $n_1, n_2, n_3$ yield $n_1 \cdot n_2 \cdot n_3$ jobs.
- **Target triple:** a string such as `aarch64-linux-gnu` identifying architecture, vendor/OS, and ABI/libc, used by compilers and cross-toolchains.
- **ABI (Application Binary Interface):** the binary-level contract (calling convention, struct layout, libc symbol versions) that determines whether compiled code runs on a given system.
- **Cross-compilation:** building on one architecture (the **host**) for another (the **target**).
- **Native build:** building on hardware (or full-system emulation) of the target architecture.
- **QEMU user-mode emulation:** running foreign-architecture binaries on the host by translating instructions, registered in Linux through `binfmt_misc`.
- **Multi-arch image / manifest list:** a container image reference that resolves to different per-architecture images depending on the pulling platform.
- **Fail-fast:** a matrix policy where one failing job cancels the remaining jobs.

---

### Matrix Dimensions in Robotics

| Axis | Typical values | Why it matters |
| --- | --- | --- |
| Distribution | `ubuntu:22.04`, `ubuntu:24.04`, `debian:12`, `fedora:latest`, `alpine` | Package names, glibc/musl, default compiler versions |
| Middleware release | ROS 2 Humble, Jazzy, Rolling | API changes, deprecated interfaces, supported OS |
| Architecture | `amd64`, `arm64`, `armv7`, `riscv64` | Endianness, alignment, SIMD, ABI |
| Compiler | GCC 11/13, Clang 15/18 | Warnings, language standard support, optimizer behavior |
| Build type | Debug, Release, RelWithDebInfo | `assert` behavior, optimizer-exposed undefined behavior |
| Sanitizer | ASan, UBSan, TSan, none | Memory/thread defects (note: ASan and TSan cannot be combined) |
| Dependency version | min supported, latest | Compatibility ranges |
| Language version | Python 3.10/3.12, C++17/20 | Syntax and library availability |
| Hardware backend | CPU, CUDA, TensorRT | Accelerated paths (usually self-hosted, see below) |

---

### Architecture of a Multi-Target Build Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" role="img" aria-labelledby="t1">
<title id="t1">Build Matrix Fan-Out and Fan-In (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Build Matrix Fan-Out and Fan-In (svg_diagram)</text>
<rect x="20" y="170" width="140" height="70" rx="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2" />
<text x="90" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0c4a6e">Commit / PR</text>
<text x="90" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">Matrix definition</text>
<rect x="230" y="60" width="210" height="45" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="335" y="87" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#064e3b">ubuntu-22.04 / amd64 / gcc</text>
<rect x="230" y="125" width="210" height="45" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="335" y="152" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#064e3b">ubuntu-22.04 / arm64 / gcc</text>
<rect x="230" y="190" width="210" height="45" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="335" y="217" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#064e3b">ubuntu-24.04 / amd64 / clang</text>
<rect x="230" y="255" width="210" height="45" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="335" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#064e3b">ubuntu-24.04 / arm64 / clang</text>
<rect x="230" y="320" width="210" height="45" rx="6" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="335" y="347" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#064e3b">debian-12 / armv7 / gcc (QEMU)</text>
<rect x="520" y="60" width="150" height="305" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="595" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#78350f">Per-job outputs</text>
<text x="595" y="125" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Binaries / .deb</text>
<text x="595" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Test reports</text>
<text x="595" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Coverage data</text>
<text x="595" y="215" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">Build logs</text>
<rect x="740" y="170" width="140" height="70" rx="8" fill="#ede9fe" stroke="#7c3aed" stroke-width="2" />
<text x="810" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4c1d95">Aggregate job</text>
<text x="810" y="220" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4c1d95">Gate + publish</text>
<line x1="160" y1="205" x2="230" y2="82" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="160" y1="205" x2="230" y2="147" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="160" y1="205" x2="230" y2="212" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="160" y1="205" x2="230" y2="277" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="160" y1="205" x2="230" y2="342" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="205" x2="520" y2="205" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="670" y1="205" x2="740" y2="205" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="450" y="405" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Fan-out: one definition becomes N jobs. Fan-in: one gate decides pass or fail.</text>
</svg>

---

### Three Strategies for Multi-Architecture Builds

```mermaid
flowchart TD
    A[Need an arm64 or armv7 artifact] --> B{Native arm64 runner available?}
    B -- Yes --> C[Native build]
    B -- No --> D{Build is compute heavy?}
    D -- Yes --> E[Cross-compile with sysroot]
    D -- No --> F[QEMU emulated build]
    C --> G[Run tests on real target ISA]
    E --> H{Need to run tests?}
    H -- Yes --> I[Run tests under QEMU or on a rig]
    H -- No --> J[Package artifact]
    F --> G
    G --> J
    I --> J
```

| Strategy | How it works | Speed | Fidelity | Typical use |
| --- | --- | --- | --- | --- |
| **Native** | Runner has the target CPU (arm64 hosted or self-hosted runner, Jetson, Raspberry Pi) | Fastest for tests | Highest (real CPU, real kernel) | Final validation, GPU/accelerator paths |
| **Cross-compile** | x86_64 host with a cross-toolchain and a target sysroot | Fast builds | Build is faithful, tests need a target | Large C++ codebases, firmware |
| **Emulated (QEMU)** | Foreign binaries translated at runtime | Often an order of magnitude or more slower [Unverified: varies widely by workload] | High ISA fidelity, but timing, threading, and some syscalls differ | Occasional builds, packaging, small test suites |

**Fidelity caveat:** QEMU user-mode emulation is not a performance or real-time proxy. Timing-sensitive robotics tests (control loops, real-time scheduling, DDS latency) must run on real hardware.

---

### GitHub Actions Matrix Syntax

#### Basic cross product

```yaml
name: build-matrix
on:
  push:
    branches: [main]
  pull_request:

permissions:
  contents: read

jobs:
  build:
    name: ${{ matrix.distro }}-${{ matrix.arch }}-${{ matrix.compiler }}
    runs-on: ${{ matrix.runner }}
    strategy:
      fail-fast: false
      max-parallel: 6
      matrix:
        distro: [ubuntu-22.04, ubuntu-24.04]
        arch: [amd64, arm64]
        compiler: [gcc, clang]
        include:
          - arch: amd64
            runner: ubuntu-24.04
          - arch: arm64
            runner: ubuntu-24.04-arm   # hosted arm64 label; availability depends on plan/repo visibility
        exclude:
          - distro: ubuntu-22.04
            compiler: clang
    steps:
      - uses: actions/checkout@v4
      - name: Build and test
        run: ./ci/build.sh --distro "${{ matrix.distro }}" --compiler "${{ matrix.compiler }}"
```

This expands $2 \times 2 \times 2 = 8$ combinations, minus the two excluded (`ubuntu-22.04` with `clang`, for each arch), giving $8 - 2 = 6$ jobs.

#### How `include` and `exclude` behave

- `exclude` removes combinations from the generated product. Each exclude entry removes every combination that matches all of its keys.
- `include` entries are processed after `exclude`. An include entry that only adds keys not already present in an original combination is **merged into every matching original combination**. If it cannot be merged into any, it becomes a **new standalone job**.
- A key defined in the original matrix is not overwritten by `include`. Added keys can be overwritten by later `include` entries. [Unverified] Edge-case merge semantics have nuances. Check the current "matrix" documentation when combining many includes.
- The `runner` key above is added by `include` to each combination whose `arch` matches, which is a common pattern to derive the runner from an axis.

#### Platform limits

GitHub documents a maximum of 256 jobs generated per matrix per workflow run [verify against current docs]. Because a matrix can silently explode, compute the size before adding axes.

#### Dynamic matrices from JSON

When the matrix depends on repository contents (e.g., which packages changed), compute it in a prior job:

```yaml
jobs:
  plan:
    runs-on: ubuntu-24.04
    outputs:
      matrix: ${{ steps.gen.outputs.matrix }}
    steps:
      - uses: actions/checkout@v4
      - id: gen
        run: |
          python3 ci/gen_matrix.py > matrix.json
          echo "matrix=$(jq -c . matrix.json)" >> "$GITHUB_OUTPUT"

  build:
    needs: plan
    runs-on: ${{ matrix.runner }}
    strategy:
      fail-fast: false
      matrix: ${{ fromJSON(needs.plan.outputs.matrix) }}
    steps:
      - run: echo "Building ${{ matrix.package }} for ${{ matrix.arch }}"
```

`ci/gen_matrix.py` (example):

```python
import json
import itertools
import subprocess

def changed_packages():
    out = subprocess.check_output(
        ["git", "diff", "--name-only", "origin/main...HEAD"], text=True
    )
    pkgs = {line.split("/")[0] for line in out.splitlines() if "/" in line}
    return sorted(pkgs) or ["all"]

ARCHES = {"amd64": "ubuntu-24.04", "arm64": "ubuntu-24.04-arm"}

matrix = {
    "include": [
        {"package": pkg, "arch": arch, "runner": runner}
        for pkg, (arch, runner) in itertools.product(changed_packages(), ARCHES.items())
    ]
}
print(json.dumps({"include": matrix["include"]}))
```

Emitting a flat `include` list gives full control over each job and avoids implicit cross-product explosions.

#### Matrix-wide job gating (aggregate job)

Branch protection should require **one stable check**, not N matrix job names that change when axes change:

```yaml
  ci-gate:
    if: always()
    needs: [build]
    runs-on: ubuntu-24.04
    steps:
      - name: Fail if any matrix job failed or was cancelled
        run: |
          [ "${{ needs.build.result }}" = "success" ] || exit 1
```

---

### Distribution Axis: Containers and Package Managers

Hosted runners provide a limited set of OS images. To test across many distributions, run the job **inside a container** for each distribution:

```yaml
jobs:
  build:
    runs-on: ubuntu-24.04
    strategy:
      fail-fast: false
      matrix:
        image:
          - ubuntu:22.04
          - ubuntu:24.04
          - debian:12
          - fedora:41
    container: ${{ matrix.image }}
    steps:
      - name: Install base tools (distro-aware)
        run: |
          if command -v apt-get >/dev/null; then
            apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y build-essential cmake git
          elif command -v dnf >/dev/null; then
            dnf install -y gcc-c++ cmake git make
          fi
      - uses: actions/checkout@v4
      - run: cmake -S . -B build && cmake --build build -j"$(nproc)" && ctest --test-dir build --output-on-failure
```

Practical points:

- A job container shares the **host kernel**. It tests userland (libc, packages, toolchains), not kernel-dependent behavior (real-time patches, kernel modules, device drivers).
- Package names differ between ecosystems (`libopencv-dev` on Debian-family, `opencv-devel` on RPM-family). Encode these mappings in a matrix variable or a per-distro script rather than conditionals scattered through steps.
- Some actions (including `actions/checkout`) need tools such as `git` or Node.js in minimal images. Install prerequisites first when using bare distribution images.
- Alpine uses **musl** libc, which behaves differently from glibc (DNS resolution, `iconv`, locale, some threading and `dlopen` behavior). Binaries linked against glibc do not run on musl and vice versa.
- Container jobs on GitHub Actions are Linux-only.

#### ROS 2 across distributions

ROS 2 releases target specific platforms (REP 2000 lists them). A common approach is to build against the matching ROS image:

```yaml
strategy:
  fail-fast: false
  matrix:
    include:
      - ros_distro: humble
        image: ros:humble-ros-base
      - ros_distro: jazzy
        image: ros:jazzy-ros-base
container: ${{ matrix.image }}
steps:
  - uses: actions/checkout@v4
    with:
      path: src/my_robot_pkg
  - name: Resolve dependencies
    run: |
      apt-get update
      rosdep update --rosdistro "${{ matrix.ros_distro }}"
      rosdep install --from-paths src --ignore-src -y --rosdistro "${{ matrix.ros_distro }}"
  - name: Build and test
    shell: bash
    run: |
      source /opt/ros/${{ matrix.ros_distro }}/setup.bash
      colcon build --event-handlers console_cohesion+
      colcon test --return-code-on-test-failure
      colcon test-result --verbose
```

Pair this with a conditional-compilation or API-compat layer (e.g., `#if` on `RCLCPP_VERSION_MAJOR`, or `__has_include`) where interfaces differ across releases, and keep the matrix as the executable proof that the compatibility layer works.

---

### Architecture Axis

#### Native arm64 runners

The most reliable approach is to run jobs on real arm64 machines. Options include provider-hosted arm64 runners (available on several CI services, with availability depending on plan and repository visibility), cloud arm64 instances registered as self-hosted runners, and edge boards (Jetson, Raspberry Pi) acting as runners for hardware-dependent stages.

#### QEMU emulation with Docker Buildx

Register emulators once per job, then build for several platforms:

```yaml
steps:
  - uses: actions/checkout@v4
  - uses: docker/setup-qemu-action@v3
  - uses: docker/setup-buildx-action@v3
  - uses: docker/build-push-action@v6
    with:
      context: .
      platforms: linux/amd64,linux/arm64,linux/arm/v7
      push: false
      cache-from: type=gha
      cache-to: type=gha,mode=max
```

Equivalent manual setup:

```bash
docker run --privileged --rm tonistiigi/binfmt --install all
docker buildx create --use
docker buildx build --platform linux/amd64,linux/arm64 -t example/robot:dev .
```

#### Efficient multi-arch images: cross-compile inside the Dockerfile

Running the entire compile under emulation is slow. A Dockerfile can run the compiler **natively on the build host** and target the foreign architecture using Buildx platform arguments:

```dockerfile
# syntax=docker/dockerfile:1
FROM --platform=$BUILDPLATFORM ubuntu:24.04 AS build
ARG TARGETARCH
RUN apt-get update && apt-get install -y --no-install-recommends \
      cmake ninja-build g++ \
      g++-aarch64-linux-gnu g++-arm-linux-gnueabihf && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY . .
RUN case "$TARGETARCH" in \
      amd64) TC=/src/cmake/toolchains/native.cmake ;; \
      arm64) TC=/src/cmake/toolchains/aarch64-linux-gnu.cmake ;; \
      arm)   TC=/src/cmake/toolchains/armhf-linux-gnueabihf.cmake ;; \
    esac && \
    cmake -S . -B build -G Ninja -DCMAKE_TOOLCHAIN_FILE="$TC" -DCMAKE_BUILD_TYPE=Release && \
    cmake --build build

FROM ubuntu:24.04
COPY --from=build /src/build/robot_node /usr/local/bin/robot_node
ENTRYPOINT ["robot_node"]
```

Key variables: `BUILDPLATFORM` (where the build runs), `TARGETPLATFORM`, `TARGETARCH`, `TARGETVARIANT` (target). The final stage has no `--platform=$BUILDPLATFORM`, so it resolves to the target platform's base image.

#### CMake toolchain file for cross-compilation

`cmake/toolchains/aarch64-linux-gnu.cmake`:

```cmake
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)

# Where target libraries and headers live (a sysroot built from the target distro)
set(CMAKE_SYSROOT /opt/sysroots/aarch64-ubuntu2404)
set(CMAKE_FIND_ROOT_PATH ${CMAKE_SYSROOT})

# Run build tools on the host, but search libraries/headers/packages in the sysroot
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

# Let ctest run target binaries through user-mode QEMU when available
set(CMAKE_CROSSCOMPILING_EMULATOR qemu-aarch64-static;-L;${CMAKE_SYSROOT})
```

Setting `CMAKE_CROSSCOMPILING_EMULATOR` makes `ctest` and `add_test` wrap test executables with the emulator, so unit tests can run on the x86_64 host. This verifies ISA-level correctness, not timing.

#### Multi-arch Debian packages (.deb)

Cross-building requires **multiarch** dependencies (`libfoo-dev:arm64`). On Debian-family systems:

```bash
dpkg --add-architecture arm64
# Restrict amd64 sources to the primary mirror and add ports for arm64 in sources entries
apt-get update
apt-get install -y libeigen3-dev:arm64 libboost-dev:arm64
```

Mixing architectures in repository sources requires correct `[arch=...]` or `Architectures:` restrictions, because Ubuntu serves non-amd64 architectures from the `ports` mirror. Misconfigured sources are a frequent source of `404` errors.

Alternative: use `sbuild`/`pbuilder` with `--host=arm64`, or `debootstrap`/`mmdebstrap --arch=arm64` to produce a clean target sysroot or chroot.

#### Bare-metal / MCU targets

For microcontrollers, the "architecture" axis becomes a set of boards, toolchain triples, and linker scripts:

```yaml
matrix:
  include:
    - board: stm32h7_nucleo
      toolchain: arm-none-eabi
      preset: stm32h7-release
    - board: esp32s3
      toolchain: xtensa-esp32s3-elf
      preset: esp32s3-release
    - board: rp2040
      toolchain: arm-none-eabi
      preset: rp2040-release
```

Build all in CI, then run only the hardware-dependent stage on rigs with attached boards (see HIL pipelines).

---

### Architecture-Sensitive Defects a Matrix Exposes

| Defect class | Typical cause | Matrix axis that reveals it |
| --- | --- | --- |
| Wrong `char` signedness assumptions | `char` signed on x86, unsigned on many ARM ABIs | arm64 / armv7 |
| Unaligned access faults or slowdowns | Casting byte buffers to wider types | armv7, some embedded cores |
| Endianness bugs in serialization | Assuming little-endian wire format | big-endian target (e.g., s390x emulated) |
| `long` / `size_t` width assumptions | 32-bit vs 64-bit | armv7 vs arm64 |
| 32-bit `time_t` overflow | Legacy 32-bit ABIs | armv7, i386 |
| SIMD intrinsic misuse | `#include <immintrin.h>` unconditionally | arm64 (NEON) |
| Floating-point result differences | FMA contraction, x87 vs SSE, `-ffast-math` | compiler and arch axes |
| Missing symbol / ABI mismatch | Newer glibc than target runtime | older-distro axis |
| Package unavailable | Different repository sets | distro axis |
| Data races visible only on weaker memory models | Reliance on x86's strong memory ordering | arm64 (weaker model) |

Floating-point reproducibility deserves attention in robotics (kinematics, state estimators). Results may differ in the last bits across architectures and compilers, so tests should assert within tolerances, e.g.:

$$\lvert x_{\text{computed}} - x_{\text{expected}} \rvert \le \epsilon_{\text{abs}} + \epsilon_{\text{rel}} \lvert x_{\text{expected}} \rvert$$



---

### GitLab CI Equivalent

GitLab uses `parallel: matrix:` and runner `tags` for architecture routing:

```yaml
build:
  stage: build
  parallel:
    matrix:
      - ARCH: [amd64]
        IMAGE: ["ubuntu:22.04", "ubuntu:24.04", "debian:12"]
        TAGS: ["x86-runner"]
      - ARCH: [arm64]
        IMAGE: ["ubuntu:24.04"]
        TAGS: ["arm64-runner"]
  tags:
    - $TAGS
  image: $IMAGE
  script:
    - ./ci/build.sh "$ARCH"
```

Notes: matrix variables are exposed as environment variables; `parallel:matrix` has a documented job-count limit (verify current limit); `tags` accepting variables is supported but verify behavior on your GitLab version.

### Jenkins Equivalent

```groovy
pipeline {
  agent none
  stages {
    stage('Matrix build') {
      matrix {
        axes {
          axis { name 'DISTRO'; values 'ubuntu-22.04', 'ubuntu-24.04' }
          axis { name 'ARCH';   values 'amd64', 'arm64' }
        }
        excludes {
          exclude {
            axes { axis { name 'DISTRO'; values 'ubuntu-22.04' }
                   axis { name 'ARCH';   values 'arm64' } }
          }
        }
        agent { label "${ARCH}" }
        stages {
          stage('Build') { steps { sh "./ci/build.sh ${DISTRO} ${ARCH}" } }
        }
      }
    }
  }
}
```

---

### Combining Per-Arch Artifacts into a Multi-Arch Manifest

When each architecture is built on its own runner (native strategy), publish per-arch images and then stitch them into one manifest list:

```yaml
jobs:
  build:
    strategy:
      matrix:
        include:
          - arch: amd64
            runner: ubuntu-24.04
          - arch: arm64
            runner: ubuntu-24.04-arm
    runs-on: ${{ matrix.runner }}
    steps:
      - uses: actions/checkout@v4
      - uses: docker/setup-buildx-action@v3
      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - uses: docker/build-push-action@v6
        with:
          context: .
          push: true
          tags: ghcr.io/example/robot:${{ github.sha }}-${{ matrix.arch }}

  manifest:
    needs: build
    runs-on: ubuntu-24.04
    permissions:
      packages: write
    steps:
      - uses: docker/setup-buildx-action@v3
      - uses: docker/login-action@v3
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - name: Create multi-arch manifest
        run: |
          docker buildx imagetools create \
            -t ghcr.io/example/robot:latest \
            ghcr.io/example/robot:${{ github.sha }}-amd64 \
            ghcr.io/example/robot:${{ github.sha }}-arm64
```

The `build` job also needs `permissions: packages: write` for the push to succeed. Consumers then run `docker pull ghcr.io/example/robot:latest` on any supported architecture and receive the matching variant.

---

### Controlling Matrix Cost and Size

#### Job-count arithmetic

For axes with sizes $n_1, \dots, n_k$ and a set $E$ of excluded combinations:

$$N = \prod_{i=1}^{k} n_i - \lvert E \rvert$$

Wall-clock time with $N$ jobs of mean duration $\bar{t}$, $p$ parallel slots:

$$T_{\text{wall}} \approx \left\lceil \frac{N}{p} \right\rceil \cdot \bar{t}$$

Cost in runner-minutes is approximately $N \cdot \bar{t}$, multiplied by any per-OS or per-architecture rate your provider applies.

**Example:** 3 distros $\times$ 3 architectures $\times$ 2 compilers $\times$ 2 build types $=36$ jobs. At $\bar{t} = 15$ min that is 540 runner-minutes per push, and with $p = 6$, $T_{\text{wall}} \approx 6 \cdot 15 = 90$ min.

#### Tiering strategy

| Tier | Trigger | Contents |
| --- | --- | --- |
| **Fast PR gate** | Every push / PR | Primary distro, amd64 + arm64, one compiler, Release; unit tests |
| **Extended** | Merge to main | Add second compiler, Debug, sanitizers, second distro |
| **Nightly / weekly** | Schedule | Full cross product, QEMU-emulated rare arches, minimum and latest dependency versions, long-running tests |
| **Release** | Tag | Full matrix, packaging, signing, SBOM, multi-arch manifest |

```yaml
on:
  pull_request:
  schedule:
    - cron: "0 2 * * *"
jobs:
  plan:
    runs-on: ubuntu-24.04
    outputs:
      matrix: ${{ steps.m.outputs.matrix }}
    steps:
      - id: m
        run: |
          if [ "${{ github.event_name }}" = "schedule" ]; then
            echo 'matrix={"distro":["ubuntu-22.04","ubuntu-24.04","debian-12"],"arch":["amd64","arm64"],"compiler":["gcc","clang"]}' >> "$GITHUB_OUTPUT"
          else
            echo 'matrix={"distro":["ubuntu-24.04"],"arch":["amd64","arm64"],"compiler":["gcc"]}' >> "$GITHUB_OUTPUT"
          fi
```

#### Other cost levers

- **Path filtering / change detection:** build only packages affected by the diff (and their reverse dependencies, computed from the package dependency graph).
- **Caching:** use `ccache` or `sccache` keyed by distro, architecture, compiler, and build type. Cache keys that omit an axis cause cross-contamination, so include every axis that affects object code.
- **Artifact reuse:** build once per (distro, arch) and fan out *test* jobs from the artifact instead of rebuilding per test configuration.
- **`fail-fast`:** `true` saves minutes on obviously broken commits, but `false` gives complete diagnostics across the matrix. A common choice is `fail-fast: true` on PR gates and `false` on nightly runs.
- **`max-parallel`:** protects limited resources such as a few self-hosted arm64 rigs.
- **Concurrency cancellation:** cancel superseded runs of the same PR to free capacity (`concurrency: { group: ..., cancel-in-progress: true }`). Do not apply this to release or hardware-lock workflows.

#### Caching example

```yaml
- uses: actions/cache@v4
  with:
    path: ~/.cache/ccache
    key: ccache-${{ matrix.distro }}-${{ matrix.arch }}-${{ matrix.compiler }}-${{ hashFiles('**/CMakeLists.txt') }}
    restore-keys: |
      ccache-${{ matrix.distro }}-${{ matrix.arch }}-${{ matrix.compiler }}-
```

---

### Testing Strategy per Axis

| Test type | amd64 hosted | arm64 native | arm64 QEMU | Real robot / rig |
| --- | --- | --- | --- | --- |
| Unit tests (pure logic) | Yes | Yes | Yes (slow) | Optional |
| Sanitizer builds | Yes | Yes | Often impractical [Unverified: ASan under QEMU is limited] | Rare |
| Integration (ROS 2 nodes, loopback DDS) | Yes | Yes | Possible but slow | Optional |
| Performance / latency benchmarks | Indicative only | Indicative | **Not meaningful** | Authoritative |
| Real-time scheduling, `PREEMPT_RT` | No | No | No | Required |
| Sensor / actuator I/O | No | No | No | Required |

Guidelines:

- Assert **behavior** with tolerances, not exact floating-point equality across architectures.
- Keep performance benchmarks on dedicated, quiet hardware and compare against a baseline from the *same* machine class.
- Tag tests by capability (`requires_hardware`, `requires_gpu`, `slow`) and select them per matrix entry, instead of skipping silently. Report skips explicitly.

---

### Reproducibility and Supply Chain

- **Pin base images by digest** (`ubuntu:24.04@sha256:...`) in release matrices, so a moving tag does not change results unexpectedly. Use floating tags in a canary job to detect upstream breakage early.
- **Pin toolchain versions** (compiler, CMake, Conan/vcpkg baselines) and record them in build metadata.
- **Lock dependencies:** use lockfiles (`conan.lock`, `vcpkg.json` baselines, `requirements.txt` with hashes, `rosdep` snapshots or a pinned `ros2.repos`).
- **Generate an SBOM and provenance** per matrix entry (e.g., SLSA provenance, CycloneDX/SPDX) so each (distro, arch) artifact is traceable.
- **Reproducible builds:** set `SOURCE_DATE_EPOCH`, use `-ffile-prefix-map`, and avoid embedding timestamps or absolute paths. [Inference] Bit-for-bit reproducibility across different runners requires controlling the whole toolchain and is not guaranteed by default.
- **Pin third-party actions** by full commit SHA and restrict the allowed set in organization policy.
- **Sign artifacts** in a separate hardened release stage, not inside general-purpose matrix jobs.

---

### Troubleshooting

| Symptom | Likely cause | Check / fix |
| --- | --- | --- |
| `exec format error` | Running a foreign-arch binary without emulator registered | Install QEMU/binfmt (`docker/setup-qemu-action`), or confirm the runner architecture |
| arm64 job queued indefinitely | Runner label not available for your plan or repo visibility | Verify the label in provider docs, or provision a self-hosted arm64 runner |
| `404` fetching `arm64` packages on Ubuntu | `ports.ubuntu.com` not configured for non-amd64 arch | Add arch-restricted sources, then `apt-get update` |
| Link errors: `GLIBC_2.xx not found` at runtime | Built on newer distro than the deployment target | Build on the oldest supported distro, or use a container with an older glibc |
| Wrong `pkg-config` or library picked in cross build | Host libraries leaking into the search path | Set `PKG_CONFIG_SYSROOT_DIR`, `PKG_CONFIG_LIBDIR`, and CMake `FIND_ROOT_PATH_MODE_*` |
| QEMU build extremely slow | Whole compile under emulation | Cross-compile with `--platform=$BUILDPLATFORM`, or use a native runner |
| Matrix generates more jobs than expected | `include` entries interpreted as new combinations | Print the expanded matrix in a plan job and review it |
| Required status checks break after adding an axis | Branch protection pinned to old job names | Require the single aggregate gate job |
| ccache misses constantly | Cache key lacks an axis, or paths differ | Include distro/arch/compiler in key, use `-ffile-prefix-map`, verify `ccache -s` |
| Tests pass on amd64, crash on arm64 | Alignment, memory-order, signedness, or SIMD assumptions | Run UBSan on arm64, review `reinterpret_cast`, check atomics, use explicit-width types |
| Flaky timing tests under emulation | Emulated clock and scheduling | Mark as hardware-only, or use logical clocks and deterministic simulation time |
| Container job missing `git` or Node | Minimal base image | Install prerequisites before `actions/checkout` |

---

**Key Points**

- A build matrix expands one job definition into the Cartesian product of axes (distro, architecture, compiler, build type, dependency version), turning portability claims into automatically verified facts.
- Choose the architecture strategy by purpose: **native** for fidelity and tests, **cross-compile** for fast builds of large codebases, **QEMU** for convenience and occasional builds. QEMU is not a performance or real-time proxy.
- Use **container jobs** to cover many distributions on a single runner type, remembering that containers share the host kernel.
- Use `include` and `exclude` deliberately, print or review the expanded matrix, and watch the platform's job limit.
- Gate merges on **one aggregate job** so branch protection survives matrix changes.
- Control cost with **tiered matrices** (PR, merge, nightly, release), path-based change detection, per-axis cache keys, and build-once, test-many artifact reuse.
- Architecture-specific bugs (signedness, alignment, endianness, memory ordering, SIMD, `time_t`) are the main reason to run arm64 and 32-bit entries.
- Assert floating-point behavior with tolerances, and keep latency, real-time, and I/O validation on real hardware.
- Pin base images, toolchains, and dependencies for release builds, and produce SBOM and provenance per matrix entry.
- Publish per-arch artifacts, then combine them into a **multi-arch manifest** for consumers.

**Conclusion**

Build matrices across distributions and architectures convert the heterogeneity of robotics deployment targets into a systematic, automated test surface. The effective design is layered: a small, fast matrix on every change, progressively wider matrices on merge and nightly schedules, and real-hardware validation for timing- and I/O-sensitive behavior. Combined with caching, artifact reuse, pinned inputs, and an aggregate gate, teams get broad compatibility assurance without unbounded CI cost.

**Related Topics**

- Self-hosted runners with attached hardware and HIL pipelines
- Cross-compilation toolchains and sysroot construction (CMake, Yocto, Buildroot)
- Multi-arch container image strategies (Buildx, manifest lists, distroless bases)
- ROS 2 package release pipelines (bloom, `ros_buildfarm`, REP 2000 platform support)
- Dependency management with Conan, vcpkg, and rosdep, including lockfiles
- Sanitizers and static analysis across architectures (ASan, UBSan, TSan, clang-tidy)
- Software-in-the-loop simulation (QEMU system mode, Renode, Gazebo) in CI
- Reproducible builds and supply-chain security (SBOM, SLSA, artifact signing)
- Compiler caching (ccache, sccache) and remote build caches (Bazel, distcc)
- Flaky test detection and per-axis failure analytics