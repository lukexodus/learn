## Ninja and Meson Build Tools


### Overview

**Ninja** is a small build executor. It reads a low-level description of build steps (`build.ninja`) and runs them as fast as possible, in parallel, with minimal startup overhead. It is deliberately not a build *generator*: it has no conditionals, no functions, no dependency discovery and no platform probing. Its input is meant to be produced by another tool.

**Meson** is a build *generator* (a "meta build system"). You describe targets, dependencies, options and tests in a high-level, non-Turing-complete language (`meson.build`), and Meson configures the project and emits `build.ninja` (or Visual Studio / Xcode projects). It then delegates execution to Ninja.

In robotics and automation codebases (motion-control libraries, perception pipelines, real-time controllers, firmware, simulation bridges), this pair is useful because:

- Incremental rebuilds are fast, which matters when iterating on control code against hardware.
- Cross-compilation (x86-64 workstation to aarch64 robot computer or a Cortex-M microcontroller) is a first-class, declarative concept.
- Dependency handling (system packages via pkg-config, vendored libraries via wraps) is uniform and reproducible.
- Unit tests, sanitizers, coverage and installation are built in.

**Key Points**

- Meson = configure step (`meson setup`), producing a build directory containing `build.ninja`.
- Ninja = execute step (`ninja` or `meson compile`), reading `build.ninja`.
- Neither replaces the compiler or linker; both orchestrate them.
- Meson's language intentionally has no user-defined loops over unbounded data or recursion, which keeps build definitions analyzable and IDE-friendly.
- Behavior described here can vary between Ninja and Meson versions. Verify against the versions pinned in your CI.

### Architecture and Data Flow

```mermaid
flowchart LR
    A[meson.build / meson.options] --> B[meson setup]
    C[cross / native files] --> B
    D[subprojects and wraps] --> B
    E[pkg-config / CMake config] --> B
    B --> F[build dir: build.ninja]
    B --> G[compile_commands.json]
    B --> H[meson-info introspection JSON]
    F --> I[ninja executor]
    I --> J[.ninja_log / .ninja_deps]
    I --> K[objects, libraries, executables]
    K --> L[meson test]
    K --> M[meson install]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img" aria-labelledby="t1">
<title id="t1">Meson to Ninja Layering (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Meson to Ninja Layering (svg_diagram)</text>
<rect x="40" y="45" width="640" height="46" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="360" y="73" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111">Human-authored: meson.build, meson.options, cross files, wraps</text>
<rect x="40" y="105" width="640" height="46" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="360" y="133" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111">Generator (Meson): compiler detection, dependency resolution, option handling</text>
<rect x="40" y="165" width="640" height="46" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="193" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111">Executor (Ninja): build.ninja, dependency graph, parallel scheduling</text>
<rect x="40" y="225" width="640" height="26" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="360" y="243" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Toolchain: gcc / clang / arm-none-eabi-gcc / ld / ar / objcopy</text>
<line x1="360" y1="91" x2="360" y2="105" stroke="#111" stroke-width="2" />
<line x1="360" y1="151" x2="360" y2="165" stroke="#111" stroke-width="2" />
<line x1="360" y1="211" x2="360" y2="225" stroke="#111" stroke-width="2" />
</svg>

### Ninja in Depth

#### Design Goals

Ninja optimizes for speed of *no-op and incremental builds*. It stores compact state (`.ninja_log`, `.ninja_deps`) and parses a flat file, so "nothing to do" returns almost instantly even in projects with tens of thousands of edges. This matters for large robotics monorepos, where a no-op `make` can take seconds.

#### The `build.ninja` Language

A Ninja file consists of:

- **Variables**: `name = value`, referenced as `$name` or `${name}`.
- **Rules**: templates for commands.
- **Build statements (edges)**: connect outputs to inputs through a rule.
- **Special targets**: `default`, `phony`, and pools.
- **Includes**: `include` (same scope) and `subninja` (new scope).

Key built-in variables inside rules: `$in` (explicit inputs), `$out` (outputs), `$in_newline`, and per-rule properties such as `command`, `description`, `depfile`, `deps`, `generator`, `restat`, `rspfile`, `rspfile_content`, `pool`.

Escaping: `$$` is a literal dollar sign, `$`  a literal space, `$:` a literal colon, and `$` at end of line continues the line.

**Example**: a hand-written `build.ninja` for a small motion library and controller

```ninja
ninja_required_version = 1.10

cxx      = g++
cxxflags = -std=c++17 -O2 -Wall -Wextra -Iinclude
ldflags  =
libs     = -lpthread

rule cxx
  command = $cxx -MMD -MF $out.d $cxxflags -c $in -o $out
  description = CXX $out
  depfile = $out.d
  deps = gcc

rule ar
  command = rm -f $out && ar crs $out $in
  description = AR $out

rule link
  command = $cxx $ldflags $in -o $out $libs
  description = LINK $out

build obj/pid.o:        cxx src/pid.cpp
build obj/kinematics.o: cxx src/kinematics.cpp
build obj/main.o:       cxx src/main.cpp

build libmotion.a: ar obj/pid.o obj/kinematics.o
build controller:  link obj/main.o libmotion.a

build all: phony controller
default all
```

**Explanation**

- `-MMD -MF $out.d` makes the compiler write a Makefile-style dependency file listing headers actually included.
- `depfile = $out.d` tells Ninja where that file is. `deps = gcc` makes Ninja ingest it into its compact `.ninja_deps` database and delete the `.d` file. For MSVC, use `deps = msvc` with `msvc_deps_prefix`.
- Because header dependencies are learned from the compiler, editing `include/pid.hpp` rebuilds exactly the objects that included it.

#### Dependency Types on Build Edges

| Syntax | Meaning |
| --- | --- |
| `build out: rule in1 in2` | Explicit inputs (appear in `$in`, rebuild on change) |
| `build out: rule in | dep` | Implicit dependency (rebuild on change, not in `$in`) |
| `build out: rule in || dep` | Order-only (must exist first, changes do not trigger rebuild) |
| `build out: rule in |@ check` | Validation dependency (built when `out` is built, `out` does not depend on it; Ninja 1.11+ [version-dependent]) |

Order-only dependencies are commonly used for generated headers that must exist before compilation starts, while the depfile handles the precise per-file dependency afterwards.

#### Pools and Parallelism

By default Ninja runs about `nproc + 2` jobs and applies no load limit. Pools cap concurrency for specific rule classes, for example memory-hungry LTO links on a robot's onboard computer or CI runner.

```ninja
pool link_pool
  depth = 2

rule link
  command = $cxx $in -o $out $libs
  pool = link_pool
```

Command-line controls:

- `-j N`: maximum parallel jobs.
- `-l N`: do not start new jobs while load average exceeds N.
- `-k N`: keep going until N jobs fail (`-k 0` means unlimited).

The built-in `console` pool gives a job direct terminal access (serialized, unbuffered), useful for long interactive steps such as a flashing utility.

A rough lower bound on wall-clock time for a parallel build with $N$ workers, total job time $\sum_i t_i$, and critical path length $T_{cp}$ is:

$$T_{build} \ge \max\left(T_{cp}, \frac{\sum_i t_i}{N}\right)$$

Adding cores beyond the point where $\sum_i t_i / N < T_{cp}$ does not help. Splitting a slow, serial link or code-generation step is then the only way to speed up the build.

#### Advanced Rule Properties

- `generator = 1`: marks the rule that regenerates `build.ninja` itself (e.g., re-running Meson). Such outputs are not removed by `ninja -t clean` unless requested.
- `restat = 1`: after the command runs, Ninja re-checks output mtimes. If a code generator rewrites a header with identical content and leaves the mtime unchanged, downstream steps are skipped.
- `rspfile` / `rspfile_content`: pass very long command lines through a response file (relevant on Windows or for huge link lines).
- `dyndep`: allows dependency information discovered at build time (needed for Fortran modules and C++20 modules) [version-dependent; check your Ninja version].

#### Diagnostic Tools (`ninja -t`)

| Command | Purpose |
| --- | --- |
| `ninja -t targets all` | List targets |
| `ninja -t commands controller` | Print every command needed for a target |
| `ninja -t compdb cxx > compile_commands.json` | Emit a compilation database for clang tooling |
| `ninja -t graph controller | dot -Tsvg > g.svg` | Visualize the dependency graph via Graphviz |
| `ninja -t deps obj/pid.o` | Show recorded header dependencies |
| `ninja -t query controller` | Show inputs and outputs of a node |
| `ninja -t clean` | Delete built outputs |
| `ninja -t recompact` | Compact `.ninja_log` / `.ninja_deps` |
| `ninja -d explain` | Explain *why* each step is being rebuilt |
| `ninja -n -v` | Dry run with full commands |

**Output**

```text
$ ninja -C build
ninja: Entering directory `build'
[1/6] CXX obj/pid.o
[2/6] CXX obj/kinematics.o
[3/6] CXX obj/main.o
[4/6] AR libmotion.a
[5/6] LINK controller
```

The `[n/total]` prefix can be customized with the `NINJA_STATUS` environment variable (e.g., `NINJA_STATUS="[%f/%t %es] "`).

### Meson in Depth

#### Project Layout

```text
robot_motion/
├── meson.build
├── meson.options            # named meson_options.txt in older Meson versions
├── include/
│   └── motion/pid.hpp
├── src/
│   ├── meson.build
│   ├── pid.cpp
│   ├── kinematics.cpp
│   └── main.cpp
├── tests/
│   ├── meson.build
│   └── pid_test.cpp
├── config/
│   └── joints.yaml
├── tools/
│   └── gen_params.py
├── cross/
│   └── aarch64-jetson.ini
└── subprojects/
    └── (wrap files)
```

The `meson.options` filename requires Meson 1.1 or newer. Older versions only recognize `meson_options.txt` [version-dependent].

#### Root `meson.build`

```meson
project('robot_motion', ['c', 'cpp'],
  version: '0.3.0',
  meson_version: '>=1.1.0',
  license: 'Apache-2.0',
  default_options: [
    'cpp_std=c++17',
    'warning_level=3',
    'buildtype=debugoptimized',
    'b_ndebug=if-release',
  ],
)

cxx = meson.get_compiler('cpp')

eigen_dep  = dependency('eigen3', version: '>=3.3')
thread_dep = dependency('threads')
m_dep      = cxx.find_library('m', required: false)

# Generate a configuration header from options
conf = configuration_data()
conf.set_quoted('ROBOT_VERSION', meson.project_version())
conf.set('CONTROL_LOOP_HZ', get_option('control_loop_hz'))
conf.set('HAVE_CAN', get_option('can_bus').enabled())
conf.set_quoted('HW_BACKEND', get_option('hardware_backend'))
configure_file(output: 'robot_config.h', configuration: conf)

inc = include_directories('include')

subdir('src')
if get_option('build_tests')
  subdir('tests')
endif
```

Core concepts:

- `project()` declares languages, version, defaults, and the minimum Meson version (which enables version-gated features and warnings).
- `dependency()` locates libraries through pkg-config, CMake config packages, framework lookups, or subproject fallbacks.
- `configure_file()` produces headers or files from `configuration_data()`, replacing hand-maintained `#define` plumbing.
- `subdir()` descends into directories with their own `meson.build`.

#### `meson.options`

```meson
option('control_loop_hz', type: 'integer', min: 10, max: 10000, value: 1000,
       description: 'Fixed control loop frequency')
option('can_bus', type: 'feature', value: 'auto',
       description: 'Enable SocketCAN backend')
option('hardware_backend', type: 'combo',
       choices: ['sim', 'socketcan', 'ethercat'], value: 'sim')
option('build_tests', type: 'boolean', value: true)
```

Option types: `boolean`, `integer`, `string`, `combo`, `array`, and `feature` (enabled / disabled / auto, which integrates with `required:` arguments). Set them at configure time with `-Dname=value`.

#### Targets: `src/meson.build`

```meson
motion_sources = files('pid.cpp', 'kinematics.cpp', 'trajectory.cpp')

motion_lib = library('motion', motion_sources,
  include_directories: inc,
  dependencies: [eigen_dep, thread_dep, m_dep],
  version: meson.project_version(),
  gnu_symbol_visibility: 'hidden',
  install: true,
)

motion_dep = declare_dependency(
  link_with: motion_lib,
  include_directories: inc,
  dependencies: [eigen_dep],
)

controller = executable('controller', 'main.cpp',
  dependencies: motion_dep,
  install: true,
)

# Publish for downstream consumers (pkg-config)
pkg = import('pkgconfig')
pkg.generate(motion_lib,
  name: 'motion',
  description: 'Robot motion control library',
)
```

- `library()` respects `default_library` (`shared`, `static`, or `both`). Use `shared_library()` / `static_library()` for explicit control.
- `declare_dependency()` bundles include paths, link targets and transitive dependencies. This is the idiomatic way to consume a library from other targets or when used as a subproject.
- The `pkgconfig` module generates a `.pc` file. The `cmake` module can generate CMake package config files, which helps when a Meson-built library must be consumed by a CMake or ament-based project.

#### Tests: `tests/meson.build`

```meson
gtest_dep = dependency('gtest', main: true,
  fallback: ['gtest', 'gtest_main_dep'],
  required: false,
)

if gtest_dep.found()
  pid_test = executable('pid_test', 'pid_test.cpp',
    dependencies: [motion_dep, gtest_dep],
  )
  test('pid', pid_test,
    suite: 'unit',
    timeout: 30,
    env: {'ROBOT_LOG_LEVEL': 'warn'},
  )
endif
```

`test()` registers an executable with the `meson test` runner, which supports suites, timeouts, environment variables, parallel execution, and wrappers. Whether the `gtest` wrap in WrapDB exposes the exact dependency variable above depends on the wrap version; check with `meson wrap search gtest` and the wrap's `[provide]` section [version-dependent].

#### Code Generation and Custom Targets

Robotics projects often generate code from descriptions (joint tables, message definitions, register maps).

```meson
py = find_program('python3')

joint_params = custom_target('joint_params',
  input: '../config/joints.yaml',
  output: 'joint_params.h',
  command: [py, files('../tools/gen_params.py'), '@INPUT@', '@OUTPUT@'],
)

# Listing the generated header among sources orders it before compilation
motion_lib = library('motion', motion_sources, joint_params, ...)
```

- `@INPUT@` / `@OUTPUT@` are substituted by Meson. Declared inputs and outputs become graph edges in `build.ninja`.
- `generator()` applies one command to many inputs (one output per input).
- `run_target()` defines non-file actions that always run when invoked:

```meson
run_target('flash',
  command: ['scripts/flash.sh', firmware_elf],
  depends: firmware_elf,
)
```

Invoke with `ninja -C build flash` or `meson compile -C build flash`.

#### Cross Compilation

A cross file describes the *host* machine (where the result will run), while the *build* machine is the one running the compiler.

```ini
# cross/aarch64-jetson.ini
[binaries]
c          = 'aarch64-linux-gnu-gcc'
cpp        = 'aarch64-linux-gnu-g++'
ar         = 'aarch64-linux-gnu-ar'
strip      = 'aarch64-linux-gnu-strip'
pkg-config = 'aarch64-linux-gnu-pkg-config'

[host_machine]
system     = 'linux'
cpu_family = 'aarch64'
cpu        = 'cortex-a72'
endian     = 'little'

[properties]
sys_root = '/opt/sysroots/aarch64'
needs_exe_wrapper = true

[built-in options]
c_args   = ['-mcpu=cortex-a72']
cpp_args = ['-mcpu=cortex-a72']
```

```bash
meson setup build-arm64 --cross-file cross/aarch64-jetson.ini --buildtype=release
meson compile -C build-arm64
```

Notes:

- `needs_exe_wrapper = true` tells Meson that binaries for the host cannot run directly on the build machine. Tests then require an exe wrapper such as QEMU user-mode (`exe_wrapper = 'qemu-aarch64'` under `[binaries]`) or a remote-execution script.
- Meson reads `pkg-config` from the cross file and honors `sys_root`, which prevents accidentally linking against x86-64 system libraries.
- For bare-metal microcontrollers, the cross file sets `system = 'bare metal'` (or similar), uses `arm-none-eabi-gcc`, and typically passes `-mcpu=cortex-m4 -mthumb -ffunction-sections` plus linker script flags via `c_link_args`. Firmware executables are usually built with `executable(..., name_suffix: 'elf')` followed by an `objcopy` custom target for `.bin` / `.hex`.

A **native file** (`--native-file`) overrides tools for the build machine, for example to select Clang:

```ini
[binaries]
c   = 'clang'
cpp = 'clang++'
```

Setting `CC`/`CXX` environment variables on the *first* `meson setup` achieves the same. Changing compilers requires a fresh build directory or `--wipe`.

#### Dependencies and Subprojects (Wraps)

Resolution order for `dependency('name')`, as governed by `--wrap-mode`, is roughly:

1. System lookup (pkg-config, CMake config, custom finders).
2. Subproject fallback, either automatically via a wrap's `[provide]` section or explicitly with `fallback:`.

Example wrap file `subprojects/vendorlib.wrap`:

```ini
[wrap-git]
url = https://github.com/example/vendorlib.git
revision = v1.2.3
depth = 1

[provide]
dependency_names = vendorlib
```

Useful commands:

```bash
meson wrap search eigen              # search WrapDB
meson wrap install gtest             # install a wrap file
meson subprojects download           # pre-fetch for offline / CI cache
meson subprojects update             # update to wrap-specified revisions
meson setup build --wrap-mode=nodownload    # forbid network access
meson setup build --force-fallback-for=vendorlib
```

`--wrap-mode=nodownload` is valuable for hermetic CI and for building on robots without network access. Vendoring a pinned revision through a wrap also improves reproducibility across the team.

#### Built-in Options and Common Workflows

| Option | Effect |
| --- | --- |
| `-Dbuildtype=debug|debugoptimized|release|minsize|plain` | Optimization and debug-info bundle |
| `-Doptimization=2`, `-Ddebug=true` | Fine-grained control |
| `-Dwarning_level=0..3`, `-Dwerror=true` | Warning policy |
| `-Dcpp_std=c++20` | Language standard |
| `-Db_sanitize=address,undefined` | Sanitizers |
| `-Db_lto=true` | Link-time optimization |
| `-Db_coverage=true` | Coverage instrumentation (`ninja coverage-html` where gcovr/lcov are available) |
| `-Db_ndebug=true|false|if-release` | Toggle `NDEBUG` |
| `-Ddefault_library=static` | Library linkage default |
| `-Dprefix=/opt/robot` | Install prefix |

**Example**: typical developer and CI flows

```bash
# Configure and build
meson setup build
meson compile -C build              # wraps ninja
meson test -C build --print-errorlogs

# Change options on an existing build directory
meson configure build -Dbuildtype=release -Dcontrol_loop_hz=2000

# Sanitizer build in a separate directory
meson setup build-asan -Db_sanitize=address,undefined -Db_lundef=false
meson test -C build-asan --suite unit

# Run tests under valgrind or repeat flaky real-time tests
meson test -C build --wrapper='valgrind --error-exitcode=1'
meson test -C build --repeat=20 pid

# Stage an install for packaging onto a robot image
meson install -C build-arm64 --destdir /tmp/rootfs --strip
```

`-Db_lundef=false` is commonly needed with sanitizers on shared libraries because Meson otherwise passes `-Wl,--no-undefined`.

#### Introspection and Tooling

Meson writes machine-readable data under `build/meson-info/`, accessible through:

```bash
meson introspect build --targets
meson introspect build --buildoptions
meson introspect build --dependencies
meson introspect build --tests
```

Meson also generates `compile_commands.json` in the build directory, which `clangd`, `clang-tidy`, and many IDEs consume directly. Configure logs are in `build/meson-logs/meson-log.txt`, and are the first place to look when a dependency is not found.

### Ninja and Meson Together: Build Lifecycle

1. `meson setup build` evaluates `meson.build`, probes compilers and dependencies, and writes `build/build.ninja`.
2. `ninja -C build` (or `meson compile`) executes the graph. `build.ninja` contains a generator edge that re-runs `meson --internal regenerate` if any `meson.build`, option file, or tracked input changes.
3. `meson test` runs the compiled tests. It rebuilds out-of-date test targets first, unless `--no-rebuild` is passed.
4. `meson install` copies artifacts to `prefix` (optionally under `--destdir`).
5. `meson dist` creates a release source archive from version control (with checks that the archive builds and tests pass).

### Comparison With Other Build Toolchains

| Aspect | Make | CMake + Ninja | Meson + Ninja | Bazel |
| --- | --- | --- | --- | --- |
| Role | Language and executor | Generator | Generator | Generator and executor |
| Language | Makefile (implicit, powerful) | CMake script (flexible, imperative) | Restricted DSL | Starlark |
| Incremental speed | Moderate | High (Ninja) | High (Ninja) | High (with caching) |
| Cross-compilation | Manual | Toolchain files | Cross files | Toolchains and platforms |
| Dependency discovery | Manual | `find_package` | `dependency()`, wraps | Explicit / hermetic repos |
| Ecosystem in robotics | Common legacy | Dominant (ROS / ROS 2 ament and colcon) | Growing (systems libraries, embedded, GNOME-style projects) | Used in some large monorepos |

**Key Points**

- In robotics ecosystems standardized on CMake-based packaging (for example ROS 2's default C++ build flow), Meson is most practical for *standalone* libraries, firmware, or tools that expose pkg-config or CMake config files for consumers. Integrating Meson packages directly into a colcon workspace typically needs an extension or wrapper [Unverified: check current colcon Meson support before relying on it].
- CMake can also generate Ninja files (`-G Ninja`), so Ninja knowledge (`-t`, `-d explain`, pools) applies to both generators.

### Best Practices for Robotics and Automation Projects

- **Use separate build directories per configuration**: `build/` (dev), `build-asan/`, `build-arm64/`, `build-fw/`. Never mutate toolchains inside an existing directory.
- **Pin tool versions**: set `meson_version:` in `project()`, record Ninja and compiler versions in CI, and vendor dependencies via wraps with explicit revisions.
- **Keep hardware-specific code behind options**: use `combo` and `feature` options (`hardware_backend`, `can_bus`) so a simulation build compiles without vendor SDKs.
- **Run tests on the build host in simulation and on-target in CI**: `needs_exe_wrapper` plus QEMU, or a hardware-in-the-loop runner invoked through `meson test --wrapper`.
- **Treat warnings as errors selectively**: enable `-Dwerror=true` in CI for first-party code, but not for subprojects (Meson lets subprojects use `default_options` to override this).
- **Speed up rebuilds**: use `ccache` (Meson may auto-detect it depending on version, so verify in `meson-log.txt`), avoid unnecessary large headers, and use precompiled headers (`b_pch`) judiciously.
- **Limit link parallelism** on memory-constrained runners using a Ninja pool or lower `-j`. Meson exposes `backend_max_links` for this on the Ninja backend [version-dependent].
- **Prefer `declare_dependency()` over exporting raw variables**, so subproject consumers get consistent include paths and transitive deps.
- **Reproducible artifacts**: use `-Dbuildtype=release`, add `-ffile-prefix-map` / `-fdebug-prefix-map` flags for path stripping, and stage installs with `--destdir`. Bit-for-bit reproducibility also depends on the compiler and timestamps, so validate empirically.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Everything rebuilds every time | Clock skew, generated files with changing content, or missing `restat` | Check `ninja -d explain`; make generators write only on change; use `restat` |
| Header edits do not trigger rebuilds (hand-written Ninja) | Missing `depfile`/`deps` | Add `-MMD -MF` with `deps = gcc` |
| `Dependency "x" not found` | pkg-config path or `sys_root` wrong | Inspect `meson-log.txt`; set `PKG_CONFIG_PATH` (native) or `pkg_config_libdir` in the cross file (cross) |
| Compiler change ignored | Toolchain cached in build dir | New build dir or `meson setup --wipe` |
| Option change has no effect | Options are per build directory | `meson configure build -D...` |
| Generated header not found at compile time | Generated file not listed among sources or `depends:` | Add the `custom_target` to the consuming target's sources or `depends:` |
| Tests cannot run when cross-compiling | No exe wrapper | Provide `exe_wrapper` or run on-target |
| Sanitizer link errors | `-Wl,--no-undefined` on shared libs | `-Db_lundef=false` |
| Parallel build exhausts RAM | Many concurrent links or heavy C++ TUs | Lower `-j`, use pools, reduce template-heavy includes |

### Practical Exercise

**Example**: build the sample project for host and robot

```bash
# Host debug build with tests
meson setup build -Dbuildtype=debugoptimized
meson compile -C build
meson test -C build --print-errorlogs

# Inspect why something rebuilds
touch include/motion/pid.hpp
ninja -C build -d explain -n

# Cross build for the robot's aarch64 computer, hardware backend enabled
meson setup build-arm64 \
  --cross-file cross/aarch64-jetson.ini \
  -Dbuildtype=release \
  -Dhardware_backend=socketcan \
  -Dcan_bus=enabled \
  -Dbuild_tests=false
meson compile -C build-arm64
meson install -C build-arm64 --destdir "$PWD/stage" --strip
```

**Output** (abbreviated, host build)

```text
The Meson build system
Project name: robot_motion
Project version: 0.3.0
C++ compiler for the host machine: c++ (gcc 13.x)
Dependency eigen3 found: YES 3.4.0
Dependency threads found: YES unknown
Build targets in project: 5

[1/12] Generating joint_params with a custom command
[2/12] Compiling C++ object src/libmotion.so.p/pid.cpp.o
...
1/1 pid        OK        0.02s

Ok: 1   Fail: 0
```

Exact version strings and formatting vary by toolchain and Meson version.

**Conclusion**

Ninja provides a fast, predictable execution layer driven by an explicit dependency graph. Meson supplies the high-level project description, dependency resolution, cross-compilation model, and testing integration on top of it. For robotics and automation software, this combination delivers quick edit-build-test loops, declarative multi-target builds (workstation, simulator, aarch64 robot, microcontroller), and reproducible, inspectable build configuration.

**Related Topics**

- CMake generators (`-G Ninja`), presets, and toolchain files
- ROS 2 build tooling (`ament_cmake`, `colcon`) and interoperability with pkg-config and CMake config packages
- Compilation databases, `clangd`, and `clang-tidy` integration
- Compiler caching (`ccache`, `sccache`) and distributed builds (`distcc`, `icecc`)
- Bazel and remote caching or execution for large monorepos
- Conan and vcpkg package managers alongside Meson
- Embedded build flows: linker scripts, `objcopy`, size reports, and flashing with `openocd`
- Hardware-in-the-loop test orchestration with `meson test` wrappers
- Reproducible builds and SBOM generation
- Ninja build tracing and profiling (`.ninja_log` analysis)