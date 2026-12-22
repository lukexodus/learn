## Bazel and Hermetic Builds


### Overview

**Bazel** is an open-source build and test system, originally derived from Google's internal Blaze, that models a project as a graph of **targets** with explicit inputs, outputs, and dependencies. It supports multiple languages (C++, Python, Java, Go, Rust, and others through rule sets), multiple platforms, and both local and remote execution.

A **hermetic build** is a build whose outputs depend only on declared inputs: the source files, the pinned toolchains, and the pinned external dependencies. It does not depend on ambient state such as the host's installed libraries, environment variables, current time, network state, or the user's home directory. Given the same inputs, a hermetic build produces the same outputs on any machine.

In robotics and automation software (motion controllers, perception pipelines, firmware, simulation bridges, fleet-management services), hermeticity matters because:

- The same code must build for workstation x86-64, robot aarch64, and microcontroller targets with identical results.
- Regressions found on a robot must be reproducible from a commit hash alone.
- Large monorepos mix C++, Python, protobuf/gRPC, and firmware. A single dependency graph avoids ordering and version drift between them.
- Test results (unit, simulation, hardware-in-the-loop) are only trustworthy when the build inputs are known.

**Key Points**

- Bazel achieves correctness through explicit declaration of inputs and outputs, sandboxed execution, and content-addressed caching.
- Hermeticity is a spectrum. Bazel provides the mechanisms, but a project is only as hermetic as its toolchains, repository rules, and actions are configured to be. [Inference] Most real projects are "mostly hermetic" with known leaks.
- Behavior described here varies between Bazel versions (notably the transition from `WORKSPACE` to `MODULE.bazel` bzlmod). Verify against the version pinned in `.bazelversion`.

### Core Concepts

| Concept | Description |
| --- | --- |
| **Workspace** | Directory tree rooted at a `MODULE.bazel` (or legacy `WORKSPACE`) file. |
| **Package** | A directory containing a `BUILD` or `BUILD.bazel` file. |
| **Target** | A named rule instance (e.g., `cc_library`) or a file, addressed by a **label** such as `//motion:pid`. |
| **Label** | Target address: `@repo//package:name`. `//` denotes the main repository, `:name` the target in a package. |
| **Rule** | Function declaring how outputs are produced from inputs (`cc_binary`, `py_test`, `genrule`). |
| **Action** | A single command with declared inputs and outputs, created by rule implementations during analysis. |
| **Configuration** | Set of build options (platform, compilation mode, flags) under which targets are analyzed. |
| **Toolchain** | Registered set of tools (compiler, linker, interpreter) that rules resolve for a given platform. |
| **Platform** | Description of an execution or target environment via constraint values (CPU, OS). |
| **Visibility** | Access control determining which packages may depend on a target. |
| **Repository** | Unit of external code, fetched by a repository rule or module extension. |

### Architecture and Build Phases

Bazel evaluates a build in three phases.

1. **Loading**: parses `BUILD` and `.bzl` files, instantiating rules into a target graph.
2. **Analysis**: resolves toolchains and configurations, then runs rule implementations that create the action graph.
3. **Execution**: runs actions (locally, sandboxed, or remotely), consulting the action cache and the content-addressable store (CAS).

```mermaid
flowchart LR
    A[BUILD / .bzl / MODULE.bazel] --> B[Loading: target graph]
    B --> C[Analysis: toolchain and platform resolution]
    C --> D[Action graph]
    D --> E{Action cache hit?}
    E -- yes --> F[Reuse outputs from cache]
    E -- no --> G[Execute action]
    G --> H[Local sandbox]
    G --> I[Remote executor]
    H --> J[Outputs]
    I --> J
    J --> K[Store in CAS and action cache]
    F --> L[bazel-bin / bazel-out]
    K --> L
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 250" width="720" height="250" role="img" aria-labelledby="t2">
<title id="t2">Bazel Cache Key Composition (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Bazel Cache Key Composition (svg_diagram)</text>
<rect x="30" y="45" width="150" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="70" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Command line</text>
<rect x="30" y="95" width="150" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Input file digests</text>
<rect x="30" y="145" width="150" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Declared env vars</text>
<rect x="30" y="195" width="150" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="220" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Toolchain / platform</text>
<rect x="270" y="105" width="150" height="60" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="345" y="132" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Action digest</text>
<text x="345" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">(hash of all above)</text>
<rect x="510" y="105" width="180" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="600" y="132" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Action cache lookup</text>
<text x="600" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">hit: reuse / miss: run</text>
<line x1="180" y1="65" x2="270" y2="125" stroke="#111" stroke-width="1.5" />
<line x1="180" y1="115" x2="270" y2="130" stroke="#111" stroke-width="1.5" />
<line x1="180" y1="165" x2="270" y2="142" stroke="#111" stroke-width="1.5" />
<line x1="180" y1="215" x2="270" y2="152" stroke="#111" stroke-width="1.5" />
<line x1="420" y1="135" x2="510" y2="135" stroke="#111" stroke-width="2" />
</svg>

The action digest is the basis for caching: if two machines compute the same digest, they may share the same output. Anything that affects an action's result but is not part of the digest is a **hermeticity leak** and can cause stale or non-reproducible results.

### Workspace Setup

#### Project Layout

```text
robot_stack/
├── .bazelversion
├── .bazelrc
├── MODULE.bazel
├── BUILD.bazel
├── platforms/
│   └── BUILD.bazel
├── toolchains/
│   └── BUILD.bazel
├── motion/
│   ├── BUILD.bazel
│   ├── pid.h
│   ├── pid.cc
│   ├── pid_test.cc
│   └── controller_main.cc
├── proto/
│   ├── BUILD.bazel
│   └── joint_state.proto
├── perception/
│   ├── BUILD.bazel
│   └── detector.py
└── third_party/
    └── vendorlib/
        ├── BUILD.bazel
        └── vendorlib.BUILD
```

#### `.bazelversion`

```text
7.4.1
```

Pinning the Bazel version (typically enforced by the `bazelisk` launcher) removes one source of build-to-build variance. The specific version above is illustrative; choose a currently supported release.

#### `MODULE.bazel` (bzlmod)

```python
module(
    name = "robot_stack",
    version = "0.1.0",
)

bazel_dep(name = "rules_cc", version = "0.0.17")
bazel_dep(name = "rules_python", version = "0.40.0")
bazel_dep(name = "protobuf", version = "29.0")
bazel_dep(name = "googletest", version = "1.15.2")
bazel_dep(name = "eigen", version = "3.4.0.bcr.3")
bazel_dep(name = "platforms", version = "0.0.10")

python = use_extension("@rules_python//python/extensions:python.bzl", "python")
python.toolchain(python_version = "3.11")
```

The module versions above are illustrative. Available versions are listed in the Bazel Central Registry, and `MODULE.bazel.lock` records the resolved dependency graph for reproducibility. [Version-dependent] Lockfile behavior and default flags differ across Bazel 6, 7, and 8.

#### `.bazelrc`

```text
# Reproducibility and hermeticity
build --incompatible_strict_action_env
build --sandbox_default_allow_network=false
build --enable_platform_specific_config

# Language settings
build --cxxopt=-std=c++17
build --host_cxxopt=-std=c++17

# Configs selectable with --config=NAME
build:debug --compilation_mode=dbg
build:release --compilation_mode=opt
build:asan --copt=-fsanitize=address --linkopt=-fsanitize=address --copt=-fno-omit-frame-pointer
build:arm64 --platforms=//platforms:linux_arm64

# Test output
test --test_output=errors

# CI
build:ci --remote_cache=grpcs://cache.example.com
build:ci --remote_upload_local_results=true
```

`--incompatible_strict_action_env` fixes `PATH` to a minimal value instead of inheriting the user's environment, which removes a common source of cache misses and host-dependent behavior.

### Writing BUILD Files

#### C++ Library, Binary, and Test

```python
# motion/BUILD.bazel
load("@rules_cc//cc:defs.bzl", "cc_binary", "cc_library", "cc_test")

cc_library(
    name = "pid",
    srcs = ["pid.cc"],
    hdrs = ["pid.h"],
    deps = ["@eigen//:eigen"],
    visibility = ["//visibility:public"],
)

cc_binary(
    name = "controller",
    srcs = ["controller_main.cc"],
    deps = [
        ":pid",
        "//proto:joint_state_cc_proto",
    ],
)

cc_test(
    name = "pid_test",
    srcs = ["pid_test.cc"],
    deps = [
        ":pid",
        "@googletest//:gtest_main",
    ],
    size = "small",
)
```

Key behaviors:

- `srcs` are private sources, and `hdrs` are the public headers exposed to dependents.
- Under sandboxing, a source that `#include`s a header from an undeclared dependency fails to compile. This is Bazel enforcing the declared graph.
- `size` sets a default test timeout class (`small`, `medium`, `large`, `enormous`).

#### Protobuf and gRPC Message Definitions

```python
# proto/BUILD.bazel
load("@protobuf//bazel:proto_library.bzl", "proto_library")
load("@protobuf//bazel:cc_proto_library.bzl", "cc_proto_library")
load("@protobuf//bazel:py_proto_library.bzl", "py_proto_library")

proto_library(
    name = "joint_state_proto",
    srcs = ["joint_state.proto"],
    visibility = ["//visibility:public"],
)

cc_proto_library(
    name = "joint_state_cc_proto",
    deps = [":joint_state_proto"],
    visibility = ["//visibility:public"],
)

py_proto_library(
    name = "joint_state_py_proto",
    deps = [":joint_state_proto"],
    visibility = ["//visibility:public"],
)
```

One `.proto` file produces both C++ (for the controller) and Python (for perception and tooling) bindings from the same source, so message definitions cannot drift between languages. Load paths for protobuf rules have changed across protobuf and Bazel versions [version-dependent].

#### Python Binary

```python
# perception/BUILD.bazel
load("@rules_python//python:defs.bzl", "py_binary")

py_binary(
    name = "detector",
    srcs = ["detector.py"],
    deps = ["//proto:joint_state_py_proto"],
)
```

#### Custom Code Generation with `genrule`

```python
genrule(
    name = "joint_limits_header",
    srcs = ["//config:joints.yaml"],
    outs = ["joint_limits.h"],
    tools = ["//tools:gen_params"],
    cmd = "$(location //tools:gen_params) $(location //config:joints.yaml) > $@",
)
```

`tools` are built for the **execution platform**, while `srcs` are inputs. Generated headers can then be listed in a `cc_library`'s `hdrs`. Prefer a custom rule over `genrule` when the logic is reusable, because `genrule` invokes a shell.

### Build Visibility and Dependency Hygiene

```python
package(default_visibility = ["//visibility:private"])

cc_library(
    name = "internal_kinematics",
    srcs = ["kin.cc"],
    hdrs = ["kin.h"],
    visibility = [
        "//motion:__subpackages__",
        "//planning:__pkg__",
    ],
)
```

Visibility gives architectural boundaries. For example, restricting a hardware-driver library so that only the HAL package and its tests can depend on it prevents application code from bypassing the abstraction layer.

Useful query commands:

```bash
bazel query 'deps(//motion:controller)'                # transitive dependencies
bazel query 'rdeps(//..., //motion:pid)'               # reverse dependencies (impact analysis)
bazel query 'somepath(//motion:controller, @eigen//:eigen)'
bazel cquery '//motion:controller' --output=files      # configured query
bazel aquery '//motion:controller'                     # inspect actions, command lines, inputs
```

`rdeps` supports impact analysis: given a changed library, it identifies the tests that must run.

### Hermetic Builds in Depth

#### Sources of Non-Hermeticity

| Leak | Effect | Mitigation |
| --- | --- | --- |
| Host compiler and system headers | Different results on different machines | Hermetic toolchain (downloaded, pinned, sysroot-based) |
| Inherited `PATH` and env vars | Cache misses, host-dependent behavior | `--incompatible_strict_action_env`, declare `--action_env` explicitly |
| Network access in actions | Non-repeatable inputs | Sandbox with network disabled; fetch via repository rules with checksums |
| Unpinned downloads | Upstream changes silently alter builds | `sha256` or integrity checks, lockfile, vendoring or mirroring |
| Timestamps and `__DATE__`/`__TIME__` | Non-deterministic binaries | Avoid macros, use `--stamp` only in dedicated release targets |
| Absolute paths embedded in outputs | Cache sharing fails across checkouts | `-fdebug-prefix-map`, `-ffile-prefix-map`, Bazel's default `execroot` layout |
| Non-deterministic tools | Output order or content varies | Sort outputs, fix random seeds, upgrade or wrap tools |
| Reading undeclared files | Stale results and missed rebuilds | Sandboxing, declared inputs only |
| Host Python or system site-packages | Import differences | Hermetic Python toolchain, pinned requirements lock file |

#### Sandboxing

Bazel's default local strategy on Linux is `linux-sandbox`, which uses namespaces to present an action with only its declared inputs. macOS uses `darwin-sandbox`. Other strategies include `processwrapper-sandbox`, `worker`, `local` (no sandbox), and `remote`.

```bash
bazel build //motion:controller --spawn_strategy=sandboxed
bazel build //motion:controller --sandbox_debug        # keep sandbox dir for inspection
bazel build //motion:controller --sandbox_add_mount_pair=/dev/shm
```

Sandboxing catches missing dependency declarations early. Performance overhead can be noticeable for many small actions, and behavior differs across operating systems and containers. [Inference] On CI runners without user namespaces, sandboxing may be degraded or unavailable, so verify with `--sandbox_debug` and the startup output.

#### Hermetic Toolchains

A hermetic C++ toolchain bundles the compiler, linker, and sysroot as Bazel-managed repositories rather than relying on `/usr/bin/gcc`.

Approaches:

- Use a toolchain module or ruleset that downloads a pinned LLVM distribution and a sysroot (for example, community projects such as `toolchains_llvm`). Check the current module name and version in the Bazel Central Registry.
- Define a custom `cc_toolchain_config` pointing at pinned binaries fetched via `http_archive` with checksums.
- Use Zig's bundled compiler through a Bazel toolchain module for simple cross-compilation. [Unverified] Maturity and coverage vary by project.

A pinned sysroot (headers and libc for the target) is what makes cross-builds independent of the host distribution. Linking against a specific glibc version also controls which robot Linux images the binary can run on.

Toolchain resolution example (conceptual):

```python
# toolchains/BUILD.bazel
toolchain(
    name = "cc_toolchain_linux_arm64",
    exec_compatible_with = [
        "@platforms//os:linux",
        "@platforms//cpu:x86_64",
    ],
    target_compatible_with = [
        "@platforms//os:linux",
        "@platforms//cpu:aarch64",
    ],
    toolchain = ":arm64_cc_toolchain",
    toolchain_type = "@bazel_tools//tools/cpp:toolchain_type",
)
```

```python
# MODULE.bazel (addition)
register_toolchains("//toolchains:cc_toolchain_linux_arm64")
```

#### Platforms and Cross-Compilation

```python
# platforms/BUILD.bazel
platform(
    name = "linux_arm64",
    constraint_values = [
        "@platforms//os:linux",
        "@platforms//cpu:aarch64",
    ],
)

platform(
    name = "cortex_m4",
    constraint_values = [
        "@platforms//os:none",
        "@platforms//cpu:armv7e-m",
    ],
)
```

```bash
bazel build //motion:controller --platforms=//platforms:linux_arm64
bazel build //firmware:app --platforms=//platforms:cortex_m4
```

Bazel distinguishes the **execution platform** (where build actions run) from the **target platform** (where outputs run). Tools such as code generators are built for the execution platform automatically, so an aarch64 build still runs an x86-64 generator on the workstation.

Restrict targets to appropriate hardware with `target_compatible_with`:

```python
cc_binary(
    name = "can_driver_daemon",
    srcs = ["can_daemon.cc"],
    target_compatible_with = ["@platforms//os:linux"],
)
```

Incompatible targets are skipped in wildcard builds (`//...`) rather than causing failure.

#### Hermetic External Dependencies

- **bzlmod modules** from the Bazel Central Registry are versioned, and `MODULE.bazel.lock` records resolved modules and integrity hashes.
- **`http_archive`** should always include `integrity` or `sha256`, and preferably several `urls` (including an internal mirror).
- **`git_repository`** should pin a full commit hash, not a branch or tag that can move.
- **Vendoring**: `bazel vendor` copies external repositories into a local directory so builds work offline. [Version-dependent] Requires a Bazel release with vendor mode.
- **Offline or airgapped builds**: use `--distdir` or a repository cache (`--repository_cache`) prepopulated with archives, and `--nofetch` to forbid network access at build time.

```python
# Example non-BCR dependency with pinned integrity
http_archive = use_repo_rule("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

http_archive(
    name = "vendorlib",
    urls = [
        "https://mirror.example.com/vendorlib-1.2.3.tar.gz",
        "https://github.com/example/vendorlib/archive/v1.2.3.tar.gz",
    ],
    integrity = "sha256-<base64-digest-here>",
    strip_prefix = "vendorlib-1.2.3",
    build_file = "//third_party/vendorlib:vendorlib.BUILD",
)
```

#### Python Dependencies

With `rules_python`, pin requirements through a lock file with hashes and a hermetic interpreter:

```python
pip = use_extension("@rules_python//python/extensions:pip.bzl", "pip")
pip.parse(
    hub_name = "pypi",
    python_version = "3.11",
    requirements_lock = "//:requirements_lock.txt",
)
use_repo(pip, "pypi")
```

```python
py_binary(
    name = "detector",
    srcs = ["detector.py"],
    deps = ["@pypi//numpy", "@pypi//opencv_python_headless"],
)
```

Package naming in the `@pypi//...` hub depends on the `rules_python` version and normalization rules [version-dependent]. Wheels with native code still depend on the platform tags selected at resolution time.

### Caching and Remote Execution

#### Local and Remote Caches

Bazel maintains an on-disk action cache and CAS, and can read and write a **remote cache** over HTTP or gRPC:

```bash
bazel build //... --remote_cache=grpcs://cache.example.com
bazel build //... --remote_cache=grpcs://cache.example.com --remote_upload_local_results=false
```

A common policy is that CI writes to the cache and developer machines read only. This limits cache poisoning risk and keeps the cache produced by a controlled environment.

Cache hits across machines require identical action digests, which is exactly what hermetic toolchains, fixed action environments, and path-independent flags provide. Without them the remote cache still works, but hit rates drop.

#### Remote Execution (RBE)

Remote execution runs actions on a pool of workers using the Remote Execution API. Actions must not rely on host state, since the remote worker image may differ from the developer's machine.

```bash
bazel build //... \
    --remote_executor=grpcs://rbe.example.com \
    --remote_instance_name=main \
    --jobs=200 \
    --platforms=//platforms:rbe_linux_x86_64
```

Robotics considerations:

- Compilation and unit tests parallelize well on RBE.
- Hardware-in-the-loop or GPU tests should be tagged so they do not execute remotely. For example, use `tags = ["local", "requires-hardware"]` and a `--test_tag_filters` policy.
- Simulation tests that need GPUs or large assets may need dedicated worker pools with matching execution platform properties.

#### Build Without the Bytes and Disk Cache

- `--remote_download_minimal` (or `toplevel`) avoids downloading intermediate outputs, which speeds CI when only test results matter.
- `--disk_cache=~/.cache/bazel-disk` gives a shared local cache across workspaces. Disk cache size is not automatically bounded in older versions, so schedule cleanup [version-dependent].

### Testing

```bash
bazel test //motion/...
bazel test //motion:pid_test --test_output=all --runs_per_test=50
bazel test //... --test_tag_filters=-hil,-slow
bazel test //... --test_size_filters=small,medium
bazel coverage //motion/... --combined_report=lcov
```

Key behaviors:

- Test results are cached: unchanged inputs yield a cached PASS without rerunning. Use `--cache_test_results=no` (or `--nocache_test_results`) for timing-sensitive or hardware-dependent tests.
- `--runs_per_test=N` helps expose flakiness, and `--flaky_test_attempts` retries flaky tests (use sparingly, because it can hide real defects).
- `--test_env`, `--test_timeout`, and `--test_sharding_strategy` tune execution. Sharding is controlled in the rule with `shard_count`.
- Tests that need hardware should declare `tags = ["manual", "hil"]` so wildcard runs do not include them by default, and a dedicated CI job selects them.

**Example**: hardware-in-the-loop test target

```python
sh_test(
    name = "servo_hil_test",
    srcs = ["servo_hil_test.sh"],
    data = ["//motion:controller"],
    tags = ["manual", "hil", "exclusive", "no-remote", "no-cache"],
    timeout = "long",
)
```

`exclusive` runs the test alone (no parallel siblings), which is appropriate when tests share a physical device. `no-remote` and `no-cache` prevent remote execution and cached results.

### Writing Custom Rules (Starlark)

Starlark is a deterministic, Python-like language. It lacks global mutable state, recursion by default, and unrestricted I/O, which is what allows analysis to be cached and parallelized.

```python
# tools/firmware.bzl
def _firmware_bin_impl(ctx):
    elf = ctx.file.elf
    out = ctx.actions.declare_file(ctx.label.name + ".bin")
    ctx.actions.run(
        inputs = [elf],
        outputs = [out],
        executable = ctx.executable._objcopy,
        arguments = ["-O", "binary", elf.path, out.path],
        mnemonic = "FirmwareBin",
        progress_message = "Creating firmware image %{output}",
    )
    return [DefaultInfo(files = depset([out]))]

firmware_bin = rule(
    implementation = _firmware_bin_impl,
    attrs = {
        "elf": attr.label(allow_single_file = True, mandatory = True),
        "_objcopy": attr.label(
            default = "//toolchains:objcopy",
            executable = True,
            cfg = "exec",
        ),
    },
)
```

Design notes:

- Declare every input and output explicitly on `ctx.actions.run`. Undeclared inputs are invisible to the sandbox and to cache keys.
- Use `cfg = "exec"` for tools that run during the build, and the default target configuration for libraries linked into outputs.
- Return providers (`DefaultInfo`, `CcInfo`, custom providers) so rules compose.
- Use `depset` for accumulating transitive information efficiently instead of flattening lists.

### Reproducibility Controls

```bash
# Stamping: only for release targets that embed version info
bazel build //release:package --stamp --workspace_status_command=tools/status.sh

# Deterministic outputs
bazel build //... --config=release --nostamp

# Compare two builds for reproducibility
bazel build //motion:controller && sha256sum bazel-bin/motion/controller
bazel clean --expunge
bazel build //motion:controller && sha256sum bazel-bin/motion/controller
```

Compiler flags that improve path independence (for GCC and Clang):

```text
build --copt=-fdebug-prefix-map=.=/workspace
build --copt=-ffile-prefix-map=.=/workspace
build --copt=-Wdate-time
build --copt=-Werror=date-time
```

`-Werror=date-time` fails compilation if `__DATE__` or `__TIME__` are used. Bit-for-bit reproducibility across machines additionally depends on the compiler and linker producing deterministic output. [Unverified] It should be checked empirically for each toolchain, including with LTO and parallel linking.

Tools such as `diffoscope` help diagnose differences between two build outputs.

### Bazel Compared With Other Build Systems

| Aspect | Make / Ninja | CMake + Ninja | Meson + Ninja | Bazel |
| --- | --- | --- | --- | --- |
| Model | File-based rules | Generator | Generator | Target graph with explicit actions |
| Hermeticity by default | No | No | No | Partial (sandboxing, strict env; toolchains need configuration) |
| Cross-language graph | Manual | Limited | Limited | Native (C++, Python, proto, Java, Rust, ...) |
| Remote caching / execution | No (external tools) | No (external tools) | No | Built in |
| Dependency management | Manual | `find_package`, FetchContent | `dependency()`, wraps | bzlmod, repository rules |
| Learning curve | Low | Medium | Low-medium | High |
| Fit | Small projects | General C++ / ROS ecosystem | Libraries, embedded | Large monorepos, multi-language, CI at scale |

**Key Points**

- Bazel's advantages grow with repository size and team count: shared caches, precise impact analysis (`rdeps`), and uniform cross-language rules.
- The cost is up-front investment in build definitions and toolchains, and friction with ecosystems that assume CMake or a system package manager (for example, ROS 2's default `ament_cmake` and `colcon` workflow).
- Community rule sets for ROS 2 integration exist, but their maturity and maintenance status change over time. [Unverified] Check the current state before committing to one.

### Best Practices for Robotics and Automation Projects

- **Pin everything**: Bazel version, module versions, toolchains, Python lock files, and container base images for RBE workers.
- **Own the toolchain**: build with a Bazel-managed compiler and sysroot so that developer laptops, CI, and robot images agree.
- **Keep targets fine-grained**: one library per component (driver, kinematics, planner) improves cache hit rates and dependency clarity.
- **Enforce layering with visibility** and, where needed, `bazel query`-based tests that fail when forbidden dependency edges appear.
- **Separate hardware tests with tags** (`hil`, `manual`, `exclusive`, `no-remote`) and run them on dedicated runners.
- **Use `--config` profiles** in `.bazelrc` for `debug`, `release`, `asan`, `tsan`, `arm64`, and `ci` so flags are named and reviewable.
- **Sanitize regularly**: run ASan, UBSan, and TSan configurations on control-loop and concurrency-heavy code.
- **Use a read-only remote cache for developers** and a write-enabled cache for trusted CI.
- **Avoid `local` genrules** that call system tools. Wrap tools as Bazel targets so they are versioned and sandboxed.
- **Package deployables** with rules such as `pkg_tar` or OCI image rules so robot software updates are produced by the same graph. Check current rule set names for OCI images, as they have changed over time [version-dependent].
- **Monitor build health**: use `--profile=trace.json` (viewable in Chrome tracing or Perfetto) and `--execution_log_json_file` (or the compact execution log) to diagnose cache misses.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Low remote cache hit rate | Non-hermetic env, absolute paths, differing toolchains | Compare execution logs; use `--incompatible_strict_action_env`, prefix-map flags, hermetic toolchain |
| "undeclared inclusion" or missing header in sandbox | Header not in `hdrs`, `srcs`, or a `deps` entry | Declare the dependency; fix `include_prefix` or `strip_include_prefix` |
| Works locally, fails on RBE | Action relies on host tools or files | Package tools as targets; run with `--spawn_strategy=sandboxed` locally to reproduce |
| Build fetches from the network unexpectedly | Missing checksums, unpinned repositories | Add `integrity`, lock files; use `--nofetch`, `--distdir`, or `bazel vendor` |
| Every build re-runs a step | Action depends on `--stamp`, timestamps, or volatile env vars | Remove volatile inputs, disable stamping for non-release targets |
| Slow analysis phase | Large `glob()` calls, deep `depset` flattening, complex macros | Profile with `--profile`; avoid `depset.to_list()` in rules |
| Toolchain resolution failure | Missing `register_toolchains` or wrong constraints | `bazel build --toolchain_resolution_debug='.*' //target` |
| Cross-compiled tests fail to run | Test runs on execution platform, wrong architecture | Use `--run_under` with an emulator, or run on-target |
| Memory pressure during builds | Too many parallel C++ compiles or links | Lower `--jobs`, use `--local_resources` (or `--local_ram_resources`) |
| `bazel-*` symlinks confuse IDEs | Convenience symlinks in the source tree | Add to `.gitignore`; use `--symlink_prefix` or `--experimental_convenience_symlinks=ignore` |

### Practical Exercise

**Example**: hermetic host build, cross build, and cache verification

```bash
# 1. Host debug build and tests
bazel build //motion/... --config=debug
bazel test //motion/... --test_output=errors

# 2. Cross build for the robot's aarch64 computer
bazel build //motion:controller --config=release --config=arm64

# 3. Verify the action environment is minimal
bazel aquery '//motion:controller' --output=text | grep -i "environment"

# 4. Check reproducibility across a clean build
bazel build //motion:controller --config=release --nostamp
sha256sum bazel-bin/motion/controller > first.sha
bazel clean --expunge
bazel build //motion:controller --config=release --nostamp
sha256sum -c first.sha

# 5. Impact analysis: which tests depend on the PID library?
bazel query 'kind(".*_test", rdeps(//..., //motion:pid))'

# 6. Diagnose cache behavior
bazel build //... --config=ci --execution_log_json_file=/tmp/exec1.json
```

**Output** (abbreviated)

```text
INFO: Analyzed target //motion:controller (0 packages loaded, 0 targets configured).
INFO: Found 1 target...
Target //motion:controller up-to-date:
  bazel-bin/motion/controller
INFO: Elapsed time: 4.812s, Critical Path: 2.10s
INFO: 14 processes: 9 internal, 5 linux-sandbox.
INFO: Build completed successfully, 14 total actions

bazel-bin/motion/controller: OK
```

Timings, process counts, and messages differ by Bazel version and machine.

### Migration Strategy From Existing Build Systems

1. **Inventory** the current build: languages, third-party dependencies, code generators, and platforms.
2. **Start with a leaf library and its tests**, building them with Bazel alongside the existing build.
3. **Introduce a hermetic toolchain early**, before many targets exist, so the cache key stabilizes.
4. **Wrap third-party code** with pinned archives and `BUILD` overlays (or use BCR modules where available).
5. **Add CI with a remote cache** and measure hit rates before adding remote execution.
6. **Migrate by dependency order**, using `bazel query` to track remaining edges to the old system.
7. **Retire the old build** only when all supported platforms and release artifacts are produced by Bazel.

**Conclusion**

Bazel provides the mechanisms for correct, incremental, and scalable builds: explicit dependency graphs, sandboxed actions, content-addressed caching, platform-aware toolchain resolution, and optional remote execution. Hermeticity is the discipline that makes those mechanisms pay off: pinned toolchains and dependencies, controlled action environments, and declared inputs. For robotics and automation software, this yields reproducible binaries across workstations, CI, simulators, and robot hardware, along with fast multi-language builds in large monorepos. The trade-off is added configuration effort and a steeper learning curve compared with lighter generators such as Meson or CMake.

**Related Topics**

- Bazelisk and version management
- Bazel Central Registry (BCR) and bzlmod module extensions
- Writing Starlark rules, aspects, and transitions
- Hermetic C++ toolchains (LLVM-based, sysroots, `toolchains_llvm`)
- Embedded firmware builds with Bazel (linker scripts, `objcopy`, flashing rules)
- Remote Execution API, BuildBuddy, EngFlow, and self-hosted caches (for example, `bazel-remote`)
- OCI image and package-building rules for robot deployment
- Bazel and ROS 2 integration approaches
- Reproducible builds verification and `diffoscope`
- Sanitizers, coverage, and fuzzing integration under Bazel
- Build performance profiling and execution log analysis
- Comparison with Buck2, Pants, and Nix-based hermetic builds