## Shell Scripting for Robotics Workflows


### Overview

Robotics development involves frequent, repetitive shell operations — sourcing environments, launching multi-node systems, managing `colcon` builds, and orchestrating hardware bring-up sequences. Bash scripting is the standard glue for these tasks in ROS2 workflows, since the underlying tooling (`colcon`, `ros2`, `rosdep`) is itself CLI-first. This section covers environment-sourcing patterns, workspace automation scripts, launch orchestration helpers, and defensive scripting practices specific to robotics contexts.

### Environment Sourcing Patterns

The most common scripting need in ROS2 is reliably sourcing layered environments — the base distribution, then one or more workspace overlays — since sourcing order determines which package versions resolve when a name exists in multiple overlays.

**Example — a robust environment setup script**

```bash
#!/usr/bin/env bash
set -euo pipefail

ROS_DISTRO_NAME="jazzy"
WORKSPACE_DIR="${HOME}/robot_ws"

# Source base distribution
if [ -f "/opt/ros/${ROS_DISTRO_NAME}/setup.bash" ]; then
    source "/opt/ros/${ROS_DISTRO_NAME}/setup.bash"
else
    echo "ERROR: ROS2 ${ROS_DISTRO_NAME} not found at expected path" >&2
    exit 1
fi

# Source workspace overlay if built
if [ -f "${WORKSPACE_DIR}/install/setup.bash" ]; then
    source "${WORKSPACE_DIR}/install/setup.bash"
else
    echo "WARNING: workspace overlay not built; run colcon build first" >&2
fi

export ROS_DOMAIN_ID=42
```

**Key Points**

- `set -euo pipefail` causes the script to exit on any unhandled error, treat unset variables as errors, and propagate failures through pipelines — standard defensive practice, since a silently-failed `source` leaves a shell that looks functional but resolves no ROS2 packages.
- Sourcing must occur in the *current* shell context (`source script.sh`, not `./script.sh` or `bash script.sh`), because a script executed as a subprocess cannot export environment variables back to the calling shell. This is a frequent point of confusion for newcomers.
- Setting `ROS_DOMAIN_ID` per-robot (or per-lab-network) prevents unintended cross-talk between independent ROS2 graphs sharing the same physical network.

### Multi-Terminal Launch Orchestration

Bringing up a robot stack often requires multiple long-running processes (driver nodes, perception, planning, visualization) that historically required separate terminals. Scripts commonly wrap this using terminal multiplexers.

**Example — `tmux`-based orchestration script**

```bash
#!/usr/bin/env bash
set -euo pipefail

SESSION="robot_stack"

tmux new-session -d -s "$SESSION" -n main

tmux send-keys -t "$SESSION":main "source ~/robot_ws/install/setup.bash && ros2 launch my_robot_bringup driver.launch.py" C-m
tmux split-window -h -t "$SESSION":main
tmux send-keys -t "$SESSION":main "source ~/robot_ws/install/setup.bash && ros2 launch my_robot_bringup perception.launch.py" C-m
tmux split-window -v -t "$SESSION":main
tmux send-keys -t "$SESSION":main "source ~/robot_ws/install/setup.bash && rviz2" C-m

tmux attach-session -t "$SESSION"
```

**Key Points**

- `tmux` panes persist independently of an SSH session disconnecting — relevant for onboard robot computers accessed remotely, since a dropped connection would otherwise `SIGHUP` all child processes.
- For production deployments, `ros2 launch` XML/Python launch files are generally preferred over ad-hoc shell orchestration, since launch files provide structured process lifecycle management (respawn, shutdown ordering, substitution of parameters); shell/`tmux` orchestration is better suited to development-time convenience than to deployed systems.

### Workspace Build Automation

**Example — clean rebuild script with selective package targeting**

```bash
#!/usr/bin/env bash
set -euo pipefail

cd "${HOME}/robot_ws"

if [ "${1:-}" == "--clean" ]; then
    echo "Removing build artifacts..."
    rm -rf build/ install/ log/
fi

rosdep install --from-paths src --ignore-src -r -y

colcon build \
    --symlink-install \
    --event-handlers console_direct+ \
    --cmake-args -DCMAKE_BUILD_TYPE=Release

echo "Build complete. Source with: source install/setup.bash"
```

**Key Points**

- `${1:-}` safely handles the case where no argument is passed, avoiding an "unbound variable" error under `set -u`.
- `-DCMAKE_BUILD_TYPE=Release` is commonly parameterized in scripts since debug builds (default, unoptimized) can be substantially slower for computation-heavy nodes; scripts often expose `--debug`/`--release` flags rather than hardcoding one.

### Parameter and Argument Handling for Node Launch Scripts

Wrapper scripts frequently need to pass structured arguments through to `ros2 run` or `ros2 launch`, respecting ROS2's argument remapping syntax.

**Example**

```bash
#!/usr/bin/env bash
set -euo pipefail

ROBOT_NAME="${1:?Usage: $0 <robot_name> <config_file>}"
CONFIG_FILE="${2:?Usage: $0 <robot_name> <config_file>}"

ros2 launch my_robot_bringup robot.launch.py \
    robot_name:="${ROBOT_NAME}" \
    params_file:="${CONFIG_FILE}"
```

The `${VAR:?message}` parameter-expansion form causes the script to abort with a clear message if a required positional argument is missing, rather than proceeding with an empty or unintended value — important in robotics scripting where a missing parameter (e.g., an empty `robot_name`) may silently launch nodes into the default/wrong namespace.

### Health-Check and Wait-For-Ready Patterns

Because ROS2 nodes take a nonzero, variable amount of time to initialize (particularly with DDS discovery), scripts that chain dependent operations often need to wait for a node or topic to become available rather than using a fixed `sleep`.

**Example — waiting for a topic before proceeding**

```bash
#!/usr/bin/env bash
set -euo pipefail

TOPIC="/camera/image_raw"
TIMEOUT=30
ELAPSED=0

echo "Waiting for topic ${TOPIC}..."
while ! ros2 topic list | grep -q "^${TOPIC}$"; do
    sleep 1
    ELAPSED=$((ELAPSED + 1))
    if [ "$ELAPSED" -ge "$TIMEOUT" ]; then
        echo "ERROR: Timed out waiting for ${TOPIC}" >&2
        exit 1
    fi
done

echo "Topic ${TOPIC} is available."
```

[Inference] Fixed-duration `sleep`-based waits are a common anti-pattern in robotics bring-up scripts because node startup time varies with system load, sensor initialization, and DDS discovery latency — a polling loop with timeout is more robust, though it does not guarantee the *publisher* is actively producing data, only that the topic has been advertised.

### Logging and Output Capture

**Example — timestamped log capture for a launch session**

```bash
#!/usr/bin/env bash
set -euo pipefail

LOG_DIR="${HOME}/robot_logs"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
mkdir -p "$LOG_DIR"

ros2 launch my_robot_bringup full_stack.launch.py \
    2>&1 | tee "${LOG_DIR}/session_${TIMESTAMP}.log"
```

Redirecting `2>&1` before piping to `tee` ensures both stdout and stderr are captured to the log file while still displaying live in the terminal — useful for post-incident diagnosis of field-test runs, since `ros2 launch` output alone may not surface all node-level stderr without this redirection.

### Script Workflow Overview

```mermaid
flowchart TD
    A[Invoke script] --> B[set -euo pipefail]
    B --> C[Source base ROS2 distro]
    C --> D{Overlay built?}
    D -->|Yes| E[Source workspace overlay]
    D -->|No| F[Warn and continue or exit]
    E --> G[Validate required args]
    F --> G
    G --> H[Run rosdep / colcon build if needed]
    H --> I[Launch nodes via ros2 launch / tmux]
    I --> J[Poll for topic/node readiness]
    J --> K[Proceed with dependent operations]
```

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Script "succeeds" but `ros2` commands not found afterward | Script run with `./script.sh` instead of `source script.sh` | Source the script in the calling shell, or `exec bash` at script end for a persistent sub-shell |
| Intermittent "topic not found" errors right after launch | Fixed `sleep N` too short for DDS discovery under load | Replace with a polling wait-loop with timeout |
| Script behaves differently in cron/systemd than interactively | Missing environment (`ROS_DOMAIN_ID`, `PYTHONPATH`) not set in non-interactive shell | Explicitly source setup scripts and export variables inside the script itself; don't rely on `.bashrc` |
| `rm -rf build/ install/ log/` accidentally run from wrong directory | Script not enforcing `cd` to expected workspace root, or no confirmation on destructive flag | `cd` to an explicit, validated path at script start; guard destructive operations behind explicit flags |

**Next Steps**

- **`ros2 launch` Python Launch Files vs XML Launch Files**
- **Using `systemd` Services for Persistent Robot Bring-Up**
- **`ros2 bag record`/`play` Automation for Data Collection Pipelines**
- **Writing Idempotent Setup Scripts for Multi-Robot Fleets**
- **Integrating Shell Automation with CI (GitHub Actions, Jenkins) for ROS2 Packages**