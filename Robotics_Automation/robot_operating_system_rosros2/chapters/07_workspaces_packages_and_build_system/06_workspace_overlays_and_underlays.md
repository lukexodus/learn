## Workspace Overlays and Underlays

### Overview

Overlaying is the mechanism by which ROS2 allows multiple independent workspaces to coexist and layer on top of one another, with packages in a later-sourced workspace taking precedence over same-named packages in an earlier one. This is the architectural basis for the standard ROS2 pattern of building custom packages "on top of" a base distribution install without modifying or rebuilding the distribution itself.

The terminology: an **underlay** is a workspace sourced *before* another; an **overlay** is a workspace sourced *after*, whose packages shadow the underlay's for identically-named resources. A single environment can chain many layers — a system install underlaid by nothing, overlaid by a shared team workspace, itself overlaid by a personal development workspace.

### The Core Mechanism: AMENT_PREFIX_PATH

Overlaying is implemented entirely through the `AMENT_PREFIX_PATH` environment variable, an ordered, colon-separated list of installation prefixes. When a package or resource is looked up (via `ros2 run`, `find_package()`, or `ament_index` queries), every tool that resolves ROS2 resources walks this list **in order** and uses the **first match found**.

```mermaid
flowchart LR
    A["source /opt/ros/humble/setup.bash"] --> B["AMENT_PREFIX_PATH = /opt/ros/humble"]
    B --> C["source ~/team_ws/install/setup.bash"]
    C --> D["AMENT_PREFIX_PATH = ~/team_ws/install:/opt/ros/humble"]
    D --> E["source ~/dev_ws/install/setup.bash"]
    E --> F["AMENT_PREFIX_PATH = ~/dev_ws/install:~/team_ws/install:/opt/ros/humble"]
```

Each `setup.bash` **prepends** its own prefix to the existing value rather than replacing it — this prepend behavior is what makes later-sourced workspaces take priority, since path resolution scans left to right.

### Standard Overlay Setup

```bash
# Underlay: the base ROS2 distribution
source /opt/ros/humble/setup.bash

# Overlay: your workspace, built against that underlay
cd ~/ros2_ws
colcon build
source install/setup.bash
```

At this point, `~/ros2_ws/install` is prepended to `AMENT_PREFIX_PATH`. Any package unique to the workspace is now discoverable; any package sharing a name with one in `/opt/ros/humble` is shadowed by the workspace's version.

### Chained/Nested Overlays

Overlays can be stacked arbitrarily deep — a common pattern in teams with a shared "common" workspace and individual "feature" workspaces:

```bash
source /opt/ros/humble/setup.bash        # base distro (underlay)
source ~/common_ws/install/setup.bash    # shared team packages (overlay 1)
source ~/feature_ws/install/setup.bash   # personal in-progress work (overlay 2)
```

Each `setup.bash` internally sources its own dependency's `local_setup.bash` chain — `colcon`-generated `install/setup.bash` files automatically detect and re-source whatever underlay was active at build time via the `parent_prefix_path` marker recorded in `ament_index`, so a correctly built overlay does not require manually re-sourcing every ancestor underlay by hand, provided the same shell session originally built it against that underlay.

### Overlay Shadowing Behavior

If `~/ros2_ws/src/my_package` is a locally modified copy of a package that also exists in `/opt/ros/humble` (e.g., a patched version of a driver package), building and sourcing the overlay causes:

- `ros2 run my_package some_node` to resolve to the **overlay's** executable
- `find_package(my_package)` in a downstream CMake package to resolve to the **overlay's** CMake config
- `ros2 pkg prefix my_package` to report the **overlay's** install prefix

This is the mechanism used to test local patches to upstream/distro packages without modifying the system install.

### Diagnosing Overlay Resolution

```bash
echo $AMENT_PREFIX_PATH
```

Reading this variable left-to-right shows exactly which prefix will win for any given package name — the first prefix in the list containing that package's `ament_index` marker file wins.

```bash
ros2 pkg prefix my_package
```

Reports which specific prefix directory the currently-active environment resolves `my_package` to — the definitive way to confirm whether an overlay or underlay is actually being used, especially when a rebuild "doesn't seem to take effect."

### Common Overlay Pitfalls

**Stale terminal sessions.** A terminal that sourced an overlay *before* a rebuild will not automatically pick up new binaries — `source install/setup.bash` populates environment variables once per shell invocation; it does not create a live symlink to the build output (except for `--symlink-install` Python files, which are a separate, narrower mechanism). Rebuilding in one terminal does not affect the environment of an already-sourced separate terminal.

**Partial/incremental rebuilds and CMake caching.** If a package is rebuilt with `colcon build --packages-select`, and its `ament_index` markers were not regenerated for some reason (e.g., a build failure that didn't reach `ament_package()`), an overlay directory might still exist yet lack current package registration.

**Underlay/overlay version drift.** A workspace built against ROS2 Humble's message definitions and later overlaid onto a Jazzy underlay session (or vice versa) can produce ABI-incompatible message serialization — the overlay mechanism does not perform any compatibility checking; it purely does first-match path resolution.

**Ignoring the "ignore-src" implication.** Since `rosdep --ignore-src` skips source-present packages, a package built in an overlay is assumed by tooling to be intentionally sourced there rather than a stale artifact — cleaning up an overlay workspace requires explicit `rm -rf build install log`, not just deleting `src/`.

### Overlay/Underlay Layering Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
\<style\>
.box{fill:#1e293b;stroke:#38bdf8;stroke-width:1.5;}
.txt{fill:#e2e8f0;font-family:monospace;font-size:12px;}
.title{fill:#38bdf8;font-family:monospace;font-size:14px;font-weight:bold;}
\</style\>
<text x="10" y="20" class="title">Overlay/Underlay Stack (svg_diagram)</text>
<rect x="180" y="40" width="280" height="45" class="box" />
<text x="195" y="60" class="txt">~/feature_ws/install</text>
<text x="195" y="75" class="txt">(overlay 2 - highest priority)</text>
<rect x="180" y="100" width="280" height="45" class="box" />
<text x="195" y="120" class="txt">~/common_ws/install</text>
<text x="195" y="135" class="txt">(overlay 1)</text>
<rect x="180" y="160" width="280" height="45" class="box" />
<text x="195" y="180" class="txt">/opt/ros/humble</text>
<text x="195" y="195" class="txt">(underlay - base distro)</text>
<line x1="320" y1="85" x2="320" y2="100" stroke="#38bdf8" />
<line x1="320" y1="145" x2="320" y2="160" stroke="#38bdf8" />
<rect x="20" y="230" width="600" height="35" class="box" />
<text x="30" y="253" class="txt">AMENT_PREFIX_PATH = feature_ws:common_ws:/opt/ros/humble</text>
<rect x="20" y="275" width="600" height="35" class="box" />
<text x="30" y="298" class="txt">Lookup order: left to right, first match wins</text>
</svg>

### Common Pitfalls

- Forgetting to re-source an overlay's `install/setup.bash` after a rebuild in the *same* terminal, mistaking the environment's stale binaries for a build failure
- Assuming `AMENT_PREFIX_PATH` gets deduplicated or version-checked automatically — it does not; a name collision purely resolves by list order
- Deleting `src/` in an overlay without also removing `build/`/`install/`, leaving orphaned but still-discoverable package artifacts in `AMENT_PREFIX_PATH`
- Building an overlay in a shell where the intended underlay was never sourced, resulting in a workspace with no `parent_prefix_path` chain and missing transitive dependencies at runtime
- Mixing ROS2 distributions across overlay layers (e.g., Humble underlay with a Jazzy-built overlay package), risking message/service ABI mismatches that are not caught by the overlay mechanism itself

[Inference] The exact chaining behavior of `parent_prefix_path` markers and how aggressively `colcon`-generated `setup.bash` files re-source ancestor environments has evolved somewhat between ROS2 releases, so workspace overlay chains spanning multiple distributions should be validated empirically with `ros2 pkg prefix` rather than assumed from documentation alone.

**Related Topics**

- `ament_index` Internals and Resource Markers
- `colcon` Build Isolation and `--merge-install`
- Message/Service ABI Compatibility Across ROS2 Distributions
- Docker-Based Overlay Isolation for CI
- `--symlink-install` and Live Development Workflows