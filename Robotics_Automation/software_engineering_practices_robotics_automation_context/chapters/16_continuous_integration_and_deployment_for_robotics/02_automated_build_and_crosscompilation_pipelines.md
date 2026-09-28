## Automated Build and Cross-Compilation Pipelines

### Overview

Automated build and cross-compilation pipelines address the specific problem of reliably producing deployable binaries for target architectures that differ from the machine performing the build. In robotics, this is the normal case rather than the exception: development and CI infrastructure typically run on x86_64 machines, while the deployed target is frequently an ARM-based embedded Linux board, a bare-metal microcontroller, or occasionally an FPGA — each requiring a distinct toolchain, sysroot, and build configuration to produce correct, optimized binaries for hardware the build machine cannot itself execute.

### Key Points

- Cross-compilation requires a **toolchain targeting the deployment architecture** (a cross-compiler, target-specific standard library, and often a sysroot mirroring the target's filesystem layout) distinct from the toolchain the build host would use to compile for itself.
- Build reproducibility depends on **pinning the exact toolchain version, sysroot contents, and dependency versions**, since a cross-compilation pipeline that silently picks up a newer toolchain or system library version can produce binaries with different behavior or ABI incompatibilities without any source code change.
- **Containerized or otherwise isolated build environments** are the standard mechanism for achieving this pinning in practice, packaging the exact toolchain and sysroot version as a versioned, reproducible artifact rather than relying on a CI runner's ambient, potentially drifting system state.
- Multi-architecture and multi-target repositories require the build pipeline to **produce and track distinct artifacts per target** (e.g., separate binaries for an ARM Cortex-A compute module and an ARM Cortex-M microcontroller), each potentially with different optimization flags, linked libraries, and validation requirements.

### Cross-Compilation Architecture

```mermaid
flowchart TB
    subgraph BuildHost["Build Host (x86_64 CI runner)"]
        SRC["Source Code"]
        TOOLCHAIN["Cross-Compilation Toolchain
(e.g., arm-none-eabi-gcc,
aarch64-linux-gnu-gcc)"]
        SYSROOT["Target Sysroot
(target's headers, libraries,
filesystem layout)"]
        SRC --> TOOLCHAIN
        SYSROOT --> TOOLCHAIN
        TOOLCHAIN --> BINARY["Target Binary
(cannot execute on
build host itself)"]
    end
    BINARY --> DEPLOY["Deployment: flash to MCU,
install on embedded Linux target,
or package for OTA update"]
```

The defining characteristic distinguishing this from native compilation is that the resulting `BINARY` cannot be executed or, in many cases, even meaningfully tested on the build host itself — validation of the produced binary generally requires an emulator, QEMU-based execution, or the actual target hardware (as covered under CI pipelines for mixed hardware-software repositories).

### Toolchain Components

| Component | Purpose | Example |
| --- | --- | --- |
| Cross-compiler | Translates source code into machine code for the target instruction set | `arm-none-eabi-gcc` (bare-metal ARM), `aarch64-linux-gnu-gcc` (64-bit ARM Linux) |
| Target sysroot | Provides target-specific headers and pre-built libraries the compiled code links against | A filesystem tree mirroring `/usr/include`, `/usr/lib` as they exist on the target |
| Linker script | Defines memory layout (for bare-metal/RTOS targets): where code, data, and stack reside in the target's memory map | A `.ld` file specifying flash and RAM regions for a specific microcontroller |
| Build system | Orchestrates compilation, invokes the correct toolchain based on target selection | CMake with toolchain files, Yocto/Bitbake, Buildroot |
| Debug/flash tooling | Transfers the compiled binary onto the physical target and supports debugging | OpenOCD, J-Link tools, `dd`/imaging tools for embedded Linux |

### Example: CMake Toolchain File for Bare-Metal Cross-Compilation

**Example** — a CMake toolchain file defining a cross-compilation target for an ARM Cortex-M4 microcontroller, the standard mechanism by which CMake-based build systems parameterize which toolchain and target-specific flags to use:

```cmake
# toolchains/arm-cortex-m4.cmake
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(CMAKE_C_COMPILER arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_ASM_COMPILER arm-none-eabi-gcc)

# Prevent CMake from attempting to run a test binary on the build host,
# since a Cortex-M4 binary cannot execute on an x86_64 CI runner
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(CPU_FLAGS "-mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard")
set(CMAKE_C_FLAGS "${CPU_FLAGS} -ffunction-sections -fdata-sections" CACHE STRING "")
set(CMAKE_EXE_LINKER_FLAGS "${CPU_FLAGS} -T${CMAKE_SOURCE_DIR}/linker/stm32f4.ld \
    -Wl,--gc-sections" CACHE STRING "")

# Search for programs on the host, but headers/libraries only within the target sysroot
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
```

```bash
# Invocation: the same source tree is built differently depending on the
# toolchain file selected, without modifying the source itself
cmake -B build-mcu -DCMAKE_TOOLCHAIN_FILE=toolchains/arm-cortex-m4.cmake
cmake --build build-mcu --target firmware.elf
```

The `CMAKE_FIND_ROOT_PATH_MODE_*` settings are specifically what prevent the build from accidentally linking against the build host's own system libraries instead of the target sysroot's — a common source of subtle cross-compilation defects (a binary that builds successfully but fails at runtime due to an ABI or symbol mismatch) when misconfigured.

### Containerized Toolchain Pinning

**Example** — a Dockerfile pinning an exact cross-compilation toolchain version, so every CI build (and every developer's local build) uses an identical, reproducible environment:

```dockerfile
# Dockerfile.cross-arm
FROM ubuntu:24.04

# Pin exact toolchain version — avoids silent drift when apt's
# default package version changes over time
RUN apt-get update && apt-get install -y \
    gcc-arm-none-eabi=15:12.2.rel1-1 \
    cmake=3.28.3-1build1 \
    ninja-build=1.11.1-1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
```

```bash
# CI pipeline builds and tags this image once, then reuses it for every build
# until the Dockerfile itself changes — guaranteeing toolchain reproducibility
docker build -f Dockerfile.cross-arm -t robot-fw-toolchain:12.2.rel1 .
docker run --rm -v "$(pwd):/workspace" robot-fw-toolchain:12.2.rel1 \
    bash -c "cmake -B build -DCMAKE_TOOLCHAIN_FILE=toolchains/arm-cortex-m4.cmake && cmake --build build"
```

Pinning the exact package version (`gcc-arm-none-eabi=15:12.2.rel1-1`) rather than an unpinned package name is what prevents a scenario where a CI runner's underlying package repository silently serves a newer compiler version on a later date, potentially changing code generation, optimization behavior, or even introducing new compiler warnings-as-errors that break a previously passing build with no corresponding source change.

### Multi-Target Build Matrices

A robotics repository frequently must produce distinct binaries for multiple target architectures from the same or related source trees — for example, firmware variants for different microcontroller families used across a product line, or a compute-module application built for both a development x86_64 environment and a deployed ARM64 target.

```mermaid
flowchart TB
    SRC["Shared Source Tree"]
    SRC --> T1["Target: STM32F4
(Cortex-M4, toolchain A)"]
    SRC --> T2["Target: STM32H7
(Cortex-M7, toolchain B,
different FPU flags)"]
    SRC --> T3["Target: NVIDIA Jetson
(ARM64 Linux, toolchain C,
full sysroot)"]
    SRC --> T4["Target: Dev x86_64
(native, for local testing
without hardware)"]

    T1 --> ART1["firmware-stm32f4-v2.4.0.bin"]
    T2 --> ART2["firmware-stm32h7-v2.4.0.bin"]
    T3 --> ART3["app-jetson-v4.3.0.deb"]
    T4 --> ART4["app-x86_64-v4.3.0-dev.deb"]
```

**Example** — a CI build matrix expressing this pattern, building all targets in parallel from the same commit:

```yaml
build_matrix:
  parallel:
    matrix:
      - TARGET: stm32f4
        TOOLCHAIN_FILE: toolchains/arm-cortex-m4.cmake
      - TARGET: stm32h7
        TOOLCHAIN_FILE: toolchains/arm-cortex-m7.cmake
      - TARGET: jetson-arm64
        TOOLCHAIN_FILE: toolchains/aarch64-linux-gnu.cmake
      - TARGET: dev-x86_64
        TOOLCHAIN_FILE: toolchains/native.cmake
  script:
    - cmake -B build-$TARGET -DCMAKE_TOOLCHAIN_FILE=$TOOLCHAIN_FILE
    - cmake --build build-$TARGET
    - mv build-$TARGET/output.bin artifacts/firmware-$TARGET-$CI_COMMIT_TAG.bin
```

Each matrix entry is architecturally independent — a change affecting only the STM32H7-specific code path should ideally only require rebuilding that entry, which motivates combining this pattern with the path-based change detection covered under CI pipelines for mixed hardware-software repositories in larger multi-target repositories.

### Dependency and Sysroot Management

- **Vendored/pinned sysroots**: rather than assuming a target's headers and libraries are always available and consistent, mature pipelines package the sysroot itself as a versioned artifact (or generate it reproducibly via tools like Yocto/Buildroot), so a sysroot update is an explicit, reviewable change rather than an invisible environmental drift.
- **Static vs. dynamic linking trade-offs**: embedded targets frequently favor static linking (simplifying deployment by avoiding target-side shared library version matching), while larger embedded Linux targets may use dynamic linking with a carefully version-controlled set of shared libraries in the sysroot.
- **Third-party dependency cross-compilation**: any third-party library the target code depends on must itself be available in a cross-compiled form for the target architecture — a nontrivial requirement when a dependency was only distributed as prebuilt binaries for common desktop/server architectures, sometimes requiring the dependency to be cross-compiled from source as part of the pipeline itself.

[Inference] Package managers and build systems increasingly provide built-in cross-compilation dependency resolution (e.g., Conan and vcpkg profiles for C/C++, Cargo's target triples for Rust), reducing how often a team must manually cross-compile a third-party dependency from source, though the maturity of this support varies significantly by language ecosystem and by how niche the specific target architecture is.

### Validating Cross-Compiled Binaries

Because a cross-compiled binary cannot generally execute on the build host, validation requires one of:

| Validation Strategy | Mechanism | Fidelity |
| --- | --- | --- |
| Static analysis on source | Runs on build host regardless of target architecture | Catches source-level defects only; no execution |
| Emulation (QEMU or similar) | Emulates the target instruction set on the build host | Moderate — timing and peripheral behavior may not match real hardware |
| Unit tests compiled natively | The same logic, compiled for the host architecture (not the cross-compiled binary itself), tested natively | High for pure logic; does not validate the actual cross-compiled artifact |
| Execution on real or HIL target hardware | The actual cross-compiled binary, flashed to real or rig-connected hardware | Highest — validates the artifact that will actually ship |

[Inference] A common and pragmatic pattern is to rely on host-native unit tests (of logic compiled for the host architecture, not the shipped cross-compiled binary) for fast per-commit feedback, while reserving execution of the actual cross-compiled artifact for emulator-based or HIL-based stages later in the pipeline — since building and testing purely for the host architecture is typically far faster than provisioning cross-compiled execution environments for every commit, though this pattern does carry residual risk of target-specific defects (compiler code-generation differences, target-specific undefined behavior) that host-native testing alone cannot catch.

### Common Pitfalls

- **Unpinned toolchain or sysroot versions**: allowing a CI environment's package manager to silently resolve to whatever toolchain version happens to be current at build time reintroduces exactly the reproducibility problem containerized, version-pinned build environments are meant to solve.
- **Host system headers/libraries leaking into the cross-compiled build**: a misconfigured `CMAKE_FIND_ROOT_PATH` (or equivalent in other build systems) can cause the build to silently link against the build host's own libraries rather than the target sysroot's, producing a binary that builds successfully but exhibits incorrect or undefined behavior on the actual target.
- **Treating "builds successfully" as equivalent to "validated"**: a cross-compiled binary that compiles and links without error has not thereby been shown to execute correctly on the target — the validation strategies above (particularly emulation or real-hardware execution) remain necessary regardless of build success.
- **No distinct artifact tracking per target**: publishing all target variants under an ambiguous, non-target-qualified filename risks a deployment pipeline flashing the wrong architecture's binary onto a given piece of hardware, particularly in multi-target product lines where several similar-looking binaries exist simultaneously.

### Conclusion

Automated build and cross-compilation pipelines make it possible to reliably and reproducibly produce target-architecture binaries from a build host that cannot itself execute them, by pinning the exact toolchain and sysroot as versioned, containerized artifacts rather than relying on ambient environmental state. Effective multi-target repositories extend this with explicit build matrices and per-target artifact tracking, while validation strategy must acknowledge that a successful cross-compilation is necessary but not sufficient evidence of correctness — genuine confidence in a cross-compiled binary ultimately requires emulation or real-hardware execution, connecting this pipeline stage directly to the CI hardware-routing concerns covered under CI pipelines for mixed hardware-software repositories.

**Related Topics**

- CMake toolchain files and cross-compilation build system configuration
- Containerized build environment reproducibility (Docker, Nix, Buildroot)
- Yocto Project and Buildroot for embedded Linux sysroot generation
- QEMU-based emulation for cross-compiled binary validation
- Package manager cross-compilation support (Conan profiles, vcpkg triplets, Cargo targets)
- Linker script design and memory layout management for bare-metal targets