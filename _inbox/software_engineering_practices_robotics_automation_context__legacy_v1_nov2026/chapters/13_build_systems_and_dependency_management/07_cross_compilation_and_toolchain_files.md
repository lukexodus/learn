## Cross Compilation and Toolchain Files


### Overview

**Cross compilation** is the process of building executable code on one machine (the **build** machine) that will run on a different machine (the **host** or **target** machine) with a different CPU architecture, operating system, or ABI. In robotics and automation this is routine: developers work on x86-64 workstations or CI runners, while the code runs on aarch64 single-board computers, 32-bit ARM industrial controllers, RISC-V boards, or bare-metal Cortex-M microcontrollers.

A **toolchain file** is a declarative description of the cross-compilation environment. It tells the build system which compiler, linker, archiver, and sysroot to use, and how to search for libraries and headers. CMake uses `CMAKE_TOOLCHAIN_FILE`, Meson uses cross files, Bazel uses platforms and toolchain rules, and Autotools uses `--host` triplets and environment variables.

**Key Points**

- The build machine runs the compiler. The host machine runs the resulting binary.
- A **sysroot** is a directory tree that mimics the target's root filesystem (headers, libc, libraries), so the compiler links against target libraries rather than the workstation's.
- A toolchain file should be self-contained, version-controlled, and selected explicitly at configure time.
- Terminology differs between build systems. GNU tools use *build / host / target*, where *target* only matters when building a compiler itself. CMake speaks of the *host system* (the machine building) and the *target system* (`CMAKE_SYSTEM_NAME`). Meson uses *build machine* and *host machine*. Check the documentation of the tool in use.
- Behavior described here may vary between compiler, CMake, and Meson versions.

### Terminology and Concepts

| Term | Meaning |
| --- | --- |
| **Build machine** | Machine running the compiler and build tools |
| **Host machine** (GNU/Meson) | Machine where the built artifact executes |
| **Target system** (CMake) | Same concept as the GNU/Meson host machine, expressed through `CMAKE_SYSTEM_NAME` and `CMAKE_SYSTEM_PROCESSOR` |
| **Target triplet** | Identifier such as `aarch64-linux-gnu`, following `arch-vendor-os-abi` (the vendor part is often omitted) |
| **Sysroot** | Directory containing target headers, libraries, and startup files |
| **Toolchain** | Compiler, assembler, linker, binutils, C library, and headers for a target |
| **ABI** | Binary conventions: calling convention, struct layout, floating-point handling (for example, `gnueabihf` for hard-float 32-bit ARM) |
| **Exe wrapper** | Emulator or remote runner (QEMU user-mode, SSH script) used to execute target binaries on the build machine |
| **Native tool** | Tool built for the build machine and run during the build (code generators, `protoc`, `flatc`) |

```mermaid
flowchart LR
    A[Source code] --> B[Build machine x86-64]
    T[Toolchain file] --> B
    S[Sysroot: target headers and libs] --> B
    B --> C[Cross compiler: aarch64-linux-gnu-g++]
    C --> D[Cross linker]
    D --> E[aarch64 binary]
    E --> F[Deploy to robot]
    E --> G[QEMU user-mode test on build machine]
    B --> H[Native tools: protoc, code generators]
    H --> C
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img" aria-labelledby="t4">
<title id="t4">Build Machine vs Host Machine (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Build Machine vs Host Machine (svg_diagram)</text>
<rect x="20" y="40" width="300" height="200" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="170" y="65" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Build machine (x86-64 Linux)</text>
<rect x="40" y="80" width="260" height="34" rx="4" fill="#fff" stroke="#1e40af" />
<text x="170" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Cross compiler: aarch64-linux-gnu-g++</text>
<rect x="40" y="124" width="260" height="34" rx="4" fill="#fff" stroke="#1e40af" />
<text x="170" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Sysroot: /opt/sysroots/aarch64</text>
<rect x="40" y="168" width="260" height="34" rx="4" fill="#fff" stroke="#1e40af" />
<text x="170" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Native tools: protoc, generators</text>
<rect x="400" y="40" width="300" height="200" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="550" y="65" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Host machine (aarch64 robot)</text>
<rect x="420" y="80" width="260" height="34" rx="4" fill="#fff" stroke="#166534" />
<text x="550" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Runs: controller (aarch64 ELF)</text>
<rect x="420" y="124" width="260" height="34" rx="4" fill="#fff" stroke="#166534" />
<text x="550" y="146" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Runtime libs: libstdc++, libc, libm</text>
<line x1="320" y1="140" x2="400" y2="140" stroke="#111" stroke-width="2" />
<text x="360" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">deploy</text>
</svg>

### Anatomy of a Toolchain

A GNU-style cross toolchain consists of prefixed binaries. For `aarch64-linux-gnu`:

| Tool | Example binary | Role |
| --- | --- | --- |
| C compiler | `aarch64-linux-gnu-gcc` | Compile C |
| C++ compiler | `aarch64-linux-gnu-g++` | Compile C++ |
| Assembler | `aarch64-linux-gnu-as` | Assemble |
| Linker | `aarch64-linux-gnu-ld` | Link |
| Archiver | `aarch64-linux-gnu-ar` | Create static libraries |
| Strip | `aarch64-linux-gnu-strip` | Remove symbols |
| Object tools | `aarch64-linux-gnu-objcopy`, `objdump`, `readelf`, `nm`, `size` | Inspect and convert |
| Debugger | `gdb-multiarch` or `aarch64-linux-gnu-gdb` | Remote debugging |

Common toolchain sources:

- **Distribution packages** (for example, Debian and Ubuntu `g++-aarch64-linux-gnu`, `g++-arm-linux-gnueabihf`), which come with a matching sysroot under `/usr/aarch64-linux-gnu`.
- **Vendor SDKs** (Yocto/OpenEmbedded SDK installers, NVIDIA JetPack, Raspberry Pi toolchains), which ship a compiler and sysroot matching the vendor's image.
- **Crosstool-NG** or **Buildroot**, which build a custom toolchain and root filesystem.
- **Bare-metal toolchains** such as `arm-none-eabi-gcc` for Cortex-M and Cortex-R, which usually have no operating system and use newlib or picolibc.
- **Clang/LLVM**, which is a native cross compiler: one binary targets many architectures using `--target=<triple>` and `--sysroot=<path>`. A linker such as `lld` and runtime libraries for the target are still needed.

Useful inspection commands:

```bash
aarch64-linux-gnu-g++ -dumpmachine          # target triplet
aarch64-linux-gnu-g++ -print-sysroot        # built-in sysroot (may be empty)
aarch64-linux-gnu-g++ -print-search-dirs
file build-arm64/controller                 # confirm ELF 64-bit ARM aarch64
readelf -A build-arm64/controller           # architecture attributes
readelf -d build-arm64/controller | grep NEEDED   # runtime shared library requirements
```

### The Sysroot

A sysroot supplies everything the compiler and linker need from the target's userland:

```text
/opt/sysroots/aarch64/
├── lib/                    # libc, libm, libpthread, ld-linux-aarch64.so.1
├── usr/
│   ├── include/            # C library and third-party headers
│   └── lib/                # shared and static libraries, pkg-config files
│       └── pkgconfig/
└── opt/ros/<distro>/       # optional: target ROS 2 installation
```

Ways to obtain one:

1. **Copy from the target** with `rsync -a --safe-links user@robot:/{lib,usr/lib,usr/include} sysroot/` (use `--safe-links` or fix absolute symlinks afterwards, because absolute symlinks such as `/lib/libc.so.6` would resolve on the build machine instead of inside the sysroot).
2. **Extract from a Docker or OCI image** of the target OS and version.
3. **Use the SDK's sysroot** from Yocto, Buildroot, or the vendor.
4. **Use `debootstrap` or `mmdebstrap`** with `--arch=arm64` to build a minimal Debian/Ubuntu tree, then install `-dev` packages into it.

**Key Points**

- The sysroot's glibc version defines the minimum runtime the binary requires. A binary linked against a newer glibc than the one on the robot can fail at load time with `version 'GLIBC_2.xx' not found`.
- Keep the sysroot in sync with the target image. Drift between the two is a frequent source of runtime failures that compile cleanly.
- Use `-Wl,--sysroot`-style behavior through the compiler's `--sysroot=` flag, and avoid mixing host paths (`/usr/include`) into the search path.

### CMake Toolchain Files

#### Minimal Toolchain File

```cmake
# toolchain/aarch64-linux.cmake
set(CMAKE_SYSTEM_NAME      Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

set(TOOLCHAIN_PREFIX aarch64-linux-gnu)

set(CMAKE_C_COMPILER   ${TOOLCHAIN_PREFIX}-gcc)
set(CMAKE_CXX_COMPILER ${TOOLCHAIN_PREFIX}-g++)
set(CMAKE_AR           ${TOOLCHAIN_PREFIX}-ar)
set(CMAKE_STRIP        ${TOOLCHAIN_PREFIX}-strip)

# Sysroot (path supplied via environment or cache to avoid hard-coding)
if(DEFINED ENV{SYSROOT})
  set(CMAKE_SYSROOT $ENV{SYSROOT})
endif()

# Search behavior
set(CMAKE_FIND_ROOT_PATH ${CMAKE_SYSROOT})
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)   # programs come from the build machine
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)    # libraries come from the sysroot
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

# Compile flags for the target CPU
set(CMAKE_C_FLAGS_INIT   "-mcpu=cortex-a72")
set(CMAKE_CXX_FLAGS_INIT "-mcpu=cortex-a72")
```

Usage:

```bash
export SYSROOT=/opt/sysroots/aarch64
cmake -S . -B build-arm64 -G Ninja \
      -DCMAKE_TOOLCHAIN_FILE=$PWD/toolchain/aarch64-linux.cmake \
      -DCMAKE_BUILD_TYPE=Release
cmake --build build-arm64
```

#### Key Variables

| Variable | Purpose |
| --- | --- |
| `CMAKE_SYSTEM_NAME` | Target OS (`Linux`, `Windows`, `Generic` for bare metal, `Android`, `QNX`). Setting it manually turns on cross-compiling mode (`CMAKE_CROSSCOMPILING` becomes true). |
| `CMAKE_SYSTEM_PROCESSOR` | Target architecture (`aarch64`, `arm`, `riscv64`) |
| `CMAKE_C_COMPILER`, `CMAKE_CXX_COMPILER` | Cross compilers |
| `CMAKE_C_COMPILER_TARGET`, `CMAKE_CXX_COMPILER_TARGET` | Target triple when using Clang |
| `CMAKE_SYSROOT` | Passes `--sysroot` to compile and link steps and prefixes search paths |
| `CMAKE_FIND_ROOT_PATH` | Additional roots prepended to `find_*` search locations |
| `CMAKE_FIND_ROOT_PATH_MODE_*` | Whether `find_program`, `find_library`, `find_path`, `find_package` search only the target roots, only the host, or both |
| `CMAKE_TRY_COMPILE_TARGET_TYPE` | Set to `STATIC_LIBRARY` for bare metal so `try_compile` does not attempt to link an executable |
| `CMAKE_CROSSCOMPILING_EMULATOR` | Wrapper prepended to commands that must run target binaries (for example, `qemu-aarch64;-L;${CMAKE_SYSROOT}`) |
| `CMAKE_<LANG>_FLAGS_INIT` | Initial flags applied on first configure |
| `CMAKE_EXE_LINKER_FLAGS_INIT` | Initial linker flags |

#### Clang-Based Toolchain File

```cmake
set(CMAKE_SYSTEM_NAME      Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)

set(CMAKE_C_COMPILER   clang)
set(CMAKE_CXX_COMPILER clang++)
set(CMAKE_C_COMPILER_TARGET   aarch64-linux-gnu)
set(CMAKE_CXX_COMPILER_TARGET aarch64-linux-gnu)

set(CMAKE_SYSROOT $ENV{SYSROOT})
set(CMAKE_EXE_LINKER_FLAGS_INIT    "-fuse-ld=lld")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "-fuse-ld=lld")
```

Clang additionally needs the target's libstdc++ headers and libgcc runtime, which typically come from a `--gcc-toolchain=` path or are already present in the sysroot. Specific requirements depend on the sysroot layout and Clang version.

#### Find Modes Explained

`find_package`, `find_library`, and `find_path` behave according to `CMAKE_FIND_ROOT_PATH_MODE_*`:

| Mode | Behavior |
| --- | --- |
| `ONLY` | Search only under `CMAKE_FIND_ROOT_PATH` (and `CMAKE_SYSROOT`) |
| `NEVER` | Search only the host filesystem |
| `BOTH` | Search the roots first, then the host |

Typical policy: `PROGRAM NEVER` (you need build-machine tools such as `python3`, `protoc`, `git`), and `LIBRARY`, `INCLUDE`, `PACKAGE` set to `ONLY` (you must not accidentally link an x86-64 library).

#### Bare-Metal (Cortex-M) Toolchain File

```cmake
# toolchain/cortex-m4.cmake
set(CMAKE_SYSTEM_NAME      Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(CMAKE_C_COMPILER   arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_ASM_COMPILER arm-none-eabi-gcc)
set(CMAKE_OBJCOPY      arm-none-eabi-objcopy)
set(CMAKE_SIZE         arm-none-eabi-size)

set(MCU_FLAGS "-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16")
set(CMAKE_C_FLAGS_INIT   "${MCU_FLAGS} -ffunction-sections -fdata-sections")
set(CMAKE_CXX_FLAGS_INIT "${MCU_FLAGS} -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti")
set(CMAKE_EXE_LINKER_FLAGS_INIT
    "${MCU_FLAGS} -Wl,--gc-sections -specs=nano.specs -specs=nosys.specs")

set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
```

Firmware `CMakeLists.txt` fragment:

```cmake
add_executable(motor_fw src/main.c src/pwm.c src/startup_stm32.s)
target_link_options(motor_fw PRIVATE -T${CMAKE_SOURCE_DIR}/link/stm32.ld
                                     -Wl,-Map=motor_fw.map)

add_custom_command(TARGET motor_fw POST_BUILD
  COMMAND ${CMAKE_OBJCOPY} -O binary $<TARGET_FILE:motor_fw> motor_fw.bin
  COMMAND ${CMAKE_SIZE} $<TARGET_FILE:motor_fw>
  COMMENT "Creating flashable binary")
```

The floating-point flags (`-mfloat-abi`, `-mfpu`) must match the target core. Mixing hard-float and soft-float objects in a single link fails or produces incorrect ABI usage.

#### CMake Presets

`CMakePresets.json` (CMake 3.19 and newer) makes the toolchain selection reproducible and shareable:

```json
{
  "version": 3,
  "configurePresets": [
    {
      "name": "host-debug",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/build/host-debug",
      "cacheVariables": { "CMAKE_BUILD_TYPE": "Debug" }
    },
    {
      "name": "arm64-release",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/build/arm64-release",
      "toolchainFile": "${sourceDir}/toolchain/aarch64-linux.cmake",
      "cacheVariables": {
        "CMAKE_BUILD_TYPE": "Release",
        "BUILD_TESTING": "OFF"
      }
    }
  ],
  "buildPresets": [
    { "name": "arm64-release", "configurePreset": "arm64-release" }
  ]
}
```

```bash
cmake --preset arm64-release
cmake --build --preset arm64-release
```

The `toolchainFile` preset field requires a sufficiently recent preset schema version (3 or later) [version-dependent].

#### Toolchain File Rules and Caveats

- A toolchain file is read early and **multiple times** (including during `try_compile` sub-builds), so it should be idempotent and free of side effects.
- Changing the toolchain file or compiler requires a **fresh build directory**. CMake caches compiler detection results.
- Variables set in the toolchain file are not automatically propagated into `try_compile` projects unless listed in `CMAKE_TRY_COMPILE_PLATFORM_VARIABLES`.
- Use `CMAKE_CROSSCOMPILING` to branch inside `CMakeLists.txt`, and avoid `CMAKE_SYSTEM_PROCESSOR` string comparisons without normalization, since values such as `arm64` and `aarch64` both appear across platforms.

### Handling Native Tools During Cross Builds

Code generators (for example, `protoc`, `flatc`, `rosidl` generators, custom Python scripts) must run on the **build machine**, but libraries and applications must be built for the **target**. Common patterns:

1. **Use pre-installed native tools**: `find_program(PROTOC protoc)` with `CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER` finds the host's copy.
2. **Two-stage (superbuild) build**: build tools first with the host compiler (`ExternalProject_Add` with an empty toolchain), then pass the tool path to the cross build.
3. **Imported executable targets**: export tool targets from a native build and import them with `include(NativeTools.cmake)`.

```cmake
if(CMAKE_CROSSCOMPILING)
  find_program(PROTOC_EXECUTABLE protoc REQUIRED)
  add_executable(protobuf::protoc IMPORTED)
  set_target_properties(protobuf::protoc PROPERTIES IMPORTED_LOCATION ${PROTOC_EXECUTABLE})
else()
  # Build or find natively as usual
endif()
```

A version mismatch between the native `protoc` and the target's protobuf runtime headers can cause build or runtime failures. Keep both from the same release.

### Meson Cross Files

Meson uses INI-style files. See also the native file counterpart for the build machine.

```ini
# cross/aarch64-linux.ini
[binaries]
c          = 'aarch64-linux-gnu-gcc'
cpp        = 'aarch64-linux-gnu-g++'
ar         = 'aarch64-linux-gnu-ar'
strip      = 'aarch64-linux-gnu-strip'
pkg-config = 'aarch64-linux-gnu-pkg-config'
exe_wrapper = ['qemu-aarch64', '-L', '/opt/sysroots/aarch64']

[host_machine]
system     = 'linux'
cpu_family = 'aarch64'
cpu        = 'cortex-a72'
endian     = 'little'

[properties]
sys_root = '/opt/sysroots/aarch64'
pkg_config_libdir = '/opt/sysroots/aarch64/usr/lib/pkgconfig'

[built-in options]
c_args    = ['--sysroot=/opt/sysroots/aarch64', '-mcpu=cortex-a72']
cpp_args  = ['--sysroot=/opt/sysroots/aarch64', '-mcpu=cortex-a72']
c_link_args   = ['--sysroot=/opt/sysroots/aarch64']
cpp_link_args = ['--sysroot=/opt/sysroots/aarch64']
```

```bash
meson setup build-arm64 --cross-file cross/aarch64-linux.ini --buildtype=release
meson compile -C build-arm64
meson test -C build-arm64        # uses exe_wrapper
```

Points to note:

- `host_machine` describes where the output runs. Meson infers `build_machine` automatically.
- `exe_wrapper` lets Meson run target binaries (tests, configure-time checks such as `compiler.run()`). Without it, run-time checks fail in cross mode.
- Meson uses `native: true` in `dependency()`, `find_program()`, and `executable()` calls to select the build machine's version (for code generators).
- Multiple cross files can be stacked (`--cross-file a.ini --cross-file b.ini`), with later files overriding earlier ones.

### Autotools and Other Build Systems

**Autotools** (GNU configure) uses the triplet convention:

```bash
export SYSROOT=/opt/sysroots/aarch64
./configure --host=aarch64-linux-gnu \
            --prefix=/usr \
            CC="aarch64-linux-gnu-gcc --sysroot=$SYSROOT" \
            PKG_CONFIG_LIBDIR=$SYSROOT/usr/lib/pkgconfig \
            PKG_CONFIG_SYSROOT_DIR=$SYSROOT
make -j$(nproc)
make DESTDIR=$PWD/stage install
```

`--build` names the machine running the compiler (usually auto-detected), and `--host` names the machine that will run the result (this is opposite to the CMake naming intuition, so be careful when reading mixed documentation).

**pkg-config** needs three environment variables to avoid host contamination:

| Variable | Purpose |
| --- | --- |
| `PKG_CONFIG_LIBDIR` | Replaces the default `.pc` search path entirely (use this to lock to the sysroot) |
| `PKG_CONFIG_PATH` | Extends the default search path (does not prevent host fallback) |
| `PKG_CONFIG_SYSROOT_DIR` | Prefixes `-I` and `-L` paths from `.pc` files with the sysroot |

**Rust** uses `--target` plus a linker override in `.cargo/config.toml`:

```toml
[target.aarch64-unknown-linux-gnu]
linker = "aarch64-linux-gnu-gcc"
```

```bash
rustup target add aarch64-unknown-linux-gnu
cargo build --release --target aarch64-unknown-linux-gnu
```

**Go** cross-compiles by environment variables (`GOOS=linux GOARCH=arm64 go build`), and needs a C cross compiler through `CC` only if `cgo` is enabled.

**Bazel** expresses this through `platform()`, `constraint_value`, and registered `toolchain()` targets. Actions select an execution platform and a target platform separately, which cleanly separates native build tools from target outputs.

### ROS 2 and Colcon Cross Builds

ROS 2 workspaces use the same CMake toolchain mechanism, passed through colcon:

```bash
colcon build \
  --merge-install \
  --cmake-args \
    -DCMAKE_TOOLCHAIN_FILE=$PWD/toolchain/aarch64-linux.cmake \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_TESTING=OFF \
    -DTHIRDPARTY=ON
```

Considerations:

- The sysroot must contain the **target ROS 2 installation** (`/opt/ros/<distro>`) so `find_package(rclcpp)` resolves target libraries.
- `ament_cmake` packages that generate code (`rosidl_generate_interfaces`) invoke Python generators, so the **build machine** needs a matching ROS 2 installation for those tools, while the sysroot supplies target typesupport libraries. [Unverified] The exact split and required workarounds vary by ROS 2 distribution and package.
- Python packages with native extensions require extra care, because extension modules must be built for the target interpreter and ABI.
- Container-based alternatives exist: build natively inside an aarch64 container using QEMU emulation (`docker buildx` with `--platform linux/arm64`). This is simpler and more accurate but usually much slower.

### Testing Cross-Compiled Binaries

| Approach | Description | Trade-offs |
| --- | --- | --- |
| **QEMU user-mode** | `qemu-aarch64 -L $SYSROOT ./controller` runs a foreign ELF using the sysroot's dynamic loader | Fast and simple. Does not emulate hardware peripherals or real-time behavior, and some syscalls or `ioctl`s are unsupported |
| **QEMU system-mode** | Boots a full target OS image | More realistic, slower, and needs an image |
| **On-target execution** | Copy via `scp` or `rsync`, run over SSH | Most realistic. Requires hardware and deployment automation |
| **Hardware-in-the-loop (HIL)** | Test rig with real actuators and sensors | Highest fidelity, needs dedicated runners |
| **Emulators and simulators for MCUs** | Renode, QEMU `-M` machine models, vendor simulators | Peripheral coverage varies |

CMake integration for QEMU-driven tests:

```cmake
set(CMAKE_CROSSCOMPILING_EMULATOR qemu-aarch64 -L ${CMAKE_SYSROOT})
enable_testing()
add_test(NAME pid_test COMMAND pid_test)   # automatically prefixed with the emulator
```

**Example**: run and verify a cross-built binary

```bash
file build-arm64/controller
qemu-aarch64 -L /opt/sysroots/aarch64 build-arm64/controller --self-test
readelf -d build-arm64/controller | grep -E 'NEEDED|RPATH|RUNPATH'
```

**Output** (abbreviated)

```text
build-arm64/controller: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV),
dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, for GNU/Linux 3.7.0, not stripped
[self-test] PASS
 0x0000000000000001 (NEEDED)   Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)   Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)   Shared library: [libc.so.6]
```

Exact strings depend on the toolchain and binutils version.

### Deployment and Debugging

**Deployment**

```bash
# Strip and copy
aarch64-linux-gnu-strip -o controller.stripped build-arm64/controller
rsync -avz controller.stripped robot@192.168.1.50:/opt/robot/bin/controller

# Or stage an install tree
DESTDIR=$PWD/stage cmake --install build-arm64
rsync -a stage/ robot@192.168.1.50:/
```

Release binaries are usually shipped stripped, with unstripped copies or separate debug files (`objcopy --only-keep-debug`) archived for symbolication.

**Remote debugging with gdbserver**

```bash
# On the robot
gdbserver :2345 /opt/robot/bin/controller

# On the workstation
gdb-multiarch build-arm64/controller
(gdb) set sysroot /opt/sysroots/aarch64
(gdb) target remote 192.168.1.50:2345
```

Setting `sysroot` in GDB makes it resolve shared library symbols from the workstation copy rather than downloading them from the target.

### Reproducible and Containerized Toolchains

Cross toolchains are a common source of "works on my machine" variance. Mitigations:

- **Pin a builder container image** that includes the compiler, sysroot, CMake, and Ninja at fixed versions, and reference it by digest in CI.
- **Store toolchain files in the repository** and select them through presets or CI scripts, never through developer shell state.
- **Use a hermetic toolchain** (a downloaded, checksummed compiler and sysroot) with build systems that support it. Bazel toolchain modules are one such approach.
- **Yocto or Buildroot SDKs** produce a matching compiler and sysroot from the same recipe set as the robot's OS image, which keeps ABI and library versions aligned.
- **Record versions**: `aarch64-linux-gnu-g++ --version`, glibc version in the sysroot, and CMake version, in build logs.

Example multi-stage Dockerfile fragment for a builder image:

```dockerfile
FROM ubuntu:22.04 AS builder
RUN apt-get update && apt-get install -y --no-install-recommends \
      g++-aarch64-linux-gnu cmake ninja-build qemu-user pkg-config python3 \
    && rm -rf /var/lib/apt/lists/*
COPY sysroot/ /opt/sysroots/aarch64/
ENV SYSROOT=/opt/sysroots/aarch64
```

### Comparison of Cross-Compilation Mechanisms

| Aspect | CMake toolchain file | Meson cross file | Autotools | Bazel platforms | Cargo target |
| --- | --- | --- | --- | --- | --- |
| Format | CMake script | INI | Command-line triplets and env vars | Starlark targets | TOML config |
| Sysroot | `CMAKE_SYSROOT` | `sys_root` + flags | `--sysroot` in `CC` | Toolchain config | Linker args |
| Native tool separation | Manual (find modes, imports) | `native: true` | Manual | Automatic (exec vs target configuration) | Build scripts run on host |
| Emulated test runner | `CMAKE_CROSSCOMPILING_EMULATOR` | `exe_wrapper` | Manual | `--run_under` | `runner` setting |
| Bare metal support | `Generic` system name | `system = 'bare metal'` style values | `--host=arm-none-eabi` | Custom toolchain rules | `no_std` targets |

### Best Practices for Robotics and Automation Projects

- **Keep one toolchain file per target platform** (`aarch64-linux`, `armhf-linux`, `cortex-m4`, `x86_64-native`) in a `toolchain/` directory, and name them after the platform.
- **Never hard-code absolute paths** in the file. Read `SYSROOT` and toolchain roots from environment variables or cache variables, and fail with a clear message if they are unset.
- **Use separate build directories** per target (`build/host`, `build/arm64`, `build/cm4`). Do not reconfigure a directory with a different toolchain.
- **Match CPU flags to the actual hardware**, and prefer a conservative baseline (for example, `-march=armv8-a`) when the fleet contains multiple SoC generations. Aggressive tuning such as `-mcpu=native` is invalid when cross compiling, because `native` refers to the build machine.
- **Match floating-point and ABI settings** between all objects and libraries in a link.
- **Constrain the search paths** so that `find_package` and pkg-config cannot fall back to host libraries.
- **Validate the output** with `file`, `readelf -A`, and `readelf -d` in CI, and fail the build if the architecture or required GLIBC symbol version exceeds the target's.
- **Keep the sysroot synchronized** with the robot image, ideally produced from the same image build.
- **Test in layers**: unit tests under QEMU user-mode, integration tests on a target board in CI, and safety-related tests on HIL rigs.
- **Isolate hardware-specific code** behind interfaces so most logic can be built and tested natively as well as cross-compiled.
- **Handle real-time and safety constraints** by pinning compiler versions and flags for certified or safety-relevant builds, and archiving the toolchain with the release. [Inference] Certification regimes usually require documented toolchain qualification.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Binary runs on the workstation instead of failing, or `file` shows x86-64 | Toolchain file not applied | Verify `CMAKE_TOOLCHAIN_FILE` was set at the first configure; use a fresh build directory |
| `cannot find -lfoo` or missing headers | Sysroot incomplete, or missing `-dev` packages | Install target `-dev` packages into the sysroot; check `-print-search-dirs` |
| Links against host libraries | Find modes permit host search | `CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY`, set `PKG_CONFIG_LIBDIR` |
| `GLIBC_2.xx not found` at runtime | Sysroot glibc newer than target's | Rebuild against the target's sysroot, or link statically for simple tools |
| `error while loading shared libraries` on the robot | Runtime library missing or wrong RPATH | Check `readelf -d`; install libraries on target; set `RUNPATH` deliberately |
| Absolute symlinks in sysroot point to the host | Sysroot copied without link fixing | Use `symlinks -rc` or a relink script, or copy with `rsync --safe-links` |
| CMake `try_compile` fails on bare metal | It tries to link a full executable | `set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)` |
| Configure-time run check fails (Autotools, Meson, CMake `try_run`) | Target binary cannot run on the build machine | Provide `exe_wrapper` or `CMAKE_CROSSCOMPILING_EMULATOR`; pre-seed results with cache variables |
| Code generator crashes with "Exec format error" | Generator built for the target and executed on the build machine | Build it for the build machine, use `native: true` (Meson) or imported native targets |
| `Illegal instruction` on the robot | CPU flags exceed target capabilities | Lower `-march` / `-mcpu`, verify with `readelf -A` |
| Hard-float / soft-float link errors | Mismatched `-mfloat-abi` between objects | Use the same ABI flags everywhere, rebuild dependencies |
| Python extension import fails on target | Built for host interpreter or ABI | Build with target Python headers and matching `SOABI` |
| Different results after switching compilers | Cached compiler detection | Delete the build directory, re-run configure |
| pkg-config returns host paths | `PKG_CONFIG_PATH` used instead of `PKG_CONFIG_LIBDIR` | Set `PKG_CONFIG_LIBDIR` and `PKG_CONFIG_SYSROOT_DIR` |

### Practical Exercise

**Example**: cross compile, verify, and test a small controller for aarch64

```bash
# 1. Install a Debian/Ubuntu cross toolchain and emulator
sudo apt-get install g++-aarch64-linux-gnu qemu-user cmake ninja-build

# 2. Use the distribution-provided sysroot
export SYSROOT=/usr/aarch64-linux-gnu

# 3. Configure with the toolchain file
cmake -S . -B build-arm64 -G Ninja \
      -DCMAKE_TOOLCHAIN_FILE=$PWD/toolchain/aarch64-linux.cmake \
      -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_CROSSCOMPILING_EMULATOR="qemu-aarch64;-L;$SYSROOT"

# 4. Build
cmake --build build-arm64

# 5. Inspect
file build-arm64/controller
aarch64-linux-gnu-readelf -A build-arm64/controller | head

# 6. Run the tests under emulation
ctest --test-dir build-arm64 --output-on-failure

# 7. Deploy to the robot
scp build-arm64/controller robot@192.168.1.50:/opt/robot/bin/
```

**Output** (abbreviated)

```text
-- The C compiler identification is GNU 11.4.0
-- The CXX compiler identification is GNU 11.4.0
-- Detecting CXX compiler ABI info - done
-- Build files have been written to: /home/dev/robot/build-arm64
[12/12] Linking CXX executable controller
build-arm64/controller: ELF 64-bit LSB pie executable, ARM aarch64 ...
Attribute Section: aeabi
100% tests passed, 0 tests failed out of 3
```

Compiler versions and message formats vary by distribution and CMake version. Note that the distribution-provided sysroot only contains libraries that were installed as cross packages (for example, `libeigen3-dev:arm64` requires enabling the `arm64` architecture in the package manager), so additional third-party dependencies typically require building or fetching a fuller sysroot.

**Conclusion**

Cross compilation separates *where code is built* from *where it runs*. A toolchain file, or its equivalent in other build systems, captures the compiler, target architecture, sysroot, and library search policy in a single version-controlled artifact, so that builds for aarch64 robots, embedded controllers, and simulation hosts are repeatable. Reliable cross builds depend on a sysroot that matches the deployed image, strict control over library and program search paths, correct handling of native code generators, matched CPU and ABI flags, and layered testing through emulation and on-target runs. Pinning toolchains in containers or hermetic toolchain packages extends this reliability to CI and release pipelines.

**Related Topics**

- CMake presets, toolchain packaging, and `CMAKE_TRY_COMPILE_PLATFORM_VARIABLES`
- Meson native and cross files, `exe_wrapper`, and `native: true` dependencies
- Yocto Project and OpenEmbedded SDKs, Buildroot, and Crosstool-NG
- Bare-metal firmware builds: linker scripts, startup code, newlib/picolibc, and `objcopy`
- Clang/LLVM cross compilation, `lld`, and compiler-rt
- ROS 2 cross compilation, sysroots, and container-based builds
- Multi-architecture container images with Docker `buildx` and QEMU binfmt
- Remote debugging with `gdbserver`, `gdb-multiarch`, and OpenOCD
- Hermetic toolchains and sysroots under Bazel
- Reproducible builds and toolchain qualification for safety-critical software
- Static linking, `musl`, and minimizing runtime dependencies for embedded targets
- Cross-language builds with Rust `cargo` targets and Go `GOOS`/`GOARCH`