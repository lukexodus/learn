## Compiler Warnings, Hardening Flags, and Sanitizers


### Overview

Three complementary mechanisms help a C or C++ build detect and resist defects before and after deployment:

| Mechanism | When it acts | What it does | Cost |
| --- | --- | --- | --- |
| **Compiler warnings** | Compile time | Static diagnostics for suspicious or undefined constructs | Build noise, occasional false positives |
| **Hardening flags** | Run time (in production binaries) | Make exploitation of memory-safety bugs harder or turn them into clean aborts | Small performance and size overhead |
| **Sanitizers** | Run time (in test and development binaries) | Instrument code to detect bugs precisely (out-of-bounds, use-after-free, data races, undefined behavior) | Large overhead (roughly 2x to 15x slowdown and significant memory growth, depending on the sanitizer) |

These are configured in the build system (CMake, Meson, Bazel, colcon) and belong in **toolchain files, presets, and CI configurations**, so every developer and every release build applies the same policy.

In robotics and automation software, this matters because:

- Control, perception, and driver code is written mostly in C and C++, where out-of-bounds access, use-after-free, integer overflow, uninitialized reads, and data races are the dominant defect classes.
- Bugs often appear only under real-time load, with particular sensor data, or on the target architecture (aarch64, 32-bit ARM), and are hard to reproduce on a bench.
- Robots are networked (fleet management, teleoperation, DDS middleware), so memory-safety defects in message parsing are a security concern as well as a safety concern.
- Functional safety and cybersecurity standards (ISO 26262, IEC 61508, IEC 62443, MISRA C/C++, CERT C/C++, AUTOSAR C++14 guidelines) expect systematic use of static analysis, warning policies, and defensive compiler configuration. [Inference] Compiler warnings and sanitizers are typically one part of a wider evidence set, not a complete substitute for static analysis tools or formal review.

**Key Points**

- **Warnings** find bugs at compile time and are cheap. Enable a broad set and treat them as errors for first-party code in CI.
- **Hardening** flags belong in *release* builds. They target exploit mitigation and fail-safe behavior, not bug finding.
- **Sanitizers** belong in *test* builds (unit tests, simulation, fuzzing). Most cannot be combined with each other, and they are generally not intended for production deployment.
- Flags, defaults, and behavior differ across GCC and Clang versions and across target platforms. Verify against the compiler versions pinned in your CI.

### Where Each Mechanism Fits

```mermaid
flowchart LR
    A[Source code] --> B[Compile with warnings: -Wall -Wextra ...]
    B --> C{Warnings clean?}
    C -- no --> D[Fix or justify suppression]
    C -- yes --> E[Debug/test build with sanitizers]
    E --> F[Unit tests, simulation, fuzzing]
    F --> G{Runtime findings?}
    G -- yes --> D
    G -- no --> H[Release build with hardening flags]
    H --> I[Verify hardening with checksec or readelf]
    I --> J[Deploy to robot]
    J --> K[Crash dumps and telemetry feed back to tests]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" role="img" aria-labelledby="t9">
<title id="t9">Defense Layers Across the Lifecycle (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Defense Layers Across the Lifecycle (svg_diagram)</text>
<rect x="20" y="50" width="200" height="120" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="120" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Compile time</text>
<text x="120" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Warnings</text>
<text x="120" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Static analysis</text>
<text x="120" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">clang-tidy</text>
<rect x="260" y="50" width="200" height="120" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Test time</text>
<text x="360" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">ASan, UBSan, TSan, MSan</text>
<text x="360" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Fuzzing</text>
<text x="360" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Valgrind</text>
<rect x="500" y="50" width="200" height="120" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="600" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Run time (production)</text>
<text x="600" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Stack protector, PIE</text>
<text x="600" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">FORTIFY_SOURCE, RELRO</text>
<text x="600" y="142" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">CFI, shadow stack</text>
<line x1="220" y1="110" x2="260" y2="110" stroke="#111" stroke-width="2" />
<line x1="460" y1="110" x2="500" y2="110" stroke="#111" stroke-width="2" />
<rect x="20" y="195" width="680" height="50" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="360" y="225" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Policy enforced in CMake presets, toolchain files, and CI, not per developer</text>
</svg>

### Compiler Warnings

#### Purpose and Philosophy

Warnings expose code that is legal but likely wrong: uninitialized variables, implicit narrowing, shadowed names, format string mismatches, missing `override`, unreachable code, and questionable comparisons. The goal is a **zero-warning baseline** for first-party code so that any *new* warning is visible and reviewable.

#### Recommended Baseline Flags

| Flag | Effect |
| --- | --- |
| `-Wall` | Common, high-value warnings (despite the name, not all warnings) |
| `-Wextra` | Additional useful warnings (unused parameters, sign comparison, and others) |
| `-Wpedantic` | Diagnostics required by the ISO standard, flags non-standard extensions |
| `-Wshadow` | Variable shadows another declaration |
| `-Wconversion` | Implicit conversions that may change a value (noisy, but valuable for numeric control code) |
| `-Wsign-conversion` | Signed/unsigned implicit conversions |
| `-Wold-style-cast` (C++) | C-style casts |
| `-Wnon-virtual-dtor` (C++) | Polymorphic class with non-virtual destructor |
| `-Woverloaded-virtual` (C++) | Hiding of virtual functions |
| `-Wcast-align` | Pointer casts that increase alignment requirements |
| `-Wnull-dereference` | Possible null pointer dereference (relies on optimization and may produce false positives) |
| `-Wdouble-promotion` | `float` implicitly promoted to `double` (relevant on FPUs without double support) |
| `-Wformat=2` | Stricter `printf`-family format checking |
| `-Wformat-security` | Format string vulnerabilities such as `printf(user_input)` |
| `-Wundef` | Undefined identifier in `#if` |
| `-Wswitch-enum`, `-Wimplicit-fallthrough` | Missing enum cases, unintended fallthrough |
| `-Wmissing-declarations` | Global functions without a prior declaration |
| `-Wuseless-cast` (GCC) | Redundant casts |
| `-Wduplicated-cond`, `-Wduplicated-branches`, `-Wlogical-op` (GCC) | Suspicious logic |
| `-Werror=date-time` | Fail on `__DATE__`/`__TIME__` (supports reproducible builds) |
| `-Werror` | Treat all enabled warnings as errors |

Clang additionally offers `-Weverything`, which enables every diagnostic including some that conflict or are deliberately noisy. It is useful as an **exploration** tool (selectively disable groups with `-Wno-...`), not as a stable CI baseline, because new compiler versions add new warnings.

#### Warning Policy Design

| Policy | Description |
| --- | --- |
| **First-party strict, third-party quiet** | Apply `-Werror` to your code. Include third-party headers as *system* headers so their warnings are suppressed |
| **Errors in CI, warnings locally** | Developers see warnings without blocking iteration, CI fails on any warning |
| **Selective promotion** | Promote the most dangerous warnings to errors everywhere: `-Werror=return-type`, `-Werror=format-security`, `-Werror=uninitialized`, `-Werror=implicit-function-declaration` |
| **Ratchet** | If legacy code has thousands of warnings, record the count and fail the build only if it increases |
| **Explicit suppression** | Suppress locally with a comment stating the reason, never globally |

#### Suppressing Third-Party Warnings

```cmake
# Mark dependency includes as SYSTEM so their warnings are not reported
target_include_directories(controller SYSTEM PRIVATE ${EIGEN3_INCLUDE_DIR})

# Imported targets: SYSTEM propagates when declared through target properties
set_target_properties(Eigen3::Eigen PROPERTIES
    INTERFACE_SYSTEM_INCLUDE_DIRECTORIES
    $<TARGET_PROPERTY:Eigen3::Eigen,INTERFACE_INCLUDE_DIRECTORIES>)
```

Local suppression in source code:

```cpp
#if defined(__GNUC__) || defined(__clang__)
#  pragma GCC diagnostic push
#  pragma GCC diagnostic ignored "-Wconversion"   // reason: vendor API takes int, range checked above
#endif
    vendor_set_pwm(static_cast<int>(duty));
#if defined(__GNUC__) || defined(__clang__)
#  pragma GCC diagnostic pop
#endif
```

#### CMake: A Reusable Warnings Interface Target

```cmake
# cmake/Warnings.cmake
add_library(project_warnings INTERFACE)

if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
  target_compile_options(project_warnings INTERFACE
    -Wall -Wextra -Wpedantic
    -Wshadow -Wconversion -Wsign-conversion
    -Wnon-virtual-dtor -Woverloaded-virtual
    -Wcast-align -Wformat=2 -Wundef
    -Wimplicit-fallthrough
    -Werror=return-type -Werror=format-security
    -Werror=date-time)

  if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
    target_compile_options(project_warnings INTERFACE
      -Wduplicated-cond -Wlogical-op -Wnull-dereference)
  endif()

  option(WARNINGS_AS_ERRORS "Treat warnings as errors" OFF)
  if(WARNINGS_AS_ERRORS)
    target_compile_options(project_warnings INTERFACE -Werror)
  endif()
elseif(MSVC)
  target_compile_options(project_warnings INTERFACE /W4 /permissive-)
endif()
```

```cmake
add_library(pid src/pid.cpp)
target_link_libraries(pid PRIVATE project_warnings)   # PRIVATE keeps flags off consumers
```

CI enables the option: `cmake -DWARNINGS_AS_ERRORS=ON`. Applying warnings with `PRIVATE` visibility prevents them from leaking to downstream consumers of the library.

**ROS 2 note**: `ament_cmake` packages typically add `-Wall -Wextra -Wpedantic` in their `CMakeLists.txt`. With colcon, pass extra flags via `--cmake-args -DCMAKE_CXX_FLAGS="-Wconversion"`, or use the `ament_cmake_auto` patterns where the package sets its own warning options.

#### Meson

```meson
project('robot_motion', 'cpp',
  default_options: [
    'warning_level=3',     # -Wall -Wextra -Wpedantic
    'werror=true',         # enable in CI only via -Dwerror=true
    'cpp_std=c++17',
  ])
add_project_arguments(
  cxx.get_supported_arguments('-Wshadow', '-Wconversion', '-Wformat=2'),
  language: 'cpp')
```

`get_supported_arguments()` filters out flags the current compiler does not know, which keeps the build portable across compiler versions.

#### Bazel

```text
# .bazelrc
build --copt=-Wall --copt=-Wextra --copt=-Wpedantic
build --copt=-Wshadow --copt=-Wconversion
build:ci --copt=-Werror
# Third-party code: use a per-package feature or `--per_file_copt` to relax
build --per_file_copt=external/.*@-w
```

`--per_file_copt` applies flags to files matching a regex, which here silences warnings in external repositories.

#### Interpreting and Fixing Common Warnings

| Warning | Meaning | Typical fix |
| --- | --- | --- |
| `-Wmaybe-uninitialized` | A path reads a variable before assignment | Initialize at declaration, restructure control flow |
| `-Wsign-compare` | Signed and unsigned comparison, may misbehave for negative values | Use consistent types, `std::size_t` for sizes, explicit casts after range checks |
| `-Wconversion` (double to float, int to short) | Possible loss of range or precision | Use appropriately sized types, `static_cast` after validation, or `std::clamp` |
| `-Wshadow` | Inner variable hides outer one | Rename |
| `-Wunused-parameter` | Unused function parameter | Omit the name or use `[[maybe_unused]]` |
| `-Wformat-security` | `printf` with non-literal format string | `printf("%s", s)` |
| `-Wreturn-type` | Non-void function may not return | Add return on all paths (undefined behavior otherwise) |
| `-Wstrict-aliasing` | Type-punning may violate aliasing rules | Use `memcpy` or `std::bit_cast` (C++20) |
| `-Wdeprecated-declarations` | Use of deprecated API | Migrate to the replacement |

**Example**: a warning that catches a real control-loop bug

```cpp
double integral = 0.0;
int last_error;                      // uninitialized
void update(double error, double dt) {
    integral += error * dt;
    double derivative = (error - last_error) / dt;   // -Wmaybe-uninitialized, plus implicit int conversion
    last_error = error;                              // -Wconversion: double to int truncation
}
```

`-Wall -Wextra -Wconversion` reports the uninitialized read and both narrowing conversions. The corrected version declares `double last_error = 0.0;`.

### Static Analysis Alongside Warnings

Compiler warnings are limited by compile-time cost. Dedicated analyzers complement them:

| Tool | Notes |
| --- | --- |
| **clang-tidy** | Checks for bug-prone patterns, CERT and C++ Core Guidelines rules, modernization. Uses `compile_commands.json` |
| **Clang Static Analyzer** (`scan-build`, `--analyze`) | Path-sensitive analysis (null dereference, leaks, use-after-free) |
| **GCC `-fanalyzer`** | Static analysis in GCC (more mature for C than for C++) [version-dependent] |
| **cppcheck** | Lightweight standalone analyzer |
| **Commercial tools** (Coverity, PVS-Studio, Polyspace, Klocwork, Helix QAC) | Often used for MISRA and safety-certification evidence |

```bash
cmake -S . -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
run-clang-tidy -p build -checks='-*,bugprone-*,cert-*,clang-analyzer-*,cppcoreguidelines-*'
```

Static analyzers produce false positives and false negatives. Use a baseline and track suppressions.

### Hardening Flags

Hardening does not remove bugs. It raises the cost of exploiting them, or converts silent memory corruption into an immediate, diagnosable abort. Apply it to **release** binaries, since the overhead is usually small.

#### Core Flags (GCC and Clang, Linux)

| Flag | Mechanism | Notes |
| --- | --- | --- |
| `-fstack-protector-strong` | Inserts stack canaries in functions with local arrays or address-taken locals. Detects some stack buffer overflows before return | `-fstack-protector-all` covers every function at higher cost. `-fstack-protector-strong` is a common default in distributions |
| `-D_FORTIFY_SOURCE=2` (or `=3`) | Replaces some libc calls (`memcpy`, `strcpy`, `sprintf`) with bounds-checked variants when object sizes are known | **Requires optimization** (`-O1` or higher). `=3` (GCC 12+, glibc 2.33+) improves coverage for dynamically sized objects [version-dependent] |
| `-fPIE -pie` | Position-independent executable, enables ASLR for the main binary | Use `-fPIC` for shared libraries. On some 32-bit targets PIE has a larger cost |
| `-Wl,-z,relro` | Marks relocation sections read-only after load (partial RELRO) |  |
| `-Wl,-z,now` | Bind all symbols at load, so the GOT can be fully read-only (full RELRO) | Increases startup time slightly |
| `-Wl,-z,noexecstack` | Non-executable stack | Default on modern toolchains, still worth stating |
| `-Wl,-z,separate-code` | Separate code and data segments | Reduces gadget availability [version-dependent] |
| `-fstack-clash-protection` | Probes stack pages when allocating large frames | Mitigates stack clash attacks |
| `-fcf-protection=full` | Intel CET: indirect branch tracking and shadow stack support (x86) | x86-only. Requires CPU and OS support to be effective |
| `-mbranch-protection=standard` | Arm PAC and BTI (aarch64) | Effective only on hardware and kernels supporting them [version-dependent] |
| `-ftrivial-auto-var-init=zero` | Zero-initialize automatic variables that lack initializers | GCC 12+, Clang 8+ (some versions require `-enable-trivial-auto-var-init-zero-knowing-it-will-be-removed-from-clang` for `zero`) [version-dependent]. Hides bugs rather than fixing them, so keep warnings on |
| `-fno-strict-overflow` / `-fwrapv` | Defines signed overflow as wrapping | Removes undefined behavior at a possible optimization cost. Prefer fixing overflow with checked arithmetic |
| `-fno-delete-null-pointer-checks` | Prevents the compiler from removing null checks based on undefined-behavior assumptions | Relevant for kernel and low-level code |
| `-fvisibility=hidden` | Hide symbols by default | Reduces attack surface and improves link time |
| `-Wl,--as-needed`, `-Wl,--gc-sections` | Drop unused libraries and sections | Smaller attack surface |
| `-Wl,--build-id` | Emit a build ID | Symbolication of crash dumps |

#### C++ Library Hardening

| Mechanism | Description |
| --- | --- |
| `-D_GLIBCXX_ASSERTIONS` | libstdc++ assertions: bounds checks on `std::vector::operator[]`, `std::array`, `std::string`, and others. Low overhead |
| `-D_GLIBCXX_DEBUG` | Full debug mode: checked iterators and containers. High overhead and **changes ABI**, so all code and dependencies must use it consistently |
| libc++ hardening modes | `-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST` (or `EXTENSIVE`, `DEBUG`) in recent libc++ [version-dependent] |
| `std::span`, `.at()`, and contract-style checks in application code | Language-level bounds checking where measurable overhead is acceptable |

`_GLIBCXX_ASSERTIONS` and libc++ hardening modes are attractive for production because they convert out-of-bounds container access into a deterministic abort rather than memory corruption.

#### Control-Flow Integrity and Related Compiler Features

| Feature | Compiler support | Notes |
| --- | --- | --- |
| **CFI** (`-fsanitize=cfi`) | Clang, requires `-flto` and `-fvisibility=hidden` | Checks indirect calls and virtual calls against type information. Best-suited to whole-program builds, less to mixed shared libraries |
| **SafeStack** (`-fsanitize=safe-stack`) | Clang | Separates unsafe stack objects onto a second stack |
| **Shadow call stack** (`-fsanitize=shadow-call-stack`) | Clang, aarch64 | Protects return addresses. Requires platform support [version-dependent] |
| **Intel CET / Arm PAC+BTI** | GCC, Clang | Hardware-assisted return address and branch target protection |

Availability differs across compilers, OS, and libc. Embedded RTOS targets may support only a subset.

#### Bare-Metal and Embedded Considerations

Many hardening features assume an OS (ASLR, PIE, RELRO, stack canaries needing a `__stack_chk_guard` and `__stack_chk_fail`). On Cortex-M and similar targets:

- `-fstack-protector-strong` requires you to provide `__stack_chk_guard` (ideally randomized at boot from a hardware RNG) and `__stack_chk_fail` (handler that safely stops the actuators and resets).
- Use the **Memory Protection Unit (MPU)** to enforce non-executable data, guard regions at stack ends, and task isolation. This is often more valuable than compiler flags.
- Use `-Wstack-usage=<bytes>` and `-fstack-usage` (GCC) to bound stack consumption, and `-Wframe-larger-than=<bytes>` to catch large frames.
- Prefer `-fno-exceptions -fno-rtti` where required by coding standards, `-ffunction-sections -fdata-sections -Wl,--gc-sections` for size.
- Ensure a **fail-safe state** in fault handlers (HardFault, abort, `std::terminate`): drive outputs to a safe state before halting or resetting. A hardening abort is only useful if the system reacts safely.

#### CMake Hardening Interface Target

```cmake
# cmake/Hardening.cmake
add_library(project_hardening INTERFACE)

if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang" AND NOT CMAKE_SYSTEM_NAME STREQUAL "Generic")
  target_compile_options(project_hardening INTERFACE
    -fstack-protector-strong
    -fstack-clash-protection
    -fPIE
    $<$<CONFIG:Release,RelWithDebInfo>:-D_FORTIFY_SOURCE=2>   # requires -O1 or higher
    -D_GLIBCXX_ASSERTIONS)

  target_link_options(project_hardening INTERFACE
    -pie
    -Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack)

  if(CMAKE_SYSTEM_PROCESSOR MATCHES "x86_64|AMD64")
    target_compile_options(project_hardening INTERFACE -fcf-protection=full)
  elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "aarch64|arm64")
    target_compile_options(project_hardening INTERFACE -mbranch-protection=standard)
  endif()
endif()
```

```cmake
target_link_libraries(controller PRIVATE project_hardening)
```

Because `-fPIE` and `-pie` must be consistent, also consider `set(CMAKE_POSITION_INDEPENDENT_CODE ON)` for libraries.

#### Verification of Hardening

Never assume flags reached the binary. Verify:

```bash
# checksec (from the checksec project or pwntools' checksec)
checksec --file=build/controller

# Manual checks with binutils
readelf -h build/controller | grep Type            # DYN indicates PIE
readelf -lW build/controller | grep -E 'GNU_RELRO|GNU_STACK'
readelf -d  build/controller | grep -E 'BIND_NOW|FLAGS'
readelf -s  build/controller | grep -E '__stack_chk_fail|__.*_chk'   # canary and fortify symbols
```

**Output** (abbreviated, illustrative)

```text
RELRO           STACK CANARY      NX            PIE             FORTIFY
Full RELRO      Canary found      NX enabled    PIE enabled     Yes
```

Add a CI step that runs these checks and fails when a required property is missing. This catches cases where a custom toolchain file or a vendor SDK drops flags.

#### Performance and Real-Time Considerations

| Feature | Typical overhead | Real-time impact |
| --- | --- | --- |
| Stack protector (strong) | Low single-digit percent [Inference] | Small, mostly deterministic |
| `_FORTIFY_SOURCE` | Very small | Negligible |
| PIE | Small on x86-64 and aarch64, larger on some 32-bit targets | Slightly higher startup and code size |
| Full RELRO (`-z now`) | Startup time only | Increases load time, no steady-state cost |
| `_GLIBCXX_ASSERTIONS` | Small, depends on container-heavy code | Adds branches in hot loops |
| CFI | Moderate, workload-dependent | Needs LTO |
| Trivial auto-var-init | Small, sometimes measurable in hot paths | Can be tuned |

Measure on the target hardware with the actual control loop, using worst-case execution time (WCET) or latency histograms, since averages can hide jitter. Hardening effects on **jitter** matter as much as on throughput for hard real-time loops.

### Sanitizers

Sanitizers instrument the program at compile time and link a runtime library that detects defects during execution, reporting a precise diagnosis with stack traces. They are **test-time** tools.

#### Overview of Sanitizers

| Sanitizer | Flag | Detects | Typical overhead | Compilers |
| --- | --- | --- | --- | --- |
| **AddressSanitizer (ASan)** | `-fsanitize=address` | Heap, stack, and global buffer overflows, use-after-free, use-after-return (optional), double free, leaks (via LeakSanitizer) | Roughly 2x CPU, 2x to 3x memory [Inference: workload-dependent] | GCC, Clang |
| **LeakSanitizer (LSan)** | `-fsanitize=leak` (included in ASan on Linux) | Memory leaks at exit | Low | GCC, Clang |
| **UndefinedBehaviorSanitizer (UBSan)** | `-fsanitize=undefined` | Signed integer overflow, shifts, null dereference, misaligned access, invalid enum or bool values, out-of-bounds in arrays with known size, and more | Low to moderate | GCC, Clang |
| **ThreadSanitizer (TSan)** | `-fsanitize=thread` | Data races, some lock-order problems | Roughly 5x to 15x CPU, 5x to 10x memory [Inference: workload-dependent] | GCC, Clang |
| **MemorySanitizer (MSan)** | `-fsanitize=memory` | Reads of uninitialized memory | Roughly 3x | **Clang only**. Requires all code, including libc++ and dependencies, to be instrumented |
| **HWAddress Sanitizer (HWASan)** | `-fsanitize=hwaddress` | Memory errors using hardware pointer tagging (aarch64 top-byte ignore) | Lower memory overhead than ASan | Clang, aarch64 (Android and Linux) [version-dependent] |
| **Integer sanitizers** (`-fsanitize=integer`, and subsets like `unsigned-integer-overflow`) | Clang | Unsigned overflow and implicit truncation, which are not undefined behavior but often bugs | Low | Clang |
| **Control-Flow Integrity** | `-fsanitize=cfi` | Invalid indirect calls and virtual casts | Low to moderate | Clang with LTO |
| **Scudo hardened allocator** | link with `-fsanitize=scudo` (or use `libscudo`) | Heap hardening at low cost, viable for production-like use | Low | Clang runtime, also used by Android [version-dependent] |

**Compatibility rules**

- **ASan and TSan cannot be combined** (both need to control memory layout). MSan cannot be combined with ASan or TSan. UBSan can be combined with ASan, TSan, or MSan.
- Use **separate build directories** and CI jobs per sanitizer: `build-asan`, `build-tsan`, `build-msan`.
- All translation units and static libraries linked into a sanitized executable should use the same sanitizer flags. Mixed instrumentation can produce false negatives, and for MSan, false positives.

#### Basic Usage

```bash
# ASan + UBSan (most common combination)
export CFLAGS="-g -O1 -fno-omit-frame-pointer -fsanitize=address,undefined -fno-sanitize-recover=undefined"
export CXXFLAGS="$CFLAGS"
export LDFLAGS="-fsanitize=address,undefined"

cmake -S . -B build-asan -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo \
      -DCMAKE_C_FLAGS="$CFLAGS" -DCMAKE_CXX_FLAGS="$CXXFLAGS" \
      -DCMAKE_EXE_LINKER_FLAGS="$LDFLAGS" \
      -DCMAKE_SHARED_LINKER_FLAGS="$LDFLAGS"
cmake --build build-asan

ASAN_OPTIONS=detect_leaks=1:strict_string_checks=1:detect_stack_use_after_return=1:abort_on_error=1 \
UBSAN_OPTIONS=print_stacktrace=1:halt_on_error=1 \
ctest --test-dir build-asan --output-on-failure
```

Key flags:

- `-fno-omit-frame-pointer` produces better stack traces.
- `-g` provides file and line numbers. Point `ASAN_SYMBOLIZER_PATH` at `llvm-symbolizer` if symbols are not resolved.
- `-fno-sanitize-recover=undefined` (GCC and Clang) makes UBSan failures abort instead of continuing, so tests fail visibly.
- `-O1` is a common compromise between speed and clarity of reports.

#### Example: Detecting Bugs

```cpp
// Heap buffer overflow, caught by ASan
double* gains = new double[6];
for (int i = 0; i <= 6; ++i) gains[i] = 1.0;     // writes gains[6]
delete[] gains;

// Signed overflow, caught by UBSan
int32_t ticks = INT32_MAX;
ticks += 1;                                       // undefined behavior

// Data race, caught by TSan
int shared_setpoint = 0;                          // written by planner thread, read by control thread without synchronization
```

**Output** (abbreviated, illustrative)

```text
==12345==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x604000000068
WRITE of size 8 at 0x604000000068 thread T0
    #0 0x55d... in fill_gains(...) src/gains.cpp:14
    #1 0x55d... in main src/main.cpp:31
0x604000000068 is located 0 bytes after 48-byte region [0x604000000038,0x604000000068)

src/odometry.cpp:22:11: runtime error: signed integer overflow: 2147483647 + 1 cannot be represented in type 'int'

WARNING: ThreadSanitizer: data race (pid=12345)
  Write of size 4 at 0x... by thread T2:
  Previous read of size 4 at 0x... by thread T1:
```

#### Sanitizers by Build System

**CMake option-based approach** (keeps sanitizer choice explicit and mutually exclusive):

```cmake
# cmake/Sanitizers.cmake
set(SANITIZER "" CACHE STRING "One of: address, thread, memory, undefined, address+undefined")

if(SANITIZER)
  if(NOT CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    message(FATAL_ERROR "Sanitizers require GCC or Clang")
  endif()
  string(REPLACE "+" "," SAN_LIST "${SANITIZER}")
  add_compile_options(-fsanitize=${SAN_LIST} -fno-omit-frame-pointer -fno-sanitize-recover=all)
  add_link_options(-fsanitize=${SAN_LIST})
  if(SANITIZER MATCHES "memory" AND NOT CMAKE_CXX_COMPILER_ID MATCHES "Clang")
    message(FATAL_ERROR "MemorySanitizer requires Clang")
  endif()
endif()
```

```bash
cmake -S . -B build-tsan -DSANITIZER=thread -DCMAKE_BUILD_TYPE=RelWithDebInfo
```

**Meson**: `-Db_sanitize=address,undefined -Db_lundef=false`. `b_lundef=false` is needed because Meson otherwise passes `-Wl,--no-undefined`, which conflicts with sanitizer runtimes for shared libraries.

**Bazel**:

```text
build:asan --strip=never
build:asan --copt=-fsanitize=address --copt=-fsanitize=undefined
build:asan --copt=-O1 --copt=-g --copt=-fno-omit-frame-pointer
build:asan --linkopt=-fsanitize=address --linkopt=-fsanitize=undefined
build:tsan --copt=-fsanitize=thread --linkopt=-fsanitize=thread --copt=-O1 --copt=-g
```

Run with `bazel test --config=asan //...`. Bazel's cache separates configurations by flags.

**colcon / ROS 2**:

```bash
colcon build --build-base build_asan --install-base install_asan \
  --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo \
    -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer" \
    -DCMAKE_C_FLAGS="-fsanitize=address,undefined -fno-omit-frame-pointer" \
    -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=address,undefined" \
    -DCMAKE_SHARED_LINKER_FLAGS="-fsanitize=address,undefined"
colcon test --build-base build_asan --install-base install_asan
```

Separate `--build-base` and `--install-base` keep sanitizer builds apart from normal ones. Uninstrumented ROS 2 binary packages from the underlay are still usable but limit detection inside them. Some middleware or vendor libraries may report false positives or interfere with ASan's allocator, so be prepared to write suppressions.

#### Runtime Options and Suppressions

| Variable | Purpose |
| --- | --- |
| `ASAN_OPTIONS` | e.g. `detect_leaks=1`, `abort_on_error=1`, `detect_stack_use_after_return=1`, `check_initialization_order=1`, `log_path=/tmp/asan` |
| `UBSAN_OPTIONS` | e.g. `print_stacktrace=1`, `halt_on_error=1`, `suppressions=ubsan.supp` |
| `TSAN_OPTIONS` | e.g. `halt_on_error=1`, `second_deadlock_stack=1`, `suppressions=tsan.supp`, `history_size=7` |
| `LSAN_OPTIONS` | e.g. `suppressions=lsan.supp`, `report_objects=1` |
| `MSAN_OPTIONS` | e.g. `poison_in_dtor=1` |
| `ASAN_SYMBOLIZER_PATH` | Path to `llvm-symbolizer` |

```text
# lsan.supp: suppress a known third-party leak (document the reason and an upstream issue)
leak:libvendor_camera.so
```

Suppressions should be narrow, reviewed, and tracked, because they can hide real bugs.

#### Sanitizers in Robotics-Specific Situations

- **Real-time threads**: sanitizer overhead breaks timing budgets, so run control loops with relaxed deadlines in test mode or use a simulated clock. Do not use sanitized binaries for timing validation.
- **Realtime-safety checks**: tools such as RealtimeSanitizer (`-fsanitize=realtime` in newer Clang releases, RTSan) detect calls to non-real-time-safe functions (allocation, locking, I/O) inside functions annotated `[[clang::nonblocking]]` [Unverified: check availability in your Clang version]. This targets a robotics-critical defect class.
- **TSan and lock-free code**: TSan understands C++11 atomics but not all custom synchronization or memory-mapped hardware buffers, so annotate or suppress carefully.
- **DDS and middleware**: TSan and ASan can report issues inside middleware libraries. Triage whether they are in your code or third-party code before suppressing.
- **Hardware access**: code that maps device memory (`mmap` of `/dev/mem`, DMA buffers) may need to be excluded from instrumentation with `__attribute__((no_sanitize("address")))`.
- **Simulation-in-the-loop**: run whole-system simulation tests under ASan and UBSan nightly, because integration paths expose bugs that unit tests miss.
- **Embedded targets**: full sanitizer runtimes usually need an OS and lots of RAM. Alternatives are running the same logic on the host (hardware abstraction layer with a simulated backend), QEMU-based system emulation with sanitizers in Linux-class targets, and **UBSan minimal runtime** (`-fsanitize=undefined -fsanitize-minimal-runtime`, Clang) or trap mode (`-fsanitize-trap=undefined`) for constrained targets [version-dependent].

```bash
# Minimal-footprint UBSan for resource-constrained builds
clang --target=aarch64-linux-gnu -fsanitize=undefined -fsanitize-minimal-runtime -fno-sanitize-recover=undefined ...
```

#### Valgrind and Alternatives

| Tool | Notes |
| --- | --- |
| **Valgrind (Memcheck)** | No recompilation needed, catches memory errors and uninitialized reads, 10x to 50x slowdown. Useful for third-party binaries. Limited support for some architectures and for very new instructions |
| **Helgrind / DRD** | Thread error detectors |
| **`MALLOC_CHECK_`, `MALLOC_PERTURB_`, `libc` malloc hooks** | Cheap heap corruption detection in glibc [version-dependent] |
| **Electric Fence, GWP-ASan** | Guard-page and sampling allocators. GWP-ASan can run in production at very low overhead, detecting a sample of heap errors |
| **rr** | Record-and-replay debugger on x86-64 Linux, useful for reproducing sanitizer findings and races |

#### Fuzzing With Sanitizers

Coverage-guided fuzzers (libFuzzer, AFL++, Honggfuzz) combined with ASan and UBSan systematically find parsing and state-machine bugs, which is valuable for message deserializers, protocol stacks (CAN, Modbus, EtherCAT, MQTT), configuration parsers, and image or point-cloud decoders.

```cpp
// fuzz/parse_frame_fuzz.cpp
#include <cstdint>
#include <cstddef>
#include "protocol/frame.hpp"

extern "C" int LLVMFuzzerTestOneInput(const uint8_t* data, size_t size) {
    robot::parse_frame(data, size);   // must not crash, leak, or invoke UB on any input
    return 0;
}
```

```bash
clang++ -g -O1 -fsanitize=fuzzer,address,undefined fuzz/parse_frame_fuzz.cpp \
        src/frame.cpp -Iinclude -o parse_frame_fuzz
./parse_frame_fuzz corpus/ -max_total_time=600
```

Keep a corpus and crash reproducers in the repository as regression tests.

### Combined Build Configurations

```mermaid
flowchart TD
    S[Same source tree] --> D[dev: -O0 -g, warnings on]
    S --> T1[test-asan-ubsan: ASan+UBSan]
    S --> T2[test-tsan: ThreadSanitizer]
    S --> T3[test-msan: Clang only, instrumented deps]
    S --> T4[fuzz: libFuzzer + ASan + UBSan]
    S --> R[release: -O2, hardening, no sanitizers]
    R --> V[checksec verification]
    R --> P[Package and sign]
```

**CMake presets** make each configuration a named, reproducible choice:

```json
{
  "version": 3,
  "configurePresets": [
    {
      "name": "dev",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/build/dev",
      "cacheVariables": { "CMAKE_BUILD_TYPE": "Debug", "WARNINGS_AS_ERRORS": "OFF",
                          "CMAKE_EXPORT_COMPILE_COMMANDS": "ON" }
    },
    {
      "name": "asan",
      "inherits": "dev",
      "binaryDir": "${sourceDir}/build/asan",
      "cacheVariables": { "CMAKE_BUILD_TYPE": "RelWithDebInfo", "SANITIZER": "address+undefined",
                          "WARNINGS_AS_ERRORS": "ON" }
    },
    {
      "name": "tsan",
      "inherits": "dev",
      "binaryDir": "${sourceDir}/build/tsan",
      "cacheVariables": { "CMAKE_BUILD_TYPE": "RelWithDebInfo", "SANITIZER": "thread" }
    },
    {
      "name": "release-hardened",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/build/release",
      "cacheVariables": { "CMAKE_BUILD_TYPE": "Release", "WARNINGS_AS_ERRORS": "ON",
                          "ENABLE_HARDENING": "ON" }
    }
  ]
}
```

```bash
cmake --preset asan && cmake --build --preset asan && ctest --preset asan
```

(Build and test presets are defined analogously.)

**Key Points**

- Sanitizer and release-hardened builds are **different binaries**. Passing sanitizer tests does not verify the hardened release, so run a smoke test on the release artifact as well.
- Do not ship sanitizer builds to production robots. ASan increases attack surface in some contexts (it maps large shadow memory, and runtime options are read from environment variables) and adds overhead, and TSan and MSan are not designed for deployment.

### CI Pipeline Design

| Job | Configuration | Frequency |
| --- | --- | --- |
| **Build + warnings** | GCC and Clang, `-Wall -Wextra ... -Werror` | Every commit |
| **Static analysis** | clang-tidy, cppcheck, `-fanalyzer` (optional) | Every commit or pull request (incremental), full nightly |
| **ASan + UBSan tests** | Unit and integration tests | Every commit |
| **TSan tests** | Concurrency-heavy tests | Every commit or nightly |
| **MSan tests** | Clang with instrumented libc++ and deps | Nightly (costly to maintain) |
| **Fuzzing** | libFuzzer or AFL++ with corpus | Short run per PR, long runs continuously |
| **Release hardened build** | Hardening flags, `checksec` gate | Every release candidate |
| **Cross-compiled build** | aarch64 and armhf with warnings and hardening | Every commit |
| **Simulation regression** | Full stack under ASan/UBSan | Nightly |

Practices:

- Use a **matrix** across compilers (GCC and Clang) and versions, since each finds different warnings.
- Keep sanitizer failures **blocking**, and suppressions in version control with justifications.
- Store sanitizer logs (`log_path`) and crash reproducers as CI artifacts.
- Pin compiler and sanitizer runtime versions (via container image digest) so new compiler releases do not break CI unexpectedly, and update deliberately.
- Cache compiles (ccache or sccache) with configurations kept separate, since flags differ per job.

### Interaction With Other Build Concerns

| Concern | Interaction |
| --- | --- |
| **Reproducible builds** | Warnings such as `-Werror=date-time` help. Sanitizer and hardening flags are part of the cache key and must be identical across builders. Stack protector canary values are randomized at run time, not build time, so they do not affect reproducibility |
| **Build caching** | Different flag sets produce different cache keys, so partition caches per configuration |
| **Cross-compilation** | Sanitizer runtimes must exist for the target (in the sysroot or toolchain). Hardening flags depend on the target ISA and libc (musl and glibc differ, for example in `_FORTIFY_SOURCE` support) |
| **Dependency management** | Third-party libraries may need to be rebuilt with matching flags (MSan needs instrumented dependencies, CFI needs LTO, `_GLIBCXX_DEBUG` changes ABI) |
| **Package managers** | Conan profiles and vcpkg triplets can encode sanitizer or hardening flags so dependencies match |
| **Debugging** | Optimization and prefix maps affect debugger experience. Keep symbols in separate debug files for production |

### Best Practices for Robotics and Automation Projects

- **Define three named configurations** (development, sanitizer-test, hardened-release) in presets or toolchain files, and apply them consistently across host, simulator, and target builds.
- **Adopt a zero-warning policy for first-party code** with `-Werror` in CI, third-party headers marked as system headers, and every suppression documented.
- **Enable numeric-safety warnings** (`-Wconversion`, `-Wfloat-equal`, `-Wdouble-promotion`) in control and estimation code, where silent narrowing or comparison of floating-point values causes subtle behavior errors.
- **Run ASan and UBSan on every commit and TSan on concurrency-heavy modules.** Add fuzzing for every external input parser.
- **Harden release binaries** and verify the result (`checksec`, `readelf`) in CI so hardening cannot silently disappear.
- **Design fail-safe reaction** to hardening aborts and assertion failures: a watchdog, safe-state transition for actuators, and persisted crash information (core dump, minidump) with build IDs for symbolication.
- **Do not use sanitizer builds for timing or performance validation**, and do not rely on hardened builds alone for real-time analysis. Measure WCET and jitter on the final release configuration.
- **Track and burn down suppressions**, and re-evaluate them when dependencies are upgraded.
- **Keep compiler versions current but pinned**, since newer versions add diagnostics and mitigations. Upgrade in a dedicated change and fix new warnings promptly.
- **Prefer eliminating undefined behavior over relying on flags** like `-fwrapv` or `-ftrivial-auto-var-init`, which mask defects. Use them as a safety net, not a fix.
- **Use safer language features**: `std::span`, `std::array`, `std::string_view`, RAII, smart pointers, `gsl::not_null`-style types, checked arithmetic helpers (`__builtin_add_overflow`), and avoid raw pointer arithmetic in new code.
- **Document safety-standard mapping** (for instance, which warning set and analyzers support MISRA or CERT compliance claims) in the project's software safety plan. [Inference] Certification bodies may need tool qualification evidence for analyzers used as verification credit.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Sanitizer reports nothing but bugs exist | Code not instrumented, libraries uninstrumented, optimization removed the access | Instrument all first-party code, use `-O1 -g`, check that flags reached every target (`compile_commands.json`) |
| `undefined reference to __asan_*` or `__ubsan_*` at link | Sanitizer flag given at compile but not at link | Add `-fsanitize=...` to linker flags (`CMAKE_EXE_LINKER_FLAGS`, `add_link_options`) |
| ASan and TSan flags combined | Incompatible runtimes | Use separate builds |
| MSan floods false positives | Dependencies (libc++, libstdc++) not instrumented | Build an MSan-instrumented libc++ and dependencies, or limit MSan to a self-contained module |
| ASan fails to start with "ASan runtime does not come first" | Library ordering, `LD_PRELOAD` interactions | Link the ASan runtime first, or use `verify_asan_link_order=0` cautiously |
| Shared libraries fail to link with sanitizers (Meson) | `-Wl,--no-undefined` | `-Db_lundef=false` |
| Program is extremely slow or exhausts memory under sanitizer | Expected overhead, large allocations | Reduce test data size, use `quarantine_size_mb`, run on a larger CI machine |
| False-positive data race in TSan | Custom synchronization, atomics via inline asm, or uninstrumented libraries | Annotate with `__tsan_acquire`/`__tsan_release`, use `std::atomic`, add narrow suppressions |
| `_FORTIFY_SOURCE` has no effect | Compiled without optimization, or macro redefined | Use `-O2`, avoid `-U_FORTIFY_SOURCE` overrides (some distributions predefine it, causing redefinition warnings) |
| `-fstack-protector` link error on bare metal | `__stack_chk_guard` and `__stack_chk_fail` undefined | Provide them, seeded from a hardware RNG at boot |
| Binary not PIE despite `-fPIE` | Missing `-pie` at link time, or toolchain default overrides | Add `-pie`, verify with `readelf -h` (type DYN) and `checksec` |
| Warning flood after compiler upgrade | New diagnostics | Fix in a dedicated change, or pin the compiler and upgrade deliberately |
| `-Werror` breaks builds with third-party code | Third-party warnings promoted to errors | Mark as SYSTEM includes, relax per-target, or build with `-w` for external sources |
| UBSan finds "misaligned address" in packed message structs | Reading fields from `__attribute__((packed))` or `reinterpret_cast` buffers | Use `memcpy` into an aligned local, or a proper serialization layer |
| Crash reports with no symbols | Stripped binaries without matching debug files | Keep separate debug info keyed by build ID, `-Wl,--build-id` |
| Sanitizer cache pollution in ccache or Bazel | Same output directory reused with different flags | Separate build directories and cache namespaces per configuration |

### Practical Exercise

**Example**: harden and sanitize a small controller library, then verify

```cpp
// src/ring_buffer.cpp  (contains deliberate defects)
#include <cstdint>
#include <cstring>

struct Ring {
    double data[8];
    int head = 0;
};

void push(Ring& r, double v) {
    r.data[r.head] = v;
    r.head = (r.head + 1);          // bug: missing wrap, index reaches 8 and beyond
}

int scale(int ticks) {
    return ticks * 1000;            // possible signed overflow
}

int main() {
    Ring r;
    for (int i = 0; i < 10; ++i) push(r, i * 0.1);
    return scale(3000000) > 0 ? 0 : 1;
}
```

Steps:

```bash
# 1. Warnings first
g++ -std=c++17 -O2 -Wall -Wextra -Wpedantic -Wshadow -Wconversion -c src/ring_buffer.cpp -o /tmp/rb.o
#    Review diagnostics. Some defects (index overrun) are runtime-only.

# 2. Sanitizer build and run
g++ -std=c++17 -g -O1 -fno-omit-frame-pointer \
    -fsanitize=address,undefined -fno-sanitize-recover=undefined \
    src/ring_buffer.cpp -o /tmp/rb_asan
/tmp/rb_asan

# 3. Fix: wrap the index and use checked arithmetic
#    r.head = (r.head + 1) % 8;
#    if (__builtin_mul_overflow(ticks, 1000, &out)) { /* handle */ }

# 4. Hardened release build
g++ -std=c++17 -O2 -fstack-protector-strong -fstack-clash-protection -D_FORTIFY_SOURCE=2 \
    -D_GLIBCXX_ASSERTIONS -fPIE -pie -Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack \
    src/ring_buffer.cpp -o /tmp/rb_release

# 5. Verify hardening
readelf -h /tmp/rb_release | grep Type
readelf -lW /tmp/rb_release | grep -E 'GNU_RELRO|GNU_STACK'
readelf -d /tmp/rb_release | grep -E 'BIND_NOW|FLAGS'
checksec --file=/tmp/rb_release

# 6. Smoke test the release artifact
/tmp/rb_release; echo "exit=$?"
```

**Output** (abbreviated, illustrative)

```text
# Step 2
==4711==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x7ffc...
WRITE of size 8 at 0x7ffc... thread T0
    #0 push(Ring&, double) src/ring_buffer.cpp:11
    #1 main src/ring_buffer.cpp:20

src/ring_buffer.cpp:15:16: runtime error: signed integer overflow: 3000000 * 1000 cannot be represented in type 'int'

# Step 5
Type:  DYN (Position-Independent Executable file)
GNU_RELRO ... GNU_STACK ... RW
 0x000000000000001e (FLAGS)  BIND_NOW
RELRO: Full RELRO   Canary: Found   NX: Enabled   PIE: Enabled

# Step 6
exit=0
```

Diagnostic text, addresses, and exact behavior depend on compiler and library versions. In the original program, the ring buffer overrun is undefined behavior, so the unhardened build may appear to work while the sanitizer build reports it, which illustrates why sanitizers are needed even with a clean warning set.

**Conclusion**

Compiler warnings, hardening flags, and sanitizers form a layered defense against defects in C and C++ software. Warnings catch suspicious constructs at compile time and should be enforced as errors for first-party code. Sanitizers (ASan, UBSan, TSan, MSan) and fuzzers detect memory-safety errors, undefined behavior, data races, and uninitialized reads during testing, at the cost of significant runtime overhead, and therefore belong in dedicated test builds. Hardening flags (stack protector, `_FORTIFY_SOURCE`, PIE, full RELRO, CFET/BTI, library assertions) make surviving defects harder to exploit in production binaries, and should be verified with tooling such as `checksec`. For robotics and automation systems, where defects can cause physical harm and devices are networked and long-lived, encoding these three layers into presets, toolchain files, and CI pipelines gives consistent, reviewable, and measurable protection, provided that fail-safe behavior, real-time timing, embedded-target limits, and the mapping to applicable safety and security standards are considered explicitly.

**Related Topics**

- GCC and Clang warning groups, `-Weverything`, and diagnostic suppression pragmas
- `clang-tidy`, Clang Static Analyzer, GCC `-fanalyzer`, cppcheck, and commercial analyzers
- MISRA C/C++, CERT C/C++, AUTOSAR C++14, and C++ Core Guidelines enforcement
- AddressSanitizer internals: shadow memory, redzones, quarantine, and HWASan
- ThreadSanitizer memory model and annotations for custom synchronization
- MemorySanitizer with instrumented libc++, and the Scudo and GWP-ASan allocators
- RealtimeSanitizer and real-time safety annotations (`[[clang::nonblocking]]`)
- Coverage-guided fuzzing with libFuzzer, AFL++, and structure-aware fuzzing
- Control-flow integrity, shadow stacks, Intel CET, and Arm PAC/BTI
- Linker hardening: RELRO, PIE, `-z separate-code`, and symbol visibility
- MPU configuration and fault handlers for Cortex-M and Cortex-R
- Secure boot, signed images, and OTA update integrity
- Sanitizer and hardening profiles in Conan, vcpkg, Bazel, and colcon mixins
- Crash dump collection, build-ID-based symbolication, and post-mortem debugging
- Memory-safe languages (Rust) and hybrid C++/Rust strategies for safety-critical components