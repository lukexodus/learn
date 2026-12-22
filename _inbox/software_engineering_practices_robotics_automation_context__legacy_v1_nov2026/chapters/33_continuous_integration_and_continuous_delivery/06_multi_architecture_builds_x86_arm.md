## Multi Architecture Builds (x86, ARM)


### Overview

A **multi-architecture build** produces software artifacts (binaries, packages, container images, firmware) for more than one CPU instruction set architecture (ISA) from a single source tree and a single CI pipeline. In robotics and automation the two dominant families are:

- **x86 / x86_64 (amd64):** developer workstations, simulation servers, industrial PCs, and cloud CI.
- **ARM (armv7, aarch64/arm64):** the compute modules inside most robots and edge devices, such as NVIDIA Jetson, Raspberry Pi, NXP i.MX, Rockchip boards, and Apple Silicon development machines. Microcontrollers (Cortex-M) are a related ARM family targeted with bare-metal toolchains.

The core engineering problem is that code is developed on one architecture, validated in CI on another, and deployed on a third. A multi-arch pipeline makes every target a first-class, continuously verified output instead of a late-stage porting surprise.

**Note:** Tool flags, runner labels, package names, and platform limits vary by tool version and CI provider. Verify against current documentation before production use. Items tagged [Inference] or [Unverified] are less certain.

---

### Core Concepts Refresher

- **ISA (Instruction Set Architecture):** the machine-level instruction contract of a CPU family (x86-64, AArch64, ARMv7).
- **ABI (Application Binary Interface):** calling convention, data layout, and libc symbol conventions that determine whether compiled code can run on a given system.
- **Target triple:** a string such as `aarch64-linux-gnu` or `arm-linux-gnueabihf` naming architecture, vendor/OS, and ABI. `hf` means hard-float ABI.
- **Host vs. build vs. target:** the **build** machine compiles, the **host** machine runs the result, and the **target** (relevant for compilers themselves) is what a compiler emits code for. For ordinary cross-compilation, the build machine is x86_64 and the host is the ARM device.
- **Sysroot:** a directory tree containing the target's headers and libraries, used so a cross-compiler links against target-compatible libraries.
- **QEMU user-mode emulation:** translates foreign-architecture Linux binaries on the fly, registered through the kernel's `binfmt_misc` mechanism.
- **Manifest list (OCI image index):** a registry object that maps platforms (`linux/amd64`, `linux/arm64`) to per-architecture image manifests, so one image tag works everywhere.
- **Fat/universal binary:** a single file containing code for several architectures (macOS universal binaries). Linux generally uses separate per-architecture artifacts instead.

---

### x86-64 vs. ARM: What Actually Differs

| Property | x86-64 | AArch64 / ARMv7 | Practical consequence |
| --- | --- | --- | --- |
| Instruction encoding | CISC, variable length | RISC, mostly fixed length | Different compilers backends, different code size and tuning |
| SIMD | SSE, AVX, AVX-512 | NEON, SVE (AArch64); NEON optional on ARMv7 | Hand-written intrinsics are not portable |
| Memory model | Strong (TSO-like) | Weak | Data races that never show on x86 can appear on ARM |
| `char` signedness | Signed by default (GCC/Clang) | Unsigned by default on most ARM Linux ABIs | Comparisons and arithmetic with `char` change behavior |
| Unaligned access | Generally tolerated | Allowed on AArch64 for normal memory; may fault on ARMv7 or for device memory | Casting byte buffers to wider types can crash |
| `long double` | 80-bit x87 extended | 64-bit double on ARMv7; 128-bit quad on AArch64 | Numeric output differs |
| Word size | 64-bit | 64-bit (AArch64) or 32-bit (ARMv7) | `size_t`, `long`, and `time_t` widths |
| Endianness | Little | Little in practice on Linux | Big-endian ARM is rare, but protocol code should not assume it |
| Floating-point contraction | FMA only with specific flags/targets | FMA commonly available and contracted | Last-bit differences in kinematics and estimators |

The `char` signedness difference is the classic trap. Code that relies on `char` being signed misbehaves on ARM unless it uses `signed char` or `int8_t` explicitly:

```cpp
// Fragile: result depends on platform signedness of char
char c = static_cast<char>(0xFF);
if (c < 0) { /* true on x86, false on typical ARM Linux */ }

// Portable
int8_t  s = static_cast<int8_t>(0xFF);   // always -1
uint8_t u = 0xFF;                        // always 255
```

---

### Strategy Selection

```mermaid
flowchart TD
    A[Need ARM artifact from CI] --> B{Native ARM runner available?}
    B -- Yes --> C[Native build and test]
    B -- No --> D{Compile heavy C++ or firmware?}
    D -- Yes --> E[Cross-compile on x86 with sysroot]
    D -- No --> F[QEMU emulated build]
    E --> G{Need to execute tests?}
    G -- Yes --> H[QEMU user-mode or real device]
    G -- No --> I[Package artifact]
    C --> I
    F --> I
    H --> I
    I --> J[Publish per-arch artifacts]
    J --> K[Combine into multi-arch manifest]
```

| Strategy | Mechanism | Build speed | Fidelity | Best for |
| --- | --- | --- | --- | --- |
| **Native** | Runner has the target CPU | Fast | Highest: real ISA, kernel, memory model | Test execution, release validation, accelerator code |
| **Cross-compile** | x86 host runs a cross-toolchain against an ARM sysroot | Fast (near-native compile speed) | Faithful binary; running it requires an ARM environment | Large C/C++ projects, firmware, ROS 2 workspaces |
| **QEMU emulation** | Foreign instructions translated at runtime | Slow, often several times to over an order of magnitude [Unverified: highly workload dependent] | High ISA fidelity; timing, threading, and some syscalls differ | Simple setups, small projects, packaging steps |

**Decision rule:** prefer native runners when available; otherwise cross-compile for the build and use emulation only for the steps that must execute target binaries. Never use emulated timing as evidence of real performance or real-time behavior.

---

### Strategy 1: Native Builds

#### Provider-hosted ARM runners

Several CI providers offer ARM64 runners. On GitHub Actions, arm64 hosted labels such as `ubuntu-24.04-arm` exist, with availability depending on plan and repository visibility [verify against current documentation].

```yaml
name: native-multiarch
on: [push, pull_request]

permissions:
  contents: read

jobs:
  build:
    name: build-${{ matrix.arch }}
    runs-on: ${{ matrix.runner }}
    strategy:
      fail-fast: false
      matrix:
        include:
          - arch: amd64
            runner: ubuntu-24.04
          - arch: arm64
            runner: ubuntu-24.04-arm
    steps:
      - uses: actions/checkout@v4
      - name: Show architecture
        run: uname -m          # x86_64 or aarch64
      - name: Build and test
        run: |
          cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
          cmake --build build
          ctest --test-dir build --output-on-failure
```

#### Self-hosted ARM runners

For robot-specific targets (Jetson with CUDA/TensorRT, Raspberry Pi with camera stacks), a self-hosted runner on the actual board gives access to real drivers and accelerators. Considerations:

- Run the runner as an unprivileged user and use ephemeral runners where feasible.
- Use a dedicated build step on a larger ARM server for compilation and reserve the small board for test execution.
- Label runners by capability (`arm64`, `jetson-orin`, `cuda`) so jobs route correctly.

#### Cloud ARM instances

Cloud providers offer ARM server instances (e.g., AWS Graviton, Ampere-based offerings) that can be registered as CI runners or used by build farms. [Inference] These are typically a good price-performance choice for native arm64 compilation compared with emulation.

---

### Strategy 2: Cross-Compilation

#### Toolchain installation (Debian/Ubuntu)

```bash
sudo apt-get update
sudo apt-get install -y \
  gcc-aarch64-linux-gnu g++-aarch64-linux-gnu \
  gcc-arm-linux-gnueabihf g++-arm-linux-gnueabihf \
  qemu-user-static binfmt-support
```

Package names for cross-toolchains differ across distributions. Clang can also cross-compile with `--target=aarch64-linux-gnu --sysroot=...` since it is a native cross-compiler, but it still needs target headers and libraries.

#### CMake toolchain file

`cmake/toolchains/aarch64-linux-gnu.cmake`:

```cmake
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)

set(CMAKE_SYSROOT /opt/sysroots/aarch64-ubuntu2404)
set(CMAKE_FIND_ROOT_PATH ${CMAKE_SYSROOT})

# Programs run on the build host; libraries/headers/packages come from the sysroot
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

# Allow ctest to execute target binaries through user-mode QEMU
set(CMAKE_CROSSCOMPILING_EMULATOR qemu-aarch64-static;-L;${CMAKE_SYSROOT})
```

Use it:

```bash
cmake -S . -B build-arm64 -G Ninja \
  -DCMAKE_TOOLCHAIN_FILE=cmake/toolchains/aarch64-linux-gnu.cmake \
  -DCMAKE_BUILD_TYPE=Release
cmake --build build-arm64
ctest --test-dir build-arm64 --output-on-failure   # runs via QEMU emulator wrapper
```

#### Building a sysroot

A sysroot must match the **deployment target's** libraries (distribution release and glibc version), otherwise binaries link successfully but fail at runtime with missing-symbol errors.

```bash
# Produce a clean arm64 Ubuntu root filesystem on an x86 host
sudo apt-get install -y mmdebstrap qemu-user-static
sudo mmdebstrap --arch=arm64 --variant=minbase \
  --include=libc6-dev,libstdc++-13-dev,libeigen3-dev,libboost-dev \
  noble /opt/sysroots/aarch64-ubuntu2404 http://ports.ubuntu.com/ubuntu-ports
```

Alternatives include extracting the sysroot from the target device with `rsync`, using the SDK output of Yocto or Buildroot, or deriving it from the same container image used on the robot.

#### Debian multiarch cross-dependencies

```bash
sudo dpkg --add-architecture arm64
# Restrict existing sources to amd64 and add ports.ubuntu.com for arm64 (Ubuntu),
# otherwise apt returns 404 errors for arm64 index files.
sudo apt-get update
sudo apt-get install -y libeigen3-dev:arm64 libyaml-cpp-dev:arm64
```

Mixing architectures requires explicit `Architectures:` or `[arch=...]` restrictions in the apt sources. This is among the most common sources of cross-build breakage.

#### pkg-config in cross builds

```bash
export PKG_CONFIG_SYSROOT_DIR=/opt/sysroots/aarch64-ubuntu2404
export PKG_CONFIG_LIBDIR=$PKG_CONFIG_SYSROOT_DIR/usr/lib/aarch64-linux-gnu/pkgconfig:$PKG_CONFIG_SYSROOT_DIR/usr/share/pkgconfig
```

Without this, `pkg-config` returns host (x86) library paths and the link step silently picks wrong libraries.

#### Other language ecosystems

| Language | Cross-compilation approach |
| --- | --- |
| **Rust** | `rustup target add aarch64-unknown-linux-gnu`; configure the linker in `.cargo/config.toml`; or use `cross`/`cargo-zigbuild` |
| **Go** | `GOOS=linux GOARCH=arm64 go build` (pure Go needs no toolchain; cgo needs a C cross-compiler) |
| **Python** | Pure-Python packages are portable. Compiled wheels must exist per architecture (`manylinux_2_28_aarch64`) or be built natively or under emulation |
| **C/C++ with Conan** | Use separate host and build profiles (`conan install -pr:h arm64 -pr:b default`) |
| **ROS 2** | Cross-compile with a toolchain file passed through `colcon build --cmake-args -DCMAKE_TOOLCHAIN_FILE=...`, using a target-matching sysroot or the official cross-compilation tutorials |

#### Zig as a cross-compiler driver

[Inference] `zig cc` can serve as a drop-in cross C/C++ compiler with bundled libc headers for many targets, which simplifies toolchain setup for some projects. Compatibility with complex C++ dependency graphs varies, so validate it against your codebase.

---

### Strategy 3: QEMU Emulation

#### How binfmt_misc works

The kernel's `binfmt_misc` facility matches the ELF header's machine field of an executable and hands it to a registered interpreter (`qemu-aarch64`). After registration, an x86 host can run arm64 binaries and even arm64 container images transparently.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-labelledby="t1">
<title id="t1">QEMU User-Mode Emulation via binfmt_misc (svg_diagram)</title>
<rect width="900" height="360" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">QEMU User-Mode Emulation via binfmt_misc (svg_diagram)</text>
<rect x="30" y="70" width="190" height="80" rx="8" fill="#e0f2fe" stroke="#0284c7" stroke-width="2" />
<text x="125" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0c4a6e">arm64 ELF binary</text>
<text x="125" y="127" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0c4a6e">e_machine = AArch64</text>
<rect x="300" y="70" width="190" height="80" rx="8" fill="#ecfdf5" stroke="#059669" stroke-width="2" />
<text x="395" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#064e3b">Linux kernel</text>
<text x="395" y="127" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#064e3b">binfmt_misc magic match</text>
<rect x="570" y="70" width="190" height="80" rx="8" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="665" y="105" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#78350f">qemu-aarch64-static</text>
<text x="665" y="127" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#78350f">translates instructions</text>
<rect x="570" y="220" width="190" height="80" rx="8" fill="#ede9fe" stroke="#7c3aed" stroke-width="2" />
<text x="665" y="255" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4c1d95">x86-64 host CPU</text>
<text x="665" y="277" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4c1d95">syscalls forwarded to host</text>
<line x1="220" y1="110" x2="300" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="260" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">exec()</text>
<line x1="490" y1="110" x2="570" y2="110" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="530" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">interpreter</text>
<line x1="665" y1="150" x2="665" y2="220" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="780" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">translated code</text>
<text x="450" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">User-mode emulation translates instructions and syscalls; it does not emulate a full machine.</text>
</svg>

#### Registering emulators

```bash
# Common approach: privileged helper container that installs binfmt handlers
docker run --privileged --rm tonistiigi/binfmt --install all

# Verify
ls /proc/sys/fs/binfmt_misc/
docker run --rm --platform linux/arm64 alpine uname -m     # prints: aarch64
```

Handlers are registered in the kernel and are lost on reboot unless persisted (the `qemu-user-static` Debian package registers them via systemd at boot). On GitHub-hosted runners, use `docker/setup-qemu-action` each run.

#### User-mode vs. system-mode

| Mode | What is emulated | Use |
| --- | --- | --- |
| **User-mode** (`qemu-aarch64`) | Single Linux processes; syscalls translated to host kernel | Fast-ish unit testing, container builds |
| **System-mode** (`qemu-system-aarch64`) | A full machine with its own kernel and devices | Booting images, kernel/driver and init testing, integration of full OS images |

User-mode shares the host kernel, so kernel-dependent behavior (real-time patches, device drivers, `/proc` and `/sys` details) is not representative.

#### Known emulation limitations

- Performance is far lower than native, so large C++ compilations may take many times longer.
- Multithreaded code, atomics, and memory-ordering behavior are emulated, and results do not faithfully reproduce real weak-memory-model hardware races [Unverified: depends on QEMU's TCG configuration].
- Some syscalls, `ptrace`-based tools, and sanitizers have limited or no support under user-mode emulation. [Unverified] AddressSanitizer under QEMU user-mode can fail due to address-space assumptions.
- Timing, clocks, and CPU feature detection (`/proc/cpuinfo`, `getauxval`) may differ from real silicon.

---

### Multi-Architecture Container Images

Containers are the most common delivery format for robotics software stacks (ROS 2 workspaces, perception pipelines, fleet services). A **single image tag** should work on both an x86 simulation server and an ARM robot.

#### Buildx with QEMU (simplest)

```bash
docker run --privileged --rm tonistiigi/binfmt --install all
docker buildx create --name multiarch --driver docker-container --use
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t ghcr.io/example/robot-stack:1.0.0 \
  --push .
```

Multi-platform images cannot be loaded into the classic local image store with `--load` unless the containerd image store is enabled. Use `--push` or an OCI export (`--output type=oci,dest=image.tar`).

#### Efficient Dockerfile: compile natively, target foreign architecture

Running the full compile under emulation is the main cause of slow multi-arch builds. Run the compiler on the **build platform** and only the final stage on the target platform:

```dockerfile
# syntax=docker/dockerfile:1
FROM --platform=$BUILDPLATFORM ubuntu:24.04 AS build
ARG TARGETARCH
RUN apt-get update && apt-get install -y --no-install-recommends \
      cmake ninja-build g++ \
      g++-aarch64-linux-gnu g++-arm-linux-gnueabihf \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY . .
RUN case "${TARGETARCH}" in \
      amd64) TC=cmake/toolchains/native.cmake ;; \
      arm64) TC=cmake/toolchains/aarch64-linux-gnu.cmake ;; \
      arm)   TC=cmake/toolchains/armhf-linux-gnueabihf.cmake ;; \
      *) echo "unsupported arch ${TARGETARCH}" >&2; exit 1 ;; \
    esac && \
    cmake -S . -B build -G Ninja -DCMAKE_TOOLCHAIN_FILE="${TC}" -DCMAKE_BUILD_TYPE=Release && \
    cmake --build build

FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends libstdc++6 \
    && rm -rf /var/lib/apt/lists/*
COPY --from=build /src/build/robot_node /usr/local/bin/robot_node
ENTRYPOINT ["robot_node"]
```

Predefined Buildx arguments: `BUILDPLATFORM`, `BUILDARCH`, `TARGETPLATFORM`, `TARGETOS`, `TARGETARCH`, `TARGETVARIANT`. Note that `TARGETARCH` is `arm` with `TARGETVARIANT` `v7` for 32-bit ARMv7.

A toolchain file for the sysroot in the final image requires that the sysroot's libraries match the target stage's base image.

#### Native multi-node builders

Instead of emulating, Buildx can attach **remote native nodes**, so each platform builds on matching hardware and the results merge into one manifest:

```bash
docker buildx create --name farm --node amd64-node \
  --platform linux/amd64 ssh://ci@x86-builder
docker buildx create --append --name farm --node arm64-node \
  --platform linux/arm64 ssh://ci@arm-builder
docker buildx use farm
docker buildx build --platform linux/amd64,linux/arm64 -t ghcr.io/example/robot-stack:1.0.0 --push .
```

#### Native per-architecture jobs plus manifest merge (CI-friendly)

Build each architecture on its own native runner, push per-arch tags, then merge:

```yaml
name: multiarch-image
on:
  push:
    tags: ["v*"]

env:
  IMAGE: ghcr.io/${{ github.repository }}

jobs:
  build:
    strategy:
      fail-fast: true
      matrix:
        include:
          - platform: linux/amd64
            runner: ubuntu-24.04
            suffix: amd64
          - platform: linux/arm64
            runner: ubuntu-24.04-arm
            suffix: arm64
    runs-on: ${{ matrix.runner }}
    permissions:
      contents: read
      packages: write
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
          platforms: ${{ matrix.platform }}
          push: true
          tags: ${{ env.IMAGE }}:${{ github.ref_name }}-${{ matrix.suffix }}
          cache-from: type=gha,scope=${{ matrix.suffix }}
          cache-to: type=gha,mode=max,scope=${{ matrix.suffix }}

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
      - name: Create and push manifest list
        run: |
          docker buildx imagetools create \
            -t ${{ env.IMAGE }}:${{ github.ref_name }} \
            ${{ env.IMAGE }}:${{ github.ref_name }}-amd64 \
            ${{ env.IMAGE }}:${{ github.ref_name }}-arm64
      - name: Inspect result
        run: docker buildx imagetools inspect ${{ env.IMAGE }}:${{ github.ref_name }}
```

**Output (illustrative):**

```text
Name:      ghcr.io/example/robot-stack:v1.0.0
MediaType: application/vnd.oci.image.index.v1+json
Manifests:
  Name:      ghcr.io/example/robot-stack:v1.0.0@sha256:...
  Platform:  linux/amd64
  Name:      ghcr.io/example/robot-stack:v1.0.0@sha256:...
  Platform:  linux/arm64
```

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant CI as CI Orchestrator
    participant X as amd64 Runner
    participant A as arm64 Runner
    participant Reg as Container Registry
    participant Rob as Robot or Sim Server
    Dev->>CI: Push tag v1.0.0
    CI->>X: Build linux/amd64
    CI->>A: Build linux/arm64
    X->>Reg: Push image tag v1.0.0-amd64
    A->>Reg: Push image tag v1.0.0-arm64
    CI->>Reg: imagetools create manifest list v1.0.0
    Rob->>Reg: docker pull v1.0.0
    Reg-->>Rob: Matching platform image
```

#### Pitfalls with base images

- Confirm every base image publishes the platforms you target. Many vendor images (CUDA, TensorRT, JetPack-based L4T images) are **arm64-only for Jetson** or **amd64-only for desktop GPUs**, and are not interchangeable.
- JetPack/L4T images depend on the host's JetPack version and NVIDIA runtime, so they are generally built and tested on Jetson hardware or a close emulation.
- Pin base images by digest in release builds (`ubuntu:24.04@sha256:...`).

---

### Multi-Arch Debian Packages and ROS 2

#### Building `.deb` packages per architecture

Typical flow: build natively in a chroot/container per architecture, using `sbuild`, `pbuilder`, or `dpkg-buildpackage`:

```bash
# Native or emulated chroot for arm64
sbuild --arch=arm64 --dist=noble mypackage_1.0.dsc
# Cross-building with host=arm64 (dependencies resolved as foreign multiarch)
dpkg-buildpackage -aarm64 -b -uc -us
```

Mark packages correctly in `debian/control` (`Architecture: any` for compiled, `all` for architecture-independent files). Architecture-independent packages (`all`) should be built **once**, not per arch.

#### ROS 2 builds

- The official ROS 2 binary packages and Docker images (`ros:humble`, `ros:jazzy`) are published for amd64 and arm64 [verify per release].
- `colcon build` with a cross toolchain is possible but requires a ROS 2 install and all dependencies present in the target sysroot.
- A practical CI pattern: build the workspace natively on arm64 (hosted or self-hosted) and use rosdep for dependencies.

```yaml
- name: Build ROS 2 workspace (native per arch)
  run: |
    source /opt/ros/${ROS_DISTRO}/setup.bash
    rosdep install --from-paths src --ignore-src -y --rosdistro ${ROS_DISTRO}
    colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release
    colcon test --return-code-on-test-failure
```

---

### Architecture-Specific Code and Portability Practices

#### Detect architecture in code

```cpp
#if defined(__x86_64__) || defined(_M_X64)
  #include <immintrin.h>
  #define HAVE_X86_SIMD 1
#elif defined(__aarch64__)
  #include <arm_neon.h>
  #define HAVE_NEON 1
#else
  #define HAVE_GENERIC_ONLY 1
#endif
```

Always provide a **scalar fallback** and test it, so builds on unfamiliar architectures (and sanitizer builds) still work.

#### CMake architecture logic

```cmake
if(CMAKE_SYSTEM_PROCESSOR MATCHES "^(x86_64|AMD64)$")
  target_compile_options(vision_lib PRIVATE -mavx2)   # ensure all deployment CPUs support AVX2
elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "^(aarch64|arm64)$")
  target_compile_options(vision_lib PRIVATE -march=armv8-a)
endif()
```

Avoid `-march=native` in distributable artifacts, because it ties the binary to the CI machine's CPU. If you need optimized and baseline paths, use **runtime dispatch** (check CPU features at startup) or function multiversioning, and compile baseline builds for a conservative target.

#### Portability checklist

- Use fixed-width types (`int32_t`, `uint8_t`) for serialized data and wire formats; avoid raw `long` and `char` assumptions.
- Serialize explicitly with defined byte order rather than copying structs, since padding and alignment differ across ABIs.
- Avoid unaligned type-punning. Use `memcpy` into a properly typed variable.
- Use `std::atomic` with correct memory orders instead of relying on x86's strong ordering.
- Do not assume `time_t` is 64-bit on 32-bit ARM. Prefer 64-bit time handling.
- Compare floating-point results with tolerances:

$$\lvert x_{\text{computed}} - x_{\text{expected}} \rvert \le \epsilon_{\text{abs}} + \epsilon_{\text{rel}} \lvert x_{\text{expected}} \rvert$$

- Run UBSan and TSan on the ARM entry of the matrix when native hardware is available.

#### Example of an alignment-safe read

```cpp
#include <cstdint>
#include <cstring>

inline uint32_t read_u32_le(const uint8_t* p) {
    uint32_t v;
    std::memcpy(&v, p, sizeof(v));   // safe regardless of alignment
#if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
    v = __builtin_bswap32(v);
#endif
    return v;
}
```

---

### Firmware and Bare-Metal ARM Targets

Microcontroller builds use a freestanding toolchain triple (`arm-none-eabi`, not `linux`) and have no OS or libc by default (or use newlib/picolibc):

```cmake
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_C_COMPILER   arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)   # avoid link tests without a linker script

set(MCU_FLAGS "-mcpu=cortex-m7 -mthumb -mfpu=fpv5-d16 -mfloat-abi=hard")
set(CMAKE_C_FLAGS_INIT   "${MCU_FLAGS} -ffunction-sections -fdata-sections")
set(CMAKE_CXX_FLAGS_INIT "${MCU_FLAGS} -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti")
set(CMAKE_EXE_LINKER_FLAGS_INIT "${MCU_FLAGS} -Wl,--gc-sections -T${CMAKE_SOURCE_DIR}/link/stm32h7.ld")
```

CI approach: build every board configuration in a matrix, compile unit-testable logic **natively on x86 (host tests)** for speed, and flash only validated artifacts to rigs for hardware-in-the-loop testing.

```yaml
strategy:
  matrix:
    include:
      - { board: stm32h7_nucleo, preset: stm32h7-release }
      - { board: rp2040,         preset: rp2040-release }
steps:
  - uses: actions/checkout@v4
  - run: |
      sudo apt-get install -y gcc-arm-none-eabi cmake ninja-build
      cmake --preset ${{ matrix.preset }}
      cmake --build --preset ${{ matrix.preset }}
```

---

### Testing Multi-Arch Artifacts

| Check | amd64 native | arm64 native | arm64 under QEMU | Real robot / rig |
| --- | --- | --- | --- | --- |
| Unit tests | Yes | Yes | Yes (slow) | Optional |
| Container smoke test (`--version`, health endpoint) | Yes | Yes | Yes | Optional |
| Sanitizers (UBSan/TSan) | Yes | Yes | Limited [Unverified] | Rare |
| Memory-model race detection | Weak coverage | Strong coverage | Not representative | Strong |
| Performance / latency | Indicative | Indicative | Not meaningful | Authoritative |
| Real-time, drivers, sensors | No | Partial | No | Required |

A **smoke test per platform** should run after the manifest is published, pulling the exact image by digest for each platform:

```bash
for p in linux/amd64 linux/arm64; do
  docker run --rm --platform "$p" ghcr.io/example/robot-stack:v1.0.0 --version
done
```

On an x86 runner the arm64 run uses QEMU, which validates that the image starts and the right binary architecture was shipped. Confirm the binary architecture directly:

```bash
docker run --rm --platform linux/arm64 ghcr.io/example/robot-stack:v1.0.0 \
  sh -c 'uname -m && file /usr/local/bin/robot_node'
```

---

### Caching, Speed, and Cost

Wall-clock time across $p$ parallel slots with $N$ jobs of mean duration $\bar{t}$:

$$T_{\text{wall}} \approx \left\lceil \frac{N}{p} \right\rceil \cdot \bar{t}$$

If emulation slows a build by factor $s$ relative to native, an emulated arm64 job takes $s \cdot \bar{t}_{\text{native}}$. With $s = 8$ [Unverified: illustrative only] and a native build of 6 minutes, the emulated build takes about 48 minutes. This is why native or cross-compiled arm64 builds usually win in CI.

Techniques:

- **Layer caching:** order Dockerfile instructions from least to most frequently changing. Use `--mount=type=cache` for apt, pip, and ccache directories.
- **Registry or GitHub cache backends:** `cache-from`/`cache-to` with `type=gha` or `type=registry`, scoped **per platform** to avoid cross-contamination.
- **ccache/sccache:** key by architecture, compiler, and build type.
- **Build once, test many:** build the artifact per architecture once and fan out test jobs from that artifact.
- **Cross-compile in the Dockerfile** (`--platform=$BUILDPLATFORM`) so only trivial steps run under emulation.
- **Path filtering:** skip ARM jobs for documentation-only changes.
- **Tiering:** run amd64 + arm64 native on every PR and reserve exotic targets (armv7, riscv64 via QEMU) for nightly builds.

```dockerfile
RUN --mount=type=cache,target=/root/.cache/ccache \
    cmake --build build
```

---

### Release Engineering and Supply Chain

- **Version and tag consistently** across platforms. One tag resolves to a manifest list, so consumers do not need per-arch tags.
- **Pin base images and toolchains** in release pipelines, and record versions in build metadata.
- **SBOM and provenance:** generate per-platform SBOMs and SLSA provenance. Buildx supports attestations (`--sbom=true --provenance=mode=max`) [verify against current Buildx documentation].
- **Sign images** (for example with cosign) in a hardened release job, signing the manifest list digest and, where policy requires, each platform manifest.
- **Pin third-party actions** by commit SHA.
- **Scan** each platform image for vulnerabilities, since package sets and versions can differ between architectures.
- **Over-the-air (OTA) update compatibility:** fleet update systems (Mender, RAUC, balena, Uptane-based stacks) require artifacts matched to each device's architecture and often a signed manifest per hardware revision.

---

### Troubleshooting

| Symptom | Likely cause | Check / fix |
| --- | --- | --- |
| `exec format error` | Binary architecture does not match the machine and no emulator registered | `file <binary>`, `uname -m`, register QEMU through binfmt |
| `qemu: uncaught target signal 11` or illegal instruction | Emulator lacks a CPU feature, or the binary uses unsupported instructions | Use a newer QEMU, adjust `-march`, or run natively |
| Image works on x86 but fails on robot with `no matching manifest` | Image not published for `linux/arm64` or wrong variant (armv7 vs arm64) | `docker buildx imagetools inspect`, add the platform |
| `GLIBC_2.xx not found` at runtime | Built against newer glibc than deployment target | Build in the oldest supported distro or match sysroot to the target |
| `404` for arm64 packages on Ubuntu | Ports mirror not configured for non-amd64 | Add arch-restricted `ports.ubuntu.com` sources |
| Cross build links host libraries | `pkg-config` or CMake search paths leak host paths | Set `PKG_CONFIG_LIBDIR`/`PKG_CONFIG_SYSROOT_DIR`, `FIND_ROOT_PATH_MODE_*` |
| Emulated build takes hours | Whole compile under QEMU | Use `--platform=$BUILDPLATFORM` cross stage or a native ARM runner |
| Cache misses on every run | Cache key omits architecture, or paths embedded | Add arch to key, use `-ffile-prefix-map`, check `ccache -s` |
| Tests pass on x86, crash on ARM | Alignment, `char` signedness, memory ordering, SIMD assumptions | UBSan on ARM, review type punning, atomics, use fixed-width types |
| `docker buildx --load` fails for multi-platform | Classic image store cannot hold manifest lists | Use `--push`, OCI export, or enable the containerd image store |
| Numeric test failures only on ARM | FMA contraction, `long double` width, compiler differences | Compare with tolerances, pin `-ffp-contract` where reproducibility matters |
| CUDA image fails on Jetson | Wrong base image family (desktop vs L4T/JetPack) | Use JetPack-compatible base matched to the device's L4T release |
| Python install compiles from source on ARM | No aarch64 wheel published | Use a build image with toolchains, cache wheels, or build wheels natively |

---

**Key Points**

- Multi-architecture builds make x86 and ARM targets continuously verified outputs of one pipeline, which is critical in robotics where development, simulation, and deployment run on different ISAs.
- Three strategies exist: **native** (highest fidelity and fastest tests), **cross-compile** (fast builds, requires a matching sysroot), and **QEMU emulation** (convenient but slow and not representative of timing or memory-model behavior).
- Match the **sysroot and base image** to the deployment target's distribution and glibc version to avoid runtime symbol errors.
- Publish **per-architecture images or packages** and combine them into a **manifest list**, so one tag works on every platform.
- Inside Dockerfiles, compile on `$BUILDPLATFORM` and target `$TARGETARCH` to avoid running compilers under emulation.
- ARM differs from x86 in `char` signedness, memory model, SIMD, alignment tolerance on 32-bit parts, and floating-point details, so keep scalar fallbacks and use fixed-width types, `memcpy`, and tolerance-based assertions.
- Avoid `-march=native` in distributed artifacts. Use runtime dispatch for optimized paths.
- Keep latency, real-time, driver, and sensor testing on real ARM hardware, and use smoke tests per platform against the published digests.
- Control cost with per-platform caching, build-once-test-many, path filtering, and tiered pipelines.
- Release pipelines should pin inputs, generate SBOM and provenance, scan, and sign per platform.

**Conclusion**

Multi-architecture builds turn x86-versus-ARM heterogeneity from a late-integration risk into a routine, automated check. The most reliable pipelines favor native ARM runners for execution and validation, use cross-compilation to keep heavy builds fast, and reserve QEMU for convenience steps and smoke tests. Combined with portable coding practices, per-platform caching, and manifest-based distribution, teams can ship the same software to simulation servers, edge computers, and microcontrollers with consistent quality and traceability.

**Related Topics**

- Build matrices across distributions and architectures
- Self-hosted runners with attached hardware and HIL pipelines
- Cross-compilation toolchains and sysroot construction (Yocto, Buildroot, crosstool-ng)
- Docker Buildx internals, BuildKit caching, and OCI image indexes
- ROS 2 cross-compilation and release tooling (bloom, `ros_buildfarm`)
- NVIDIA Jetson, JetPack, and L4T container workflows
- RISC-V and other emerging architecture targets
- Reproducible builds, SBOM, SLSA provenance, and image signing (cosign)
- OTA update systems for robot fleets (Mender, RAUC, balena)
- SIMD optimization and runtime CPU feature dispatch (NEON, AVX2, SVE)