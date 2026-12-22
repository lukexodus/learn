## Compilation, Linking, and Toolchain Concepts


Compilation and linking transform human-written source code into executable programs, libraries, or firmware images. A **toolchain** is the coordinated set of programs that performs this transformation: preprocessor, compiler, assembler, linker, archiver, and binary utilities, plus the standard library, headers, and startup files they depend on. In robotics and automation, toolchains must target very different environments: a Linux x86-64 development host, an AArch64 onboard computer, a Cortex-M microcontroller with no operating system, or a PLC runtime. The concepts below are described primarily for the C and C++ ecosystem (GCC, Clang/LLVM, MSVC) with notes on Rust and other compiled languages. Flag names, default behaviors, and file formats vary by compiler version, operating system, and target, so verify against the documentation for the toolchain you use.

### Why Toolchain Concepts Matter

**Key Points**

- **Reproducibility:** The same source can yield different binaries under different compiler versions, flags, or libraries. Understanding the pipeline is the basis for reproducible builds.
- **Cross-compilation:** Robots frequently run on architectures different from the developer machine, so host, build, and target platforms must be distinguished.
- **Diagnosing failures:** Errors such as "undefined reference," "cannot find -lfoo," "GLIBC_2.34 not found," or "relocation truncated to fit" are linker or loader problems, not compiler problems.
- **Resource constraints:** Firmware must fit fixed Flash and RAM; knowing what the linker places where is essential.
- **Safety and quality:** Warning flags, sanitizers, and hardening options are enabled at the toolchain level.

### The Build Pipeline

```mermaid
flowchart LR
    A[Source .c/.cpp/.h] --> B[Preprocessor: cpp]
    B --> C[Translation unit .i/.ii]
    C --> D[Compiler front end: parse + semantic analysis]
    D --> E[Optimizer: IR passes]
    E --> F[Code generator -> assembly .s]
    F --> G[Assembler: as]
    G --> H[Object file .o/.obj]
    H --> I[Linker: ld / lld / mold]
    L[Static libs .a + shared libs .so] --> I
    S[Linker script / startup code] --> I
    I --> J[Executable / shared library / firmware ELF]
    J --> K[Loader at runtime or flash programmer]
```

| Stage | Input | Output | Typical tool |
| --- | --- | --- | --- |
| Preprocessing | `.c`, `.cpp`, headers | Expanded translation unit | `gcc -E`, `clang -E` |
| Compilation | Translation unit | Assembly | `gcc -S`, `clang -S` |
| Assembly | Assembly | Relocatable object file | `as`, `gcc -c` |
| Archiving (optional) | Object files | Static library `.a` | `ar`, `llvm-ar` |
| Linking | Objects, libraries | Executable or shared library | `ld`, `lld`, `gold`, `mold` |
| Post-processing | ELF | Raw binary, HEX, stripped file | `objcopy`, `strip` |
| Loading | Executable | Running process | OS loader (`ld.so`) or flash tool |

Running each stage separately is useful for diagnosis:

```bash
gcc -E main.c -o main.i          # preprocess only
gcc -S main.c -o main.s          # compile to assembly
gcc -c main.c -o main.o          # compile and assemble to object
gcc main.o util.o -o app         # link
gcc -v main.c -o app             # show the exact sub-commands and search paths
```

### Translation Units and the Preprocessor

A **translation unit** is a source file after preprocessing: the `.c` or `.cpp` file with all `#include` directives expanded and macros substituted. The compiler sees one translation unit at a time and knows nothing about the others, which is why declarations must be shared via headers and why the linker must later reconcile symbols.

```c
/* config.h */
#ifndef CONFIG_H
#define CONFIG_H
#define MAX_JOINTS 6
#ifdef DEBUG
  #define LOG(...) fprintf(stderr, __VA_ARGS__)
#else
  #define LOG(...) ((void)0)
#endif
#endif
```

**Key Points**

- Use include guards (`#ifndef`) or `#pragma once` (widely supported, non-standard) to prevent redefinition errors.
- Preprocessor macros are textual and unscoped; prefer `constexpr`, `enum`, and `inline` functions where possible.
- `-D NAME=value` defines macros from the command line and is how build systems inject configuration.
- `-I dir` adds header search paths; `-isystem dir` marks a directory as system headers so warnings from them are suppressed.
- Generate dependency information with `-MMD -MP` so build tools know which headers each object depends on.

### Compilation: From Source to Object Code

The compiler parses source, checks types, builds an intermediate representation (IR), applies optimizations, and emits target-specific machine code. GCC uses GIMPLE/RTL; Clang emits LLVM IR.

#### Optimization Levels

| Flag | Typical effect (GCC/Clang) |
| --- | --- |
| `-O0` | No optimization; fastest compile; best debugging |
| `-O1` | Basic optimizations |
| `-O2` | Most optimizations without large size increases; common release default |
| `-O3` | Aggressive optimization, including vectorization and inlining |
| `-Os` | Optimize for size; common for firmware |
| `-Oz` | Smaller than `-Os` (Clang) |
| `-Og` | Optimize while preserving debuggability (GCC) |
| `-ffast-math` | Relaxes IEEE floating-point rules; can change numerical results and should be used with care in control and estimation code |

Exact pass sets differ per compiler version. Optimizing compilers may assume the absence of undefined behavior, so code with signed overflow, out-of-bounds access, or aliasing violations can behave differently between `-O0` and `-O2`.

#### Common Compile Flags

```bash
g++ -std=c++17 -O2 -g -Wall -Wextra -Wpedantic -Wconversion -Wshadow \
    -fPIC -MMD -MP -I include -c src/controller.cpp -o build/controller.o
```

| Flag | Purpose |
| --- | --- |
| `-std=c11`, `-std=c++17` | Language standard |
| `-Wall -Wextra -Wpedantic` | Enable warnings |
| `-Werror` | Treat warnings as errors (often enabled in CI) |
| `-g`, `-g3`, `-ggdb` | Emit debug information |
| `-fPIC` | Position-independent code, required for shared libraries on most platforms |
| `-fno-exceptions`, `-fno-rtti` | Disable C++ features common in constrained firmware |
| `-ffunction-sections -fdata-sections` | Place each function/datum in its own section so the linker can discard unused ones |
| `-march=`, `-mcpu=`, `-mtune=` | Select target instruction set or tune scheduling |
| `-mfpu=`, `-mfloat-abi=` | ARM floating-point hardware and ABI selection |
| `-flto` | Link-time optimization (see below) |

**Key Points**

- Using `-march=native` produces binaries that may not run on other CPUs; avoid it for distributed artifacts.
- Mixing objects built with different floating-point ABIs (`-mfloat-abi=soft` vs. `hard`) or different C++ standard-library ABIs causes link or runtime failures.

### Object Files and Symbols

An **object file** (ELF `.o` on Linux, COFF `.obj` on Windows, Mach-O on macOS) contains machine code in **sections**, a **symbol table**, and **relocation** entries.

| Section | Contents |
| --- | --- |
| `.text` | Machine code |
| `.rodata` | Read-only data, string literals |
| `.data` | Initialized writable globals |
| `.bss` | Zero-initialized globals (occupies no file space) |
| `.symtab`, `.strtab` | Symbol and string tables |
| `.rela.*` | Relocations: places the linker must patch |
| `.debug_*` | DWARF debug information |
| `.init_array` / `.fini_array` | Static constructors and destructors |

```bash
nm -C build/controller.o                 # list symbols (T=text, U=undefined, D=data, B=bss, W=weak)
objdump -d -C build/controller.o         # disassemble
readelf -S build/controller.o            # section headers
readelf -s build/controller.o            # symbol table
size build/controller.o                  # text/data/bss sizes
```

#### Symbol Visibility, Linkage, and Name Mangling

```c
static int helper(int x);        // internal linkage: visible only in this translation unit
int public_api(int x);           // external linkage: visible to the linker
extern int shared_counter;       // declaration; definition lives in one .c file
```

- **C symbols** are usually emitted unchanged (some platforms prefix an underscore).
- **C++ symbols** are **mangled** to encode namespaces, parameter types, and templates, for example `_ZN5robot5Motor4stepEv`. Demangle with `c++filt` or `nm -C`.
- `extern "C"` disables C++ mangling for functions meant to be called from C or other languages.
- **Visibility:** `-fvisibility=hidden` hides symbols by default; export the public API explicitly (`__attribute__((visibility("default")))` or `__declspec(dllexport)`).
- **Weak symbols** (`__attribute__((weak))`) can be overridden by a strong definition, commonly used for default interrupt handlers in firmware.

### Linking

The **linker** combines object files and libraries into a single output. Its main tasks are:

1. **Symbol resolution:** match each undefined reference to exactly one definition.
2. **Section merging and layout:** combine like sections and assign addresses.
3. **Relocation:** patch addresses and offsets in the code and data.

```mermaid
flowchart TD
    A[a.o: defines main, needs foo] --> L[Linker]
    B[b.o: defines foo, needs bar] --> L
    C[libbar.a: defines bar] --> L
    L --> R1[Resolve symbols: main, foo, bar]
    R1 --> R2[Merge .text/.data/.bss sections]
    R2 --> R3[Assign addresses using linker script or defaults]
    R3 --> R4[Apply relocations]
    R4 --> O[Executable ELF]
```

#### The One Definition Rule and Duplicate Symbols

Defining the same non-inline, non-template symbol in two translation units causes a "multiple definition" error. The classic cause is defining a variable or non-inline function in a header. In C++, `inline` functions and variables and templates are exempt, provided all definitions are identical.

```cpp
// header.hpp - WRONG: each including .cpp gets its own definition -> multiple definition error
int counter = 0;

// header.hpp - CORRECT (C++17): one shared entity across translation units
inline int counter = 0;
```

#### Static Libraries

A **static library** (`.a`, or `.lib` on Windows) is an archive of object files. The linker extracts only the members needed to resolve outstanding undefined symbols, and copies that code into the final binary.

```bash
ar rcs libmath_utils.a vec.o mat.o          # create archive
gcc main.o -L. -lmath_utils -o app          # link: -L dir, -l name (libNAME.a / libNAME.so)
```

**Key Points**

- **Order matters** with static archives on traditional Unix linkers: libraries are scanned left to right, and a library must appear **after** the objects that reference it. Circular dependencies may need `-Wl,--start-group a.a b.a -Wl,--end-group`.
- Static linking makes the binary self-contained and simplifies deployment to robots, at the cost of larger binaries and no shared security updates.
- With `-ffunction-sections -fdata-sections` and `-Wl,--gc-sections`, unused code is discarded.

#### Shared (Dynamic) Libraries

A **shared library** (`.so` on Linux, `.dylib` on macOS, `.dll` on Windows) is loaded at runtime and shared among processes.

```bash
gcc -fPIC -c vec.c -o vec.o
gcc -shared -Wl,-soname,libvec.so.1 -o libvec.so.1.2.0 vec.o
ln -s libvec.so.1.2.0 libvec.so.1     # runtime name (soname)
ln -s libvec.so.1 libvec.so           # linker name (used by -lvec)
gcc main.o -L. -lvec -o app
```

| Name | Example | Used by |
| --- | --- | --- |
| Real name | `libvec.so.1.2.0` | Actual file |
| soname | `libvec.so.1` | Recorded in the binary; identifies ABI-compatible versions |
| Linker name | `libvec.so` | `-lvec` at link time |

**Key Points**

- The **soname** encodes ABI compatibility: bump the major number when the ABI breaks.
- On Linux, dynamic linking uses a **Global Offset Table (GOT)** and **Procedure Linkage Table (PLT)** so calls can be resolved at load or first call time; `-Wl,-z,now` forces eager binding and `-Wl,-z,relro` hardens the GOT.
- Position-independent code has a small overhead versus non-PIC code; on modern 64-bit CPUs it is usually modest but should be measured for hot paths.

#### Static vs. Dynamic Linking

| Aspect | Static | Dynamic |
| --- | --- | --- |
| Deployment | Single self-contained file | Requires matching libraries on target |
| Binary size | Larger | Smaller |
| Updates | Rebuild and redeploy | Replace library (if ABI compatible) |
| Startup | No load-time resolution | Load-time symbol resolution |
| Memory | Duplicate code per program | Code pages shareable across processes |
| Licensing | Some licenses (for example LGPL) impose conditions on static linking | Generally simpler for LGPL compliance; consult legal guidance |
| Plugins | Not possible | Supported via `dlopen` |

### Runtime Loading and Library Resolution

At program start on Linux, the dynamic loader (`ld.so`) reads the executable's `DT_NEEDED` entries and searches for each library.

Search order (simplified; details vary by system and flags):

1. `DT_RPATH` (if no `DT_RUNPATH`)
2. `LD_LIBRARY_PATH`
3. `DT_RUNPATH`
4. Loader cache (`/etc/ld.so.cache`, updated with `ldconfig`)
5. Default directories (`/lib`, `/usr/lib`)

```bash
ldd ./app                                   # list resolved shared-library dependencies
readelf -d ./app | grep -E 'NEEDED|RPATH|RUNPATH|SONAME'
LD_DEBUG=libs ./app                         # trace loader decisions
gcc main.o -L. -lvec -Wl,-rpath,'$ORIGIN/../lib' -o app   # relocatable runtime path
```

**Key Points**

- `$ORIGIN` in an rpath makes a bundle relocatable relative to the executable.
- `ldd` may execute the target binary on some systems; avoid running it on untrusted files, and use `readelf -d` or `objdump -p` instead.
- Relying on `LD_LIBRARY_PATH` in production is fragile; prefer rpath/runpath, `ldconfig`, or static linking.
- Runtime loading with `dlopen`/`dlsym` (Windows: `LoadLibrary`/`GetProcAddress`) enables plugin architectures, as used by ROS 2 component loaders and many drivers.

```c
#include <dlfcn.h>

void *h = dlopen("libplugin.so", RTLD_NOW);
if (!h) { fprintf(stderr, "%s\n", dlerror()); return 1; }
typedef int (*run_fn)(void);
run_fn run = (run_fn)dlsym(h, "plugin_run");
if (run) run();
dlclose(h);
```

### Linker Scripts and Memory Layout (Embedded Focus)

On bare-metal targets, a **linker script** maps sections to physical memory regions, defines the stack and heap, and exports symbols used by startup code.

```plaintext
/* Simplified GNU ld script; addresses and sizes are device-specific */
MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

SECTIONS
{
  .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
  .text       : { *(.text*) *(.rodata*) . = ALIGN(4); } > FLASH

  _sidata = LOADADDR(.data);
  .data : { _sdata = .; *(.data*) . = ALIGN(4); _edata = .; } > RAM AT > FLASH
  .bss  : { _sbss = .; *(.bss*) *(COMMON) . = ALIGN(4); _ebss = .; } > RAM

  _estack = ORIGIN(RAM) + LENGTH(RAM);
}
```

| Concept | Meaning |
| --- | --- |
| **VMA** (virtual/run address) | Address where a section lives at runtime |
| **LMA** (load address) | Address where a section is stored in the image; `.data` has LMA in Flash and VMA in RAM |
| `KEEP()` | Prevents `--gc-sections` from discarding a section (for example the vector table) |
| `ALIGN()` | Aligns location counter to a boundary |
| Startup code | Copies `.data` from LMA to VMA, zeroes `.bss`, then calls `main` |

```bash
arm-none-eabi-gcc -mcpu=cortex-m4 -mthumb -Os -ffunction-sections -fdata-sections \
    main.c startup.c -T linker.ld -Wl,--gc-sections -Wl,-Map=firmware.map \
    -nostartfiles -o firmware.elf
arm-none-eabi-size firmware.elf
arm-none-eabi-objcopy -O binary firmware.elf firmware.bin
arm-none-eabi-objcopy -O ihex   firmware.elf firmware.hex
```

**Key Points**

- The **map file** (`-Wl,-Map=`) shows where every symbol landed and how much space each object consumes; it is the primary tool for shrinking firmware.
- Freestanding builds (`-ffreestanding`, `-nostdlib`, `-nostartfiles`) omit the hosted C runtime; you supply startup code and any needed library functions.
- Embedded C libraries such as newlib, newlib-nano (`--specs=nano.specs`), picolibc, and musl trade features for size; `printf` with floating-point support can add significant Flash usage.
- Stack overflow into `.bss` or heap is silent on many MCUs; reserve and check stack regions deliberately.

### Link-Time Optimization (LTO)

With `-flto`, the compiler stores IR in object files, and the link step performs whole-program optimization (cross-module inlining, dead-code removal, devirtualization).

```bash
g++ -O2 -flto -c a.cpp b.cpp
g++ -O2 -flto a.o b.o -o app             # optimizations occur at link time
clang++ -O2 -flto=thin a.cpp b.cpp -o app   # ThinLTO: scalable, parallel
```

**Key Points**

- LTO can reduce size and improve speed, but gains are workload-dependent and should be measured.
- It increases link time and memory use, and it complicates debugging.
- Use the same compiler version for compiling and LTO linking; use matching `gcc-ar`/`gcc-nm` wrappers for archives that contain LTO objects.
- Undefined behavior can surface differently after cross-module optimization.

### Toolchain Components and Families

| Component | GNU/GCC | LLVM/Clang | MSVC |
| --- | --- | --- | --- |
| C/C++ compiler | `gcc`, `g++` | `clang`, `clang++` | `cl.exe` |
| Assembler | `as` | integrated / `llvm-mc` | `ml64.exe` |
| Linker | `ld`, `gold` | `lld` | `link.exe` |
| Archiver | `ar` | `llvm-ar` | `lib.exe` |
| Inspection | `nm`, `objdump`, `readelf`, `size` | `llvm-nm`, `llvm-objdump`, `llvm-readelf` | `dumpbin` |
| Debugger | `gdb` | `lldb` | Visual Studio debugger, WinDbg |
| C++ standard library | `libstdc++` | `libc++` (or `libstdc++`) | MSVC STL |
| C runtime | `glibc`, `musl`, newlib | same | UCRT |
| Alternative linkers | `mold`, `gold` | `lld`, `mold` | n/a |

Other toolchains used in robotics and automation include IAR Embedded Workbench, Arm Compiler (Keil MDK), TI Code Composer, Green Hills, `rustc` with LLVM, the Go toolchain (its own compiler and linker), and vendor PLC compilers.

### Cross-Compilation

Three platforms are distinguished by convention:

| Term | Meaning |
| --- | --- |
| **Build** | The machine performing the compilation |
| **Host** | The machine where the produced binary will run |
| **Target** | (Only relevant when building a compiler) the machine for which the built compiler will generate code |

For most robotics work, the build machine is an x86-64 laptop or CI runner, and the host (where the binary runs) is an AArch64 robot computer or a Cortex-M MCU.

```mermaid
flowchart LR
    DEV[Build machine: x86-64 Linux] --> XC[Cross toolchain: aarch64-linux-gnu-gcc]
    SR[Sysroot: target headers + libs] --> XC
    XC --> BIN[AArch64 executable]
    BIN --> ROBOT[Robot computer: AArch64]
    DEV --> XM[Cross toolchain: arm-none-eabi-gcc]
    XM --> FW[Cortex-M firmware ELF]
    FW --> MCU[Microcontroller via SWD/JTAG]
```

#### Target Triplets

A **target triple** identifies architecture, vendor, operating system, and ABI, for example:

| Triple | Meaning |
| --- | --- |
| `x86_64-linux-gnu` | 64-bit x86, Linux, glibc |
| `aarch64-linux-gnu` | 64-bit ARM, Linux, glibc |
| `arm-linux-gnueabihf` | 32-bit ARM, Linux, hard-float ABI |
| `arm-none-eabi` | 32-bit ARM, bare metal (no OS) |
| `riscv64-unknown-elf` | 64-bit RISC-V, bare metal |
| `x86_64-w64-mingw32` | 64-bit Windows via MinGW |

Naming details vary by vendor, and Clang uses its own normalized form (for example `aarch64-unknown-linux-gnu`).

#### Sysroots

A **sysroot** is a directory tree that mimics the target's root filesystem (headers and libraries for the target), so the cross-compiler links against target libraries rather than host libraries.

```bash
aarch64-linux-gnu-g++ --sysroot=/opt/sysroots/aarch64 \
    -I/opt/sysroots/aarch64/usr/include -O2 main.cpp -o app_arm64

clang++ --target=aarch64-linux-gnu --sysroot=/opt/sysroots/aarch64 \
    -fuse-ld=lld main.cpp -o app_arm64

file app_arm64        # confirms: ELF 64-bit LSB executable, ARM aarch64
```

**Key Points**

- The **glibc version** in the sysroot must not be newer than what the target provides; a binary built against a newer glibc fails with "version `GLIBC_2.xx' not found" on older systems.
- Options to avoid glibc mismatch: build against the oldest supported target sysroot, link statically (or against musl), or build inside a container matching the target OS.
- Build-time helper programs (code generators) must be compiled for the build machine, not the target; build systems distinguish these cases.
- Emulation with QEMU user-mode (`qemu-aarch64`) or `binfmt_misc` can run target binaries for testing, with slower speed and some behavioral differences.

### Application Binary Interface (ABI) and Compatibility

An **ABI** defines calling conventions, type sizes and alignment, struct layout, name mangling, exception handling, and vtable layout. Binaries and libraries interoperate only when their ABIs match.

| ABI concern | Example failure |
| --- | --- |
| C++ standard-library ABI | libstdc++'s dual ABI (`_GLIBCXX_USE_CXX11_ABI=0/1`) mismatch causes undefined references involving `std::__cxx11::string` |
| Floating-point ABI | Mixing soft-float and hard-float ARM objects fails at link time |
| Compiler differences | GCC and Clang are largely compatible on the Itanium C++ ABI on Linux; MSVC is not compatible with either |
| Struct layout | Different packing or `long` size across Windows/Linux |
| Standard-version differences | Different `-std` values can change ABI for some library types |

```bash
readelf -A app_arm              # ARM build attributes, including float ABI
objdump -p libfoo.so | grep SONAME
abidiff old/libfoo.so new/libfoo.so   # libabigail: detect ABI changes
```

### Debug Information, Stripping, and Reproducibility

```bash
gcc -g -O2 main.c -o app                        # embed DWARF
objcopy --only-keep-debug app app.debug         # split out symbols
strip --strip-unneeded app                      # shrink deployed binary
objcopy --add-gnu-debuglink=app.debug app       # link stripped binary to debug file
```

**Key Points**

- Keep the unstripped ELF (or split debug file) for each released build so crash addresses and core dumps can be symbolicated later.
- Build IDs (`-Wl,--build-id`) uniquely identify each binary for symbol lookup.
- For **reproducible builds**, pin compiler and library versions, use containerized builds, set `SOURCE_DATE_EPOCH`, avoid embedding timestamps and absolute paths (`-ffile-prefix-map=/build/path=.`), and use deterministic archive options (`ar D`). Full bit-for-bit reproducibility also depends on the build system and toolchain details.

### Sanitizers, Hardening, and Analysis Flags

| Option | Purpose |
| --- | --- |
| `-fsanitize=address` (ASan) | Detects out-of-bounds and use-after-free |
| `-fsanitize=undefined` (UBSan) | Detects many undefined-behavior cases |
| `-fsanitize=thread` (TSan) | Detects data races |
| `-fsanitize=memory` (MSan, Clang) | Detects use of uninitialized memory |
| `-fstack-protector-strong` | Stack canaries |
| `-D_FORTIFY_SOURCE=2` (with optimization) | Checked variants of some libc functions |
| `-fPIE -pie` | Position-independent executables (enables ASLR) |
| `-Wl,-z,relro,-z,now` | Read-only relocations and eager binding |
| `-fanalyzer` (GCC), `clang-tidy`, `cppcheck` | Static analysis |

Sanitizers are mainly used on host (desktop/CI) builds; support on bare-metal targets is limited or absent, and runtime overhead can be substantial. Sanitizer options are mutually restricted (for example ASan and TSan cannot be combined).

### Build Systems and Their Relationship to the Toolchain

The compiler and linker are invoked by a **build system** that tracks dependencies and rebuilds only what changed.

| Tool | Role |
| --- | --- |
| Make | Rule-based builder using timestamps |
| Ninja | Fast low-level executor, usually generated by another tool |
| CMake | Meta-build system; generates Makefiles or Ninja files; supports toolchain files |
| Meson | Meta-build system with cross files |
| Bazel / Buck2 | Hermetic, cached, monorepo-scale builders |
| Cargo | Rust's build tool and package manager |
| colcon + ament | ROS 2 workspace builder layered on CMake and Python packaging |

```plaintext
# CMake toolchain file for cross-compilation (arm-toolchain.cmake)
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)
set(CMAKE_SYSROOT /opt/sysroots/aarch64)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
```

```bash
cmake -S . -B build -G Ninja -DCMAKE_TOOLCHAIN_FILE=arm-toolchain.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

Build accelerators include `ccache` and `sccache` (compiler-output caches), precompiled headers, unity builds, and faster linkers (`lld`, `mold`); their benefit depends on project structure and should be measured.

### Dependency Discovery: Headers and Libraries

Compilers find headers and libraries via search paths and helper metadata.

| Mechanism | Description |
| --- | --- |
| `-I`, `-L`, `-l` | Explicit include path, library path, library name |
| `pkg-config` | `.pc` files describe cflags and libs: `pkg-config --cflags --libs opencv4` |
| CMake `find_package` | Locates config files or modules and provides imported targets |
| Package managers (apt, Conan, vcpkg, Nix, Spack) | Fetch and build dependencies in controlled versions |
| ROS `ament_index` / `rosdep` | Resolve ROS and system dependencies |

```bash
g++ main.cpp $(pkg-config --cflags --libs eigen3 opencv4) -o vision_app
```

### Rust and Other Compiled Languages

- **Rust:** `rustc` compiles each **crate** as a unit and emits LLVM IR, then relies on a system or bundled linker. Targets are selected with `--target` (for example `aarch64-unknown-linux-gnu`, `thumbv7em-none-eabihf`), and Cargo drives the build. Rust does not have a stable ABI for its own types, so cross-language boundaries use `extern "C"` and `#[repr(C)]`.
- **Go:** The Go toolchain has its own compiler, assembler, and linker; cross-compilation uses `GOOS`/`GOARCH`. Producing static binaries requires `CGO_ENABLED=0` (cgo needs a C cross-toolchain).
- **Ada, Fortran, and others:** GCC and LLVM front ends share the same back end and linker, enabling mixed-language linking when ABIs agree.
- **Interpreted languages:** Python and MATLAB require native extensions to be compiled against the interpreter's headers and ABI (for example wheels tagged per Python version and platform).

### Diagnosing Common Errors

| Symptom | Likely cause | Investigation and fix |
| --- | --- | --- |
| `undefined reference to 'foo'` | Missing definition or library, wrong link order, mismatched `extern "C"` | `nm` on libraries, check `-l` order, confirm mangling with `nm -C` |
| `multiple definition of 'x'` | Definition in a header or duplicated in two objects | Use `inline`/`extern`, move definition to one `.c`/`.cpp` file |
| `cannot find -lfoo` | Library not on `-L` path or wrong name | Verify `libfoo.so`/`.a` exists and the path is passed |
| `error while loading shared libraries: libfoo.so` | Runtime loader cannot find library | `ldd`, `readelf -d`, fix rpath/`ldconfig`/packaging |
| `version 'GLIBC_2.xx' not found` | Built against newer glibc than the target has | Build against older sysroot, containerize, or link statically |
| `relocation truncated to fit` | Code or data exceeds addressing range | Use a larger code model, reorder sections, review the map file |
| `Illegal instruction` at runtime | Compiled with `-march` newer than the CPU | Use a baseline architecture flag |
| `region 'FLASH' overflowed` | Firmware too large | `-Os`, `--gc-sections`, review map, nano libc, disable features |
| Crash only in release build | Undefined behavior exposed by optimization, or uninitialized data | Use sanitizers and `-O0` vs `-O2` comparison |
| Link error with `std::__cxx11::` symbols | libstdc++ dual-ABI mismatch | Compile everything with the same `_GLIBCXX_USE_CXX11_ABI` setting |
| Duplicate/conflicting static initializers | Static initialization order across translation units | Use function-local statics (construct on first use) |

### Example: End-to-End Build and Inspection

```bash
# 1. Compile two translation units to objects
g++ -std=c++17 -O2 -g -Wall -Wextra -fPIC -MMD -MP -Iinclude -c src/kinematics.cpp -o build/kinematics.o
g++ -std=c++17 -O2 -g -Wall -Wextra -MMD -MP -Iinclude -c src/main.cpp -o build/main.o

# 2. Build a static library from the reusable part
ar rcs build/libkinematics.a build/kinematics.o

# 3. Link the executable against the static library, garbage-collecting unused sections
g++ build/main.o -Lbuild -lkinematics -Wl,--gc-sections -o build/robot_app

# 4. Inspect
file build/robot_app
readelf -d build/robot_app | grep NEEDED
nm -C build/robot_app | grep -i kinematics
size build/robot_app
```

**Output (illustrative)**

```plaintext
build/robot_app: ELF 64-bit LSB pie executable, x86-64, dynamically linked, ...
 0x0000000000000001 (NEEDED)   Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)   Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)   Shared library: [libc.so.6]
0000000000001a40 T robot::forward_kinematics(...)
   text    data     bss     dec     hex filename
  18240     712     528   19480    4c18 build/robot_app
```

Actual output, addresses, and sizes depend on the compiler, flags, and system.

### Robotics-Specific Considerations

**Key Points**

- **ROS 2 workspaces** build many packages with `colcon`, each using CMake and producing shared libraries and executables under `install/`; environment setup scripts (`setup.bash`) set `LD_LIBRARY_PATH` and related variables so the loader can find them. Mixing binaries built against different ROS distributions or RMW implementations causes ABI problems.
- **Real-time control code** should be built with deterministic settings: fixed compiler versions, no `-ffast-math` unless validated, and avoidance of features that introduce dynamic allocation or unbounded latency (exceptions, RTTI, and dynamic loading on the real-time path).
- **Firmware and Linux components** commonly use different toolchains in the same repository (`arm-none-eabi-gcc` for MCUs, `aarch64-linux-gnu-gcc` for the onboard computer), so build orchestration must keep them separate.
- **Vendor SDKs** often ship precompiled static or shared libraries built for specific compilers, ABIs, and floating-point settings; toolchain choice may be dictated by them.
- **Safety-related projects** may require qualified compilers, restricted language subsets (MISRA), and recorded toolchain versions as part of certification evidence.
- **Hardware-in-the-loop and fleet deployment** benefit from build IDs, signed artifacts, and preserved debug symbols to trace field crashes to exact builds.

### Containerized and Hermetic Toolchains

```plaintext
FROM ubuntu:22.04 AS toolchain
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc-aarch64-linux-gnu g++-aarch64-linux-gnu cmake ninja-build ccache && \
    rm -rf /var/lib/apt/lists/*
WORKDIR /src
```

**Key Points**

- Encapsulating the toolchain in a container (or Nix, Bazel toolchains, dev containers) gives every developer and CI runner the same compiler, linker, and sysroot.
- Pin base image digests and package versions; unpinned `apt-get install` can change results between builds.
- Store toolchain files, sysroot definitions, and flags in version control alongside the source.

### Best Practices Checklist

- Understand the pipeline (preprocess, compile, assemble, link, load) and use the intermediate outputs when diagnosing problems.
- Enable strong warnings (`-Wall -Wextra`) and treat them as errors in CI.
- Build with dependency tracking (`-MMD -MP`) through a real build system rather than ad hoc scripts.
- Prefer out-of-source builds, and keep debug symbols for every release build.
- Use `-ffunction-sections -fdata-sections` with `--gc-sections` for size-sensitive targets, and review the linker map file.
- Hide symbols by default and export only the public API; expose a C ABI at long-lived boundaries.
- Match compiler, standard-library, floating-point, and glibc/ABI settings across all binaries that interoperate.
- Use a sysroot or containerized build for cross-compilation, and target the oldest supported runtime.
- Use rpath/runpath, `ldconfig`, or static linking deliberately; avoid depending on `LD_LIBRARY_PATH` in production.
- Run sanitizers and static analysis on host builds; validate optimized builds on target hardware.
- Pin toolchain versions, record them in build metadata, and strive for reproducible builds.
- Measure the effects of LTO, `-O3`, and faster linkers rather than assuming benefits.

**Conclusion**

Compilation and linking convert source code into runnable artifacts through a well-defined pipeline: the preprocessor forms translation units, the compiler produces relocatable object files, the linker resolves symbols, merges sections, and applies relocations, and the loader or flash programmer places the result in memory. Mastery of the surrounding concepts (static and dynamic libraries, symbol visibility and mangling, ABIs, linker scripts, sysroots, target triples, LTO, and debug information) allows engineers to diagnose build failures, fit firmware into constrained memory, cross-compile reliably for robot hardware, and produce reproducible, traceable artifacts. Toolchain behavior, flags, defaults, and file formats differ across GCC, Clang, MSVC, and vendor compilers and change between versions, so confirm details against the documentation of the specific toolchain and target in use.

**Related Topics**

- CMake Toolchain Files, Presets, and Target-Based Design
- Make, Ninja, and Incremental Build Mechanics
- Dependency Management with Conan, vcpkg, Nix, and Spack
- ELF Format, Dynamic Loader Internals, and Symbol Versioning
- Linker Scripts and Bare-Metal Startup Code
- Cross-Compilation Sysroots and Container-Based Toolchains
- Reproducible and Hermetic Builds (Bazel, Nix)
- C++ ABI Stability and the Itanium ABI
- Compiler Caching (ccache, sccache) and Build Performance
- Sanitizers, Static Analysis, and Compiler Hardening Flags