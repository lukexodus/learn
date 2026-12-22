## Shell Scripting and Build Automation


Shell scripting and build automation glue together the toolchains, simulators, deployment steps, and test runs that make up a robotics and automation workflow. The shell (typically Bash on Linux, with POSIX `sh`, Zsh, and PowerShell as alternatives) orchestrates compilers, package managers, container runtimes, flashing tools, and ROS 2 commands. Build systems (Make, CMake, Ninja, colcon, Bazel) turn source into artifacts reproducibly, and CI/CD platforms run them automatically. Command flags, default shell versions, and tool behavior vary across distributions and releases, so verify against the `man` pages and documentation of the versions installed on your target systems.

### Role in Robotics and Automation

**Key Points**

- **Toolchain orchestration:** Cross-compilers, flashing tools (`openocd`, `esptool.py`), and simulators are usually driven from scripts.
- **Environment setup:** Sourcing ROS 2 workspaces, activating virtual environments, exporting `PATH`, `LD_LIBRARY_PATH`, and `ROS_DOMAIN_ID`.
- **Repeatable builds:** Scripts and build files encode the exact steps so any developer or CI runner can reproduce an artifact.
- **Deployment and operations:** Provisioning robots, installing services with `systemd`, rotating logs, and updating software over SSH.
- **Trade-offs:** Shell is excellent for gluing programs together, but weak at data structures, error handling, and portability. Complex logic is better written in Python or a compiled language.

```mermaid
flowchart LR
    A[Source commit] --> B[CI trigger]
    B --> C[Setup env / cache deps]
    C --> D[Lint + static analysis]
    D --> E[Build: CMake / colcon / Make]
    E --> F[Unit + integration tests]
    F --> G[Package: deb / container / firmware image]
    G --> H[Publish artifact]
    H --> I[Deploy / flash to robot]
    I --> J[Health check + rollback]
```

### Shell Fundamentals

#### Choosing a Shell and Shebang

| Shell | Notes |
| --- | --- |
| `sh` (POSIX) | Most portable; minimal features; on Debian/Ubuntu `/bin/sh` is commonly `dash` |
| Bash | Default on many Linux distributions; arrays, `[[ ]]`, process substitution |
| Zsh | Default interactive shell on recent macOS; largely Bash-like scripting |
| PowerShell | Object-based pipeline; common on Windows automation |
| BusyBox `ash` | Frequent on embedded Linux images with limited storage |

```bash
#!/usr/bin/env bash
# Use env so the interpreter is found via PATH
```

Bash-specific features (arrays, `[[ ]]`, `${var,,}`) fail under `sh` or BusyBox `ash`. Choose the shebang to match the features you use.

#### Variables, Quoting, and Expansion

```bash
name="robot-01"
count=3
echo "Deploying to $name ($count units)"     # double quotes: variables expand
echo 'Literal $name'                          # single quotes: no expansion

path="${HOME}/ws/src"                         # braces delimit names
default="${ROBOT_IP:-192.168.1.10}"           # use default if unset or empty
required="${ROBOT_ID:?ROBOT_ID must be set}"  # abort with message if unset

file="firmware_v1.2.3.bin"
echo "${file%.bin}"      # strip suffix  -> firmware_v1.2.3
echo "${file##*_}"       # strip longest prefix up to _ -> v1.2.3.bin
echo "${#file}"          # length
```

**Key Points**

- **Always quote variable expansions** (`"$var"`) to prevent word splitting and glob expansion, especially with paths containing spaces.
- Unquoted expansions are a leading source of bugs, including accidental deletion of the wrong files.
- Variables are untyped strings; arithmetic uses `$(( ))`.

```bash
total=$(( count * 2 + 1 ))
(( total > 5 )) && echo "large"
```

#### Arrays and Associative Arrays (Bash)

```bash
targets=("arm64" "armhf" "amd64")
for t in "${targets[@]}"; do
    echo "Building for $t"
done

declare -A ip_of=( [robot-01]=10.0.0.11 [robot-02]=10.0.0.12 )   # Bash 4+
for id in "${!ip_of[@]}"; do
    echo "$id -> ${ip_of[$id]}"
done
```

Associative arrays require Bash 4 or later; the default Bash on macOS is 3.2 unless upgraded.

#### Conditionals and Tests

```bash
if [[ -f "$config" && -r "$config" ]]; then
    echo "config found"
elif [[ -d "$config" ]]; then
    echo "expected file, got directory" >&2
else
    echo "missing config" >&2
    exit 1
fi

case "$1" in
    build)  do_build ;;
    flash)  do_flash ;;
    test|check) do_test ;;
    *) echo "usage: $0 {build|flash|test}" >&2; exit 2 ;;
esac
```

| Test | Meaning |
| --- | --- |
| `-f file` | Regular file exists |
| `-d dir` | Directory exists |
| `-x file` | File is executable |
| `-z str` / `-n str` | String empty / non-empty |
| `a -eq b` (in `[ ]`) | Integer equality |
| `[[ $s == pat* ]]` | Glob pattern match (Bash) |
| `[[ $s =~ regex ]]` | Regular expression match (Bash) |

#### Loops and Functions

```bash
for f in src/*.c; do
    [[ -e "$f" ]] || continue         # handle no-match case
    gcc -c "$f" -o "build/$(basename "${f%.c}").o"
done

while IFS= read -r line; do
    echo "device: $line"
done < devices.txt

retry() {
    local max=$1; shift
    local n=1
    until "$@"; do
        if (( n >= max )); then
            echo "failed after $n attempts: $*" >&2
            return 1
        fi
        sleep $(( 2 ** n ))
        (( n++ ))
    done
}

retry 5 ssh robot-01 'systemctl is-active fleet-agent'
```

**Key Points**

- Use `local` for function variables to avoid leaking into global scope.
- Functions return an **exit status** (0-255), not values; return data by printing to stdout or setting a variable.
- `read -r` prevents backslash interpretation, and `IFS=` preserves leading and trailing whitespace.

### Exit Codes, Pipes, and Redirection

Every command returns an exit status: `0` means success, non-zero indicates failure (specific values are program-defined). `$?` holds the last status.

```bash
command > out.txt          # redirect stdout, overwrite
command >> out.txt         # append
command 2> err.txt         # redirect stderr
command > all.txt 2>&1     # stdout and stderr to the same file
command &> all.txt         # Bash shorthand for the above
command < input.txt
a | b | c                  # pipeline
diff <(sort a.txt) <(sort b.txt)   # process substitution (Bash)
cat <<'EOF' > config.yaml          # here-document, quoted delimiter = no expansion
port: 8080
EOF
```

By default, a pipeline's exit status is that of the **last** command, which can hide failures earlier in the pipe. See `pipefail` below.

### Robust Scripting: Strict Mode and Cleanup

```bash
#!/usr/bin/env bash
set -Eeuo pipefail
IFS=$'\n\t'

tmpdir="$(mktemp -d)"
cleanup() { rm -rf "$tmpdir"; }
trap cleanup EXIT
trap 'echo "error on line $LINENO" >&2' ERR
```

| Option | Effect |
| --- | --- |
| `set -e` | Exit when a command fails (with several exceptions, such as commands in `if` conditions and `&&`/` |
| `set -u` | Treat unset variables as errors |
| `set -o pipefail` | Pipeline fails if any stage fails |
| `set -E` | ERR trap is inherited by functions and subshells |
| `set -x` | Trace commands as they execute (useful for debugging; may leak secrets into logs) |

**Key Points**

- `set -e` has subtle semantics and does not catch every failure; explicit checks (`|| exit 1`, `if ! cmd; then ...`) are more predictable for critical steps.
- `trap ... EXIT` runs cleanup on normal exit and on most error exits, but not on `SIGKILL`.
- Use `mktemp` for temporary files rather than predictable names in `/tmp`.
- Send diagnostics to stderr (`>&2`), and keep stdout for data that other programs may consume.

### Argument Parsing and Usage

```bash
usage() {
    cat <<EOF
Usage: ${0##*/} [-t target] [-j jobs] [-c] [-h]
  -t  target architecture (default: amd64)
  -j  parallel jobs (default: number of CPUs)
  -c  clean build directory first
  -h  show this help
EOF
}

target="amd64"; jobs="$(nproc)"; clean=0
while getopts ":t:j:ch" opt; do
    case "$opt" in
        t) target="$OPTARG" ;;
        j) jobs="$OPTARG" ;;
        c) clean=1 ;;
        h) usage; exit 0 ;;
        :) echo "option -$OPTARG needs an argument" >&2; usage; exit 2 ;;
        \?) echo "unknown option -$OPTARG" >&2; usage; exit 2 ;;
    esac
done
shift $((OPTIND - 1))
```

`nproc` is a GNU coreutils command; on macOS use `sysctl -n hw.ncpu`. `getopts` handles short options only; long options require manual parsing or the external `getopt` (whose behavior differs between implementations).

### Text Processing and Data Extraction

| Tool | Typical use |
| --- | --- |
| `grep`, `rg` | Search text |
| `sed` | Stream editing, substitutions |
| `awk` | Column-oriented processing and reports |
| `cut`, `sort`, `uniq`, `tr` | Field extraction and normalization |
| `jq` | Query and transform JSON |
| `yq` | Query and transform YAML (multiple incompatible implementations exist; check which one is installed) |
| `xargs`, `parallel` | Run commands over lists, optionally in parallel |
| `find` | Locate files by name, time, size, type |

```bash
# Count error lines per node in robot logs
grep -h "ERROR" logs/*.log | awk '{print $3}' | sort | uniq -c | sort -rn | head

# Extract a field from JSON
version="$(jq -r '.firmware.version' status.json)"

# Delete build outputs older than 7 days safely (null-delimited)
find build -type f -name '*.o' -mtime +7 -print0 | xargs -0 rm -f

# Run 4 jobs in parallel
printf '%s\n' robot-{01..08} | xargs -P4 -I{} ssh {} 'uptime'
```

**Key Points**

- Use `-print0` with `xargs -0` for filenames that may contain spaces or newlines.
- `sed -i` syntax differs between GNU and BSD/macOS (`sed -i ''` on BSD).
- Prefer `jq`/`yq` over regex when parsing structured data.

### Build Automation with Make

Make builds targets from prerequisites using timestamps, rebuilding only what changed.

```plaintext
# Makefile
CC      := gcc
CFLAGS  := -std=c11 -O2 -Wall -Wextra
BUILD   := build
SRCS    := $(wildcard src/*.c)
OBJS    := $(patsubst src/%.c,$(BUILD)/%.o,$(SRCS))
DEPS    := $(OBJS:.o=.d)
TARGET  := $(BUILD)/controller

.PHONY: all clean test flash

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@

$(BUILD)/%.o: src/%.c | $(BUILD)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

$(BUILD):
	mkdir -p $@

test: $(TARGET)
	./tests/run_tests.sh

clean:
	rm -rf $(BUILD)

-include $(DEPS)
```

| Symbol | Meaning |
| --- | --- |
| `$@` | Target name |
| `$<` | First prerequisite |
| `$^` | All prerequisites |
| `%` | Pattern-rule wildcard |
| `.PHONY` | Targets that are actions, not files |
| `-MMD -MP` | Generate header-dependency files (GCC/Clang) |

**Key Points**

- **Recipe lines must begin with a TAB character** in standard Make (unless `.RECIPEPREFIX` is set).
- Build with parallelism: `make -j"$(nproc)"`.
- Make is also commonly used as a task runner (`make lint`, `make docker`), where `.PHONY` is important.
- Alternatives include `just`, `task` (Taskfile), and Ninja (a lower-level, speed-focused build executor typically generated by CMake or Meson).

### CMake

CMake is a **meta-build system** that generates native build files (Makefiles, Ninja) and is the standard for C/C++ robotics projects, including ROS 2 packages (`ament_cmake`).

```plaintext
cmake_minimum_required(VERSION 3.16)
project(motor_driver LANGUAGES C CXX VERSION 1.0.0)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_library(driver src/driver.cpp)
target_include_directories(driver PUBLIC include)
target_compile_options(driver PRIVATE -Wall -Wextra)

add_executable(motor_node src/main.cpp)
target_link_libraries(motor_node PRIVATE driver)

enable_testing()
add_executable(driver_tests tests/test_driver.cpp)
target_link_libraries(driver_tests PRIVATE driver)
add_test(NAME driver_tests COMMAND driver_tests)

install(TARGETS motor_node RUNTIME DESTINATION bin)
```

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
ctest --test-dir build --output-on-failure
cmake --install build --prefix /opt/robot
```

**Key Points**

- Use **target-based** commands (`target_link_libraries`, `target_include_directories`) instead of directory-wide variables.
- Out-of-source builds (`-B build`) keep the source tree clean.
- `compile_commands.json` feeds tools such as `clang-tidy` and language servers.
- **Toolchain files** enable cross-compilation: `-DCMAKE_TOOLCHAIN_FILE=arm-toolchain.cmake`.
- `FetchContent`, `find_package`, and package managers (Conan, vcpkg) manage dependencies; the best choice depends on your project and deployment constraints.

#### Cross-Compilation Toolchain File

```plaintext
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)
set(CMAKE_FIND_ROOT_PATH /opt/sysroots/aarch64)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
```

Compiler triplets and sysroot layouts depend on your distribution and SDK.

### ROS 2 Build Workflow with colcon

`colcon` builds multiple packages in a workspace and resolves inter-package dependencies.

```bash
source /opt/ros/humble/setup.bash        # distribution name is an example; use yours
rosdep update
rosdep install --from-paths src --ignore-src -r -y

colcon build --symlink-install \
    --cmake-args -DCMAKE_BUILD_TYPE=Release \
    --parallel-workers "$(nproc)"

colcon test
colcon test-result --verbose

source install/setup.bash
ros2 launch my_robot bringup.launch.py
```

```mermaid
flowchart TD
    A[ros workspace/] --> B[src/ packages]
    B --> C[colcon build]
    C --> D[build/ intermediates]
    C --> E[install/ artifacts + setup.bash]
    C --> F[log/ build logs]
    E --> G[source install/setup.bash]
    G --> H[ros2 run / launch]
```

**Key Points**

- `--symlink-install` lets edits to Python files and resource files take effect without rebuilding (for packages that support it).
- Sourcing order matters: source the underlay (`/opt/ros/<distro>`) before building, and the overlay (`install/setup.bash`) after.
- Sourcing scripts modify the current shell; run them with `source` (or `.`), not as a subprocess.
- Avoid mixing shells (`setup.bash` vs `setup.zsh`) to prevent environment inconsistencies.

### Example: A Complete Build-and-Test Script

```bash
#!/usr/bin/env bash
# build.sh - configure, build, and test a CMake project
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${BUILD_DIR:-$SCRIPT_DIR/build}"
BUILD_TYPE="${BUILD_TYPE:-Release}"
JOBS="${JOBS:-$(nproc 2>/dev/null || echo 4)}"

log()  { printf '[%(%H:%M:%S)T] %s\n' -1 "$*"; }
die()  { printf 'error: %s\n' "$*" >&2; exit 1; }

command -v cmake >/dev/null || die "cmake not found"
command -v ninja >/dev/null || die "ninja not found"

log "Configuring ($BUILD_TYPE)"
cmake -S "$SCRIPT_DIR" -B "$BUILD_DIR" -G Ninja \
      -DCMAKE_BUILD_TYPE="$BUILD_TYPE"

log "Building with $JOBS jobs"
cmake --build "$BUILD_DIR" --parallel "$JOBS"

log "Running tests"
ctest --test-dir "$BUILD_DIR" --output-on-failure

log "Done"
```

**Output**

```plaintext
[14:02:11] Configuring (Release)
[14:02:12] Building with 8 jobs
[14:02:31] Running tests
100% tests passed, 0 tests failed out of 12
[14:02:34] Done
```

The output is illustrative; timestamps, job counts, and test totals depend on the project and machine. The `printf '%(fmt)T'` time format requires Bash 4.2 or later.

### Cross-Platform and Firmware Build Scripts

```bash
# Build and flash an ARM Cortex-M firmware image
set -Eeuo pipefail

cmake -S firmware -B build/fw -G Ninja \
      -DCMAKE_TOOLCHAIN_FILE=cmake/arm-none-eabi.cmake \
      -DCMAKE_BUILD_TYPE=MinSizeRel
cmake --build build/fw

arm-none-eabi-size build/fw/firmware.elf
arm-none-eabi-objcopy -O binary build/fw/firmware.elf build/fw/firmware.bin

openocd -f interface/stlink.cfg -f target/stm32f4x.cfg \
        -c "program build/fw/firmware.elf verify reset exit"
```

Interface and target configuration files depend on the debug probe and MCU; consult the OpenOCD documentation for your hardware.

### Remote Operations: SSH, rsync, and Fleet Deployment

```bash
#!/usr/bin/env bash
set -Eeuo pipefail

ROBOTS=(robot-01 robot-02 robot-03)
ARTIFACT="build/robot-agent"
REMOTE_DIR="/opt/robot"

deploy_one() {
    local host="$1"
    rsync -az --checksum "$ARTIFACT" "$host:$REMOTE_DIR/robot-agent.new"
    ssh "$host" "set -e
        mv $REMOTE_DIR/robot-agent $REMOTE_DIR/robot-agent.prev 2>/dev/null || true
        mv $REMOTE_DIR/robot-agent.new $REMOTE_DIR/robot-agent
        sudo systemctl restart robot-agent
        sleep 3
        systemctl is-active --quiet robot-agent"
}

for r in "${ROBOTS[@]}"; do
    if deploy_one "$r"; then
        echo "$r: ok"
    else
        echo "$r: FAILED, rolling back" >&2
        ssh "$r" "mv $REMOTE_DIR/robot-agent.prev $REMOTE_DIR/robot-agent && sudo systemctl restart robot-agent" || true
    fi
done
```

**Key Points**

- Use SSH keys (not passwords), `ssh-agent`, and host-key verification. Avoid disabling `StrictHostKeyChecking` in production.
- Deploy to a canary robot first, verify health, then proceed to the rest of the fleet.
- Keep the previous version to allow rollback; verify checksums or signatures of artifacts before installing.
- For larger fleets, configuration-management and orchestration tools (Ansible, Salt, Nomad, Kubernetes/k3s, balena, Mender) are generally more maintainable than ad hoc scripts.

### systemd Services for Robot Software

```plaintext
# /etc/systemd/system/robot-agent.service
[Unit]
Description=Robot Agent
After=network-online.target
Wants=network-online.target

[Service]
User=robot
ExecStart=/opt/robot/robot-agent --config /etc/robot/agent.yaml
Restart=on-failure
RestartSec=3
WatchdogSec=30
Environment=ROS_DOMAIN_ID=7
NoNewPrivileges=true

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now robot-agent
journalctl -u robot-agent -f
```

`WatchdogSec` requires the service to send periodic `sd_notify` keep-alives; otherwise systemd will treat it as failed. Available hardening directives vary by systemd version.

### Containers in Build Automation

```plaintext
# Dockerfile (multi-stage build for a ROS 2 node)
FROM ros:humble AS build
WORKDIR /ws
COPY src ./src
RUN . /opt/ros/humble/setup.sh && \
    rosdep install --from-paths src --ignore-src -r -y && \
    colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release

FROM ros:humble-ros-base
COPY --from=build /ws/install /ws/install
CMD ["bash", "-c", "source /ws/install/setup.bash && ros2 run my_pkg my_node"]
```

```bash
docker build -t registry.example.com/robot/my-node:1.0.0 .
docker buildx build --platform linux/arm64,linux/amd64 \
    -t registry.example.com/robot/my-node:1.0.0 --push .
```

**Key Points**

- Multi-stage builds keep compilers and source out of the runtime image.
- Pin base image versions or digests for reproducibility.
- Cross-architecture builds with `buildx` typically use QEMU emulation or native builders; emulated builds can be much slower.
- Dev containers give teams identical toolchains regardless of host OS.

### Continuous Integration and Delivery

```plaintext
# .github/workflows/build.yml (GitHub Actions example)
name: build
on: [push, pull_request]

jobs:
  build-test:
    runs-on: ubuntu-22.04
    container: ros:humble
    steps:
      - uses: actions/checkout@v4
      - name: Install dependencies
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths src --ignore-src -r -y
      - name: Build
        run: |
          . /opt/ros/humble/setup.sh
          colcon build --event-handlers console_direct+
      - name: Test
        run: |
          . /opt/ros/humble/setup.sh
          colcon test && colcon test-result --verbose
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: logs
          path: log/
```

Action versions, runner images, and syntax change over time; check the current platform documentation. Other systems include GitLab CI, Jenkins, Azure Pipelines, and Buildkite.

| CI concern | Practice |
| --- | --- |
| Speed | Cache dependencies and compiler output (`ccache`, `sccache`); use parallel jobs |
| Reproducibility | Pin toolchain versions; build in containers |
| Quality gates | Lint (`shellcheck`, `clang-tidy`), unit tests, sanitizers |
| Hardware testing | Self-hosted runners attached to real robots or HIL rigs |
| Secrets | Use the platform's secret store; never echo secrets |
| Artifacts | Version and sign firmware, packages, and images |

### Shell Script Quality: Linting, Formatting, and Testing

- **ShellCheck** statically analyzes scripts for quoting errors, portability problems, and common pitfalls: `shellcheck script.sh`.
- **shfmt** formats shell code consistently.
- **Bats** (Bash Automated Testing System) provides unit-style tests for shell scripts.

```bash
#!/usr/bin/env bats

@test "help exits with status 0" {
    run ./build.sh -h
    [ "$status" -eq 0 ]
    [[ "$output" == *"Usage"* ]]
}

@test "unknown flag fails" {
    run ./build.sh -z
    [ "$status" -eq 2 ]
}
```

```bash
shellcheck -x scripts/*.sh
shfmt -d -i 4 scripts/
bats tests/
```

### Security and Safety Considerations

**Key Points**

- **Quote everything** and validate inputs; unquoted variables in `rm -rf "$DIR/"` with an empty `DIR` can be destructive. Guard with `${DIR:?}`.
- **Avoid `eval`** and constructing commands from untrusted strings; use arrays to build argument lists.
- **Do not pipe remote downloads directly into a shell** (`curl ... | sudo bash`) in production automation without verifying integrity (checksums or signatures).
- Do not hard-code credentials; read from environment variables injected by a secret manager, and avoid `set -x` around sensitive commands.
- Run with least privilege; limit `sudo` to specific commands via `sudoers` rules.
- Create files with safe permissions (`umask 077`, `install -m 600`) for keys and tokens.
- Use `mktemp` and `trap` for temporary files, and avoid predictable paths.
- **Hardware-affecting scripts** (flashing, motor enable, actuator tests) should require explicit confirmation, check that the robot is in a safe state, and support a dry-run mode. Automation must not bypass hardware safety interlocks.

```bash
DRY_RUN="${DRY_RUN:-0}"
run() {
    if [[ "$DRY_RUN" == 1 ]]; then
        printf '[dry-run] %q ' "$@"; echo
    else
        "$@"
    fi
}

run openocd -f interface/stlink.cfg -f target/stm32f4x.cfg -c "program fw.elf verify reset exit"
```

### Portability and Idempotency

- Write scripts to be **idempotent**: running them twice yields the same end state (`mkdir -p`, `ln -sfn`, `apt-get install -y`, checking before appending to config files).
- Avoid Bashisms when targeting `sh`; test with `dash` or BusyBox where relevant.
- GNU vs BSD tool differences (`sed`, `date`, `readlink -f`, `stat`) matter when mixing Linux and macOS; detect the platform (`uname -s`) or use portable alternatives.
- On Windows, consider WSL2, Git Bash, or PowerShell equivalents; path and line-ending (`CRLF` vs `LF`) differences frequently break scripts. Enforce `LF` for shell scripts via `.gitattributes`.

```bash
# Idempotent config edit
grep -qxF 'export ROS_DOMAIN_ID=7' ~/.bashrc || echo 'export ROS_DOMAIN_ID=7' >> ~/.bashrc
```

### When to Move Beyond Shell

| Signal | Suggested alternative |
| --- | --- |
| Complex data structures, JSON manipulation, or heavy logic | Python |
| Cross-platform CLI distributed to users | Go, Rust, or Python |
| Large multi-language monorepo with incremental builds | Bazel, Buck2, or Pants |
| Fleet-scale provisioning and drift control | Ansible, Salt, or similar |
| Reproducible, hermetic dev environments | Nix, Docker, dev containers |
| Script exceeds a few hundred lines with branching logic | Refactor into a proper program with tests |

### Best Practices Checklist

- Start scripts with a correct shebang and `set -Eeuo pipefail` (understanding its limits).
- Quote all expansions; use arrays for argument lists; prefer `[[ ]]` in Bash.
- Provide `-h/--help`, meaningful exit codes, and messages on stderr.
- Use `trap` for cleanup and `mktemp` for temporary files.
- Make scripts idempotent and support dry-run for destructive or hardware-affecting actions.
- Lint with ShellCheck, format with shfmt, and test with Bats in CI.
- Use out-of-source, containerized, and pinned builds for reproducibility; cache with `ccache`.
- Prefer target-based CMake and `colcon` for ROS 2; keep build and deploy steps separate.
- Version, checksum, and sign artifacts; deploy canary-first with automatic rollback.
- Keep secrets out of scripts and logs; run with least privilege.
- Document required tools and versions, and fail early with clear messages when they are missing.

**Conclusion**

Shell scripting and build automation form the connective tissue of robotics and automation engineering. Bash and POSIX tooling orchestrate compilers, simulators, flashing tools, and remote operations; Make, CMake, Ninja, and colcon turn source into reproducible artifacts; containers and CI pipelines make those builds repeatable and testable at scale; and systemd, SSH, and orchestration tools carry them onto robots. Reliable automation depends on disciplined quoting, error handling, idempotency, pinned toolchains, linting and testing of the scripts themselves, and careful safeguards around any step that touches physical hardware. Tool options, defaults, and platform behavior differ across versions and operating systems and should be verified against the documentation for your environment.

**Related Topics**

- Bash Advanced Features (coprocesses, signal handling, `getopt`)
- CMake Presets, Toolchains, and Package Management (Conan, vcpkg)
- Bazel and Hermetic Builds for Robotics Monorepos
- ROS 2 Launch Files and Workspace Overlays
- Yocto and Buildroot for Embedded Linux Images
- Ansible and Infrastructure as Code for Robot Fleets
- GitHub Actions and GitLab CI Pipelines for Hardware-in-the-Loop Testing
- Nix and Reproducible Development Environments
- systemd Service Hardening and Watchdogs
- Software Supply Chain Security and Artifact Signing