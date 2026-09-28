## ros2 doctor and Environment Diagnostics

### Overview

`ros2 doctor` is ROS2's built-in environment health-check tool, running a series of automated checks against the local ROS2 installation, environment variables, network configuration, and package consistency, then reporting warnings or errors for anything found suspicious. It is distinct from the graph-introspection tools covered in prior material (`ros2 node info`, `ros2 topic info --verbose`) in that it validates the *environment and installation* rather than the *live running system's communication behavior* — the two are complementary first steps for different classes of problems. This section covers `ros2 doctor`'s check categories, report generation, and how it fits into a broader troubleshooting workflow alongside graph-level introspection.

### Basic Usage

**Example**

```bash
ros2 doctor
```

**Example output (abbreviated)**



```
Check network configuration...
    Failed  DomainId can only be 0 to 232.
Check middleware...
    Passed
Check packages...
    Passed
Check platform...
    Passed
Check ROS 2 information...
    Passed
Check topic...
    Passed

Found 1 error or warning
```

**Key Points**

- A "Passed" result across all default check categories does not guarantee the running *system's* communication is correct — `ros2 doctor` validates environment and installation-level concerns (is the `ROS_DOMAIN_ID` valid, are core packages present, is the middleware library found), not application-level graph problems (a QoS mismatch between two specific nodes, for instance), which remain the province of the graph-introspection tools from prior material.
- `ros2 doctor` and its alias `ros2 wtf` are functionally identical; the alias exists purely as a memorable shorthand for frustrated troubleshooting sessions, a detail occasionally noted in ROS2 community discussion as a light touch of the tool's design.

### Report Mode

**Example**

```bash
ros2 doctor --report
```

**Example output (abbreviated)**



```
NETWORK CONFIGURATION
    interface name         : lo
    ip address             : 127.0.0.1
    ...
PLATFORM INFORMATION
    system                 : Linux
    platform info          : Linux-6.2.0-...
    release                : 6.2.0
    processor              : x86_64
ROS 2 INFORMATION
    distribution name      : jazzy
    distribution type      : ros2
    distribution status    : active
    release platforms      : {'ubuntu': ['noble']}
```

**Key Points**

- `--report` prints detailed diagnostic data for every check category regardless of pass/fail status, rather than only surfacing failures — useful when filing a bug report, asking for help in a community forum, or comparing configuration details between a working machine and a problematic one, since it produces a comprehensive, shareable environment snapshot in one command.
- The output format is intentionally plain-text and readable rather than structured (JSON/YAML), reflecting its primary use case as human-readable diagnostic output rather than a machine-parseable API — [Unverified] whether a structured output format option exists or is planned should be checked against current documentation if programmatic consumption of this data is genuinely needed.

### Check Categories

| Category | What It Validates |
| --- | --- |
| **Network configuration** | `ROS_DOMAIN_ID` validity (must be within the valid range), network interface presence, multicast capability where relevant |
| **Middleware** | Whether the configured RMW (ROS Middleware) implementation is installed and locatable |
| **Packages** | Consistency of installed ROS2 packages, detecting certain classes of broken or incomplete installations |
| **Platform** | OS, architecture, and platform compatibility with the installed ROS2 distribution |
| **ROS 2 information** | Distribution name, active status, and general installation metadata |
| **Topic** (when run against a live system) | Whether topics are discoverable and reachable, at a basic connectivity level |

**Key Points**

- The exact set of check categories, and the depth of each check, [Inference] has evolved across ROS2 distributions as the tool has matured — the categories above reflect commonly documented checks, but the authoritative current list for a specific distribution is best confirmed via `ros2 doctor --help` or the distribution's own release notes, since this is an area of the tooling that has seen incremental additions.

### Where `ros2 doctor` Fits in a Troubleshooting Workflow

```mermaid
flowchart TD
    A["Something isn't working"] --> B{"Is this a fresh install,<br/>a new machine, or after a system update?"}
    B -->|Yes| C["Run ros2 doctor first:<br/>rule out environment/installation issues"]
    B -->|No, system was working before| D["Skip straight to graph introspection:<br/>ros2 node info, ros2 topic info --verbose"]
    C -->|Doctor reports issues| E["Fix reported environment/config issues"]
    C -->|Doctor passes cleanly| D
    D --> F["Follow the graph-diagnostic order of operations<br/>(list, echo, QoS, domain, namespace)"]
```

**Key Points**

- `ros2 doctor` is most valuably run as a *first* diagnostic step specifically when the suspected problem category is environmental — a fresh OS install, a new development machine, after a distribution upgrade, or after unusual `apt`/dependency changes — since these are exactly the conditions its checks target (locale, repository setup, middleware presence, domain ID validity), several of which were covered as manual verification steps in prior Installation material.
- For a system that was previously working correctly and has since developed a specific communication problem (two particular nodes not talking), graph-level introspection tools are the more directly relevant starting point, since `ros2 doctor`'s checks are unlikely to catch an application-level QoS mismatch or a namespace/remap typo — these are graph-configuration issues, not environment issues.

### Interpreting Common `ros2 doctor` Findings

**Example — an invalid `ROS_DOMAIN_ID`**



```
Check network configuration...
    Failed  DomainId can only be 0 to 232.
```

**Key Points**

- This specific failure directly reflects the `ROS_DOMAIN_ID` valid-range constraint referenced in prior Installation and Nodes/Graph material — a value outside `0`–`232` (the valid range for the default RMW implementations, though [Unverified] the exact upper bound can vary slightly depending on the specific DDS vendor in use) is caught here rather than manifesting as a more confusing downstream discovery failure.

**Example — a missing or misconfigured RMW implementation**



```
Check middleware...
    Failed  No RMW implementation found
```

**Key Points**

- This finding typically indicates either an incomplete ROS2 installation (a desktop/base variant install that didn't pull in the expected middleware package) or an `RMW_IMPLEMENTATION` environment variable pointing to a middleware package that isn't actually installed — cross-referencing this finding against the `--report` output's middleware section and the actual `apt list --installed | grep rmw` state on the machine is the standard next diagnostic step.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `ros2 doctor` passes cleanly but a specific two-node communication problem persists | The problem is graph/application-level (QoS mismatch, namespace issue), outside `ros2 doctor`'s check scope | Move to graph-introspection tools (`ros2 node info`, `ros2 topic info --verbose`) rather than expecting `ros2 doctor` to catch this class of issue |
| `ros2 doctor` reports a domain ID error after copy-pasting an environment setup from elsewhere | `ROS_DOMAIN_ID` set outside the valid range, often from a typo or an outdated example | Set `ROS_DOMAIN_ID` to a value within the valid range documented for the RMW implementation in use |
| Middleware check fails after a partial or interrupted installation | Desktop/base ROS2 variant didn't fully install, or was interrupted mid-`apt install` | Re-run the installation steps from prior Installation material, verifying `ros-<distro>-desktop` (or the intended variant) completed successfully |
| `--report` output omitted when filing a bug report or forum question | Only `ros2 doctor`'s pass/fail summary shared, without the detailed environment snapshot | Include `ros2 doctor --report` output when asking for help, giving responders the full environment context in one paste |
| Assuming `ros2 doctor` validates the live running graph's communication correctness | Misunderstanding the tool's scope as covering application-level graph behavior | Recognize `ros2 doctor` as an environment/installation check, not a graph-behavior validator |

**Related Topics**

- **Installing and Verifying ROS2: Locale, Repository, and Middleware Setup**
- **Inspecting Nodes, Topics, and Services: Graph-Level Diagnostic Workflow**
- **`ROS_DOMAIN_ID` and Discovery Server Configuration**
- **RMW Implementations: Fast DDS, Cyclone DDS, and Selection Criteria**
- **`ros2 bag`: Capturing System State for Offline Diagnosis**