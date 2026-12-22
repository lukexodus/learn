## Distributions, Release Cycle and Long Term Support


### Overview

A **ROS distribution** is a versioned, curated set of ROS packages released together. This is analogous to a Linux distribution. The purpose is to give developers a relatively stable codebase to work against until they are ready to move forward, so after release, changes to core packages are limited to bug fixes and non-breaking improvements. [ros](https://docs.ros.org/en/ros2_documentation/iron/Releases.html)

Three ideas govern how ROS 2 is versioned and supported:

- **Distributions** are named, dated snapshots (for example Humble, Jazzy, Lyrical). Each is built, tested, and shipped as a coherent package set.
- **A fixed release cadence** produces one new distribution per year.
- **Support tiers** (LTS vs. non-LTS) define how long a distribution receives updates, and are coupled to the Ubuntu LTS lifecycle.

**Key Points**

- The `ROS_DISTRO` environment variable, the `/opt/ros/<distro>` install prefix, and package names such as `ros-<distro>-desktop` all encode the distribution.
- Choosing a distribution is a long-horizon decision about OS version, API stability, vendor and driver compatibility, and security-update coverage.
- Mixing packages from different distributions in one workspace is not supported. Binary compatibility is only guaranteed within a distribution.

### Naming Convention

ROS distributions are named alphabetically, one letter per release, using an adjective and a (typically turtle-themed) noun with the same initial letter.

| Order | Name | Codename |
| --- | --- | --- |
| 1 | Ardent Apalone | `ardent` |
| 2 | Bouncy Bolson | `bouncy` |
| 3 | Crystal Clemmys | `crystal` |
| 4 | Dashing Diademata | `dashing` |
| 5 | Eloquent Elusor | `eloquent` |
| 6 | Foxy Fitzroy | `foxy` |
| 7 | Galactic Geochelone | `galactic` |
| 8 | Humble Hawksbill | `humble` |
| 9 | Iron Irwini | `iron` |
| 10 | Jazzy Jalisco | `jazzy` |
| 11 | Kilted Kaiju | `kilted` |
| 12 | Lyrical Luth | `lyrical` |

Lyrical Luth is the twelfth release of ROS 2. Lowercase codenames appear in package names, paths, and tooling. The next alphabetical release will be "M". The Lyrical release notes already refer to a deprecation scheduled for removal in "ROS M". [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)[ros](https://docs.ros.org/en/kilted/Releases/Release-Lyrical-Luth.html)

**Rolling Ridley** is the exception. It is not a dated release but the continuously updated development distribution. It serves as a staging area for future stable distributions, and packages released into Rolling are automatically released into future stable distributions. Most users should use a stable distribution instead. [ros](https://docs.ros.org/en/ros2_documentation/iron/Releases.html)

### Release Cadence and Support Policy

The current cadence policy, summarized by the endoflife.date tracker, is:

- A ROS 2 release ships every year on May 23rd (World Turtle Day). In practice, release candidates, a distro freeze, and general availability occur in the preceding weeks. For example, Lyrical Luth was announced on May 22, 2026, the day before World Turtle Day. [endoflife](https://endoflife.date/ros-2)[openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-released/55021)
- Releases in even-numbered years are LTS releases, supported for five years. [endoflife](https://endoflife.date/ros-2)
- Releases in odd-numbered years are normal (non-LTS) releases, supported for 1.5 years. [endoflife](https://endoflife.date/ros-2)
- ROS 2 releases drop support for EOL Ubuntu distributions, even if the ROS 2 release is itself still supported. [endoflife](https://endoflife.date/ros-2)

The same source lists these side effects:

- Every release is supported on exactly one Ubuntu LTS. [endoflife](https://endoflife.date/ros-2)
- Odd-year releases share an Ubuntu release with the previous year's LTS release. [endoflife](https://endoflife.date/ros-2)
- LTS releases share no common Ubuntu release with any previous release. [endoflife](https://endoflife.date/ros-2)
- ROS 2 releases do not add support for new Ubuntu distributions after their release date. [endoflife](https://endoflife.date/ros-2)

These are simplified rules and are subject to change with the underlying Ubuntu release policy. Real distributions can deviate. Lyrical, for example, lists Ubuntu 26.04 as its primary platform and also lists Ubuntu Noble (24.04) as an additional supported platform, installable from distribution-specific packages. [endoflife](https://endoflife.date/ros-2)[ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)

For ROS 1, the same tracker notes that ROS 1 is no longer supported past May 2025, so new projects should target ROS 2. [endoflife](https://endoflife.date/ros-2)

**Support-window arithmetic**

Let $L_{LTS} = 5$ years and $L_{std} = 1.5$ years. LTS releases are two years apart, so consecutive LTS distributions overlap in support by:

$$O = L_{LTS} - 2 = 3 \text{ years}$$

For a migration from an older distribution $A$ to a newer one $B$, the usable migration window is:

$$W = T_{EOL}(A) - T_{GA}(B)$$

where $T_{GA}$ is the general-availability date. For Jazzy (EOL May 2029) to Lyrical (GA May 2026), $W \approx 3$ years. For Humble (EOL May 2027) to Lyrical, $W \approx 1$ year. A rule of thumb is to start planning when $W$ falls below the time your integration, validation, and certification cycle needs.

### Distribution Status Table

Status as of 6 October 2026:

| Distribution | Released | Type | End of life | Primary Ubuntu base | Status |
| --- | --- | --- | --- | --- | --- |
| Ardent, Bouncy, Crystal | 2017–2018 | Pre-policy | Past | 16.04 / 18.04 | EOL |
| Dashing | May 2019 | Long-term | May 2021 | 18.04 | EOL |
| Eloquent | Nov 2019 | Standard | Nov 2020 | 18.04 | EOL |
| Foxy | Jun 2020 | LTS | May 2023 | 20.04 | EOL |
| Galactic | May 2021 | Standard | Dec 2022 | 20.04 | EOL |
| **Humble Hawksbill** | May 2022 | LTS | May 2027 | 22.04 | Supported (approaching EOL) |
| Iron Irwini | May 2023 | Standard | Nov 2024 | 22.04 | EOL |
| **Jazzy Jalisco** | May 2024 | LTS | May 2029 | 24.04 | Supported |
| **Kilted Kaiju** | May 2025 | Standard | 31 Dec 2026 | 24.04 | Supported (EOL imminent) |
| **Lyrical Luth** | May 2026 | LTS | May 2031 | 26.04 (Resolute) | Current LTS [endoflife](https://endoflife.date/ros-2)[openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-released/55021) |

Dates for historic distributions reflect general knowledge of past releases. Verify EOL dates on the official releases page before making commitments, since schedules have shifted in the past.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img">
<title>ROS 2 Support Windows 2022-2031 (svg_diagram)</title>
<rect x="0" y="0" width="760" height="350" fill="#ffffff" stroke="#333333" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">ROS 2 Support Windows 2022-2031 (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#000000">
<text x="12" y="85">Humble (LTS)</text>
<text x="12" y="130">Iron</text>
<text x="12" y="175">Jazzy (LTS)</text>
<text x="12" y="220">Kilted</text>
<text x="12" y="265">Lyrical (LTS)</text>
</g>
<g stroke="#cccccc" stroke-width="1">
<line x1="120" y1="50" x2="120" y2="290" />
<line x1="180" y1="50" x2="180" y2="290" />
<line x1="240" y1="50" x2="240" y2="290" />
<line x1="300" y1="50" x2="300" y2="290" />
<line x1="360" y1="50" x2="360" y2="290" />
<line x1="420" y1="50" x2="420" y2="290" />
<line x1="480" y1="50" x2="480" y2="290" />
<line x1="540" y1="50" x2="540" y2="290" />
<line x1="600" y1="50" x2="600" y2="290" />
<line x1="660" y1="50" x2="660" y2="290" />
<line x1="720" y1="50" x2="720" y2="290" />
</g>
<rect x="144" y="68" width="300" height="24" fill="#93c5fd" stroke="#1e3a8a" />
<rect x="204" y="113" width="87" height="24" fill="#fcd34d" stroke="#854d0e" />
<rect x="264" y="158" width="300" height="24" fill="#93c5fd" stroke="#1e3a8a" />
<rect x="324" y="203" width="95" height="24" fill="#fcd34d" stroke="#854d0e" />
<rect x="384" y="248" width="300" height="24" fill="#93c5fd" stroke="#1e3a8a" />
<line x1="406" y1="45" x2="406" y2="292" stroke="#b91c1c" stroke-width="2" stroke-dasharray="5,3" />
<text x="406" y="44" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#b91c1c">Oct 2026</text>
<g font-family="sans-serif" font-size="11" fill="#000000" text-anchor="middle">
<text x="120" y="310">2022</text>
<text x="180" y="310">2023</text>
<text x="240" y="310">2024</text>
<text x="300" y="310">2025</text>
<text x="360" y="310">2026</text>
<text x="420" y="310">2027</text>
<text x="480" y="310">2028</text>
<text x="540" y="310">2029</text>
<text x="600" y="310">2030</text>
<text x="660" y="310">2031</text>
<text x="720" y="310">2032</text>
</g>
<rect x="470" y="324" width="14" height="12" fill="#93c5fd" stroke="#1e3a8a" />
<text x="490" y="334" font-family="sans-serif" font-size="11" fill="#000000">LTS (5 years)</text>
<rect x="580" y="324" width="14" height="12" fill="#fcd34d" stroke="#854d0e" />
<text x="600" y="334" font-family="sans-serif" font-size="11" fill="#000000">Standard (1.5 years)</text>
</svg>

### Release Process and Lifecycle

New distributions are cut from Rolling. Using Lyrical Luth as a worked example, the documented 2026 schedule included these milestones:

- A freeze (delayed from April 13 to April 20, 2026), after which new packages can be released and development shifts from `ros-rolling-*` to `ros-lyrical-*` packages. [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)
- A beta on April 27, a release candidate on May 11, a distro freeze of all Lyrical branches on desktop packages on May 18, and general availability on Friday, May 22, 2026. [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)
- A community "Tutorial Party" testing period from April 30 to May 14, 2026, where volunteers validate tutorials and features against the pre-release. [github](https://github.com/ros2/lyrical_tutorial_party)

Milestone dates slip. The same schedule records the freeze as delayed by a week.

```mermaid
flowchart LR
    R["Rolling Ridley (development)"] --> F["Freeze: API and feature freeze for base packages"]
    F --> B["Branch: ros-distro-* packages replace ros-rolling-*"]
    B --> BETA["Beta + community test party"]
    BETA --> RC["Release candidate"]
    RC --> DF["Distro freeze: desktop branches locked"]
    DF --> GA["General availability"]
    GA --> SUP["Supported: bug fixes, security updates, patch syncs"]
    SUP --> EOL["End of life: no further updates"]
```

**Syncs and patch releases.** After GA, maintainers continue releasing bug-fix updates through the ROS build farm. Distribution-wide **syncs** promote tested packages from the testing repository to the main repository. Update cadence and exact procedures vary by distribution and maintainers.

**End of life.** When a distribution reaches end of life it stops receiving updates, including security updates. Existing binaries typically remain downloadable, but should not be treated as maintained. Behavior may vary. [ros](https://docs.ros.org/en/jazzy/Releases/lyrical/release-timeline.html)

### What "Supported" Means

Support operates at several layers:

- **Core packages.** After release, changes are limited to bug fixes and non-breaking improvements, as described above.
- **Platform tiers.** Platforms are classified by test rigor in REP 2000. Tier 1 is well tested, Tier 2 is tested, Tier 3 is community-supported or build-from-source. For Lyrical, Tier 1 covers Ubuntu 26.04 (Resolute) on amd64 and arm64, and Windows 11 (Visual Studio 2022) on amd64. Tier 3 platforms require building ROS from source. [openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-released/55021)[ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)
- **Middleware.** Each distribution designates a default RMW. For Lyrical it is `rmw_fastrtps_cpp`. [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)
- **Ecosystem.** Simulators, drivers, and third-party stacks are released against specific distributions on their own schedules. For example, the Gazebo team announced that Gazebo Jetty is available for Lyrical through `ros-lyrical-ros-gz`. [openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-released/55021)
- **Underlying OS support.** A ROS distribution cannot outlive its OS vendor's guarantees in a meaningful way. REP 2000 and the distribution's release notes list the exact platform matrix. Lyrical documents that Ubuntu Noble is supported until 2029-06-01 as an additional platform. [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)

### Highlights of the Current LTS (Lyrical Luth)

The following are the headline changes announced for Lyrical:

- C++20 support, ROS IDL buffers for vendor-neutral GPU transport, asyncio support in rclpy with `await` semantics, and a new executor that substantially reduces CPU usage. [x](https://x.com/OpenRoboticsOrg/status/2057860853626437719)
- Runtime selection of the ROS logging backend and remote control of bag recording through ROS services. [openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-released/55021)
- `rosidl::Buffer`, built on NVIDIA NITROS from Isaac ROS, brings zero-copy GPU data transfer. [x](https://x.com/NVIDIARobotics/status/2057930658664812631)
- Passing Python `set` objects into message array or sequence fields is deprecated in favor of sequence types such as `list`, `tuple`, or `numpy.ndarray`, with removal planned for ROS M. [ros](https://docs.ros.org/en/kilted/Releases/Release-Lyrical-Luth.html)

The last item is a typical pattern. Deprecations are announced one or more distributions ahead of removal, so reading release notes between distributions is part of migration planning.

### Practical Commands

**Example** (identify and use a distribution):

```bash
# Which distribution is sourced in this shell?
echo "$ROS_DISTRO"
printenv | grep -i ROS

# Report platform, middleware, and distribution health
ros2 doctor --report

# Install a desktop distribution (after enabling the ROS 2 apt repository
# per the install guide for the target distribution)
sudo apt update
sudo apt install ros-lyrical-desktop

# Activate it
source /opt/ros/lyrical/setup.bash

# Resolve workspace dependencies against the active distribution
rosdep update
rosdep install --from-paths src --ignore-src -y --rosdistro "$ROS_DISTRO"
```

**Example** (pin a container to a distribution):

```dockerfile
FROM ros:jazzy
SHELL ["/bin/bash", "-c"]
WORKDIR /ws
COPY src ./src
RUN apt-get update \
 && rosdep install --from-paths src --ignore-src -y --rosdistro "$ROS_DISTRO" \
 && source /opt/ros/$ROS_DISTRO/setup.bash \
 && colcon build
```

Image tags correspond to distribution codenames. Verify that a tag is still actively rebuilt before relying on it for a distribution near or past EOL.

### Writing Distribution-Aware Code

Multi-distribution packages typically gate behavior on `ROS_DISTRO` at build time or run time.

**Example** (`package.xml` conditional dependencies):

```xml
<depend condition="$ROS_DISTRO == humble">legacy_pkg</depend>
<depend condition="$ROS_DISTRO != humble">modern_pkg</depend>
```

**Example** (CMake feature flag):

```cmake
if("$ENV{ROS_DISTRO}" STREQUAL "humble")
  target_compile_definitions(my_node PRIVATE MY_PKG_USE_LEGACY_API)
endif()
```

**Example** (C++ guarded code):

```cpp
#ifdef MY_PKG_USE_LEGACY_API
  // API surface available in older distributions
#else
  // Preferred API in newer distributions
#endif
```

**Example** (Python runtime check):

```python
import os

distro = os.environ.get("ROS_DISTRO", "unknown")
if distro == "humble":
    pass  # legacy behavior
else:
    pass  # newer behavior
```

Recent client libraries also expose version macros (for example in `rclcpp/version.h`), which are more precise than distribution names when a feature landed in a specific minor version. Availability varies by distribution, so verify in the target headers.

**Output**

```text
$ echo "$ROS_DISTRO"
lyrical
```

### Choosing a Distribution

| Situation | Typical choice | Rationale |
| --- | --- | --- |
| New product or long-lived deployment | Latest LTS (Lyrical) | Longest runway (to May 2031) and newest platform support |
| Needs GPU zero-copy buffers, C++20, or the new executor | Lyrical | These features debuted in Lyrical |
| Existing fleet on Ubuntu 22.04 | Humble, with a migration plan | Supported until May 2027, so the window is closing |
| Existing fleet on Ubuntu 24.04 with stable dependencies | Jazzy | Supported until May 2029, with a large ecosystem |
| Research prototype with short horizon | Latest LTS | Avoids a forced migration mid-project |
| Starting a new project on Kilted | Avoid | EOL is 31 Dec 2026, less than three months away |
| Tracking upstream changes or contributing core patches | Rolling | Staging area for future releases, not for deployment |

```mermaid
flowchart TD
    A["New or existing project?"] -->|New| B["Needs production longevity?"]
    A -->|Existing| C["Current distribution EOL within 12 months?"]
    B -->|Yes| D["Choose latest LTS"]
    B -->|No| E["Latest LTS still recommended; avoid short-lived standard releases"]
    C -->|Yes| F["Plan migration to latest LTS now"]
    C -->|No| G["Stay; track deprecations and schedule next migration"]
    F --> H["Validate OS, RMW, vendor drivers and custom packages"]
    D --> H
```

### Migration Planning

1. **Inventory dependencies.** List every ROS package, vendor driver, simulator version, and OS-level dependency. Confirm each has a release for the target distribution.
2. **Read release notes and deprecation lists** for every distribution between source and target. Deprecated APIs may disappear after one or more releases.
3. **Build in CI against both distributions** during the overlap window, using distribution-gated code only where unavoidable.
4. **Check the OS change.** An LTS-to-LTS move usually implies an Ubuntu upgrade, a compiler and Python upgrade, and a system-library bump.
5. **Re-validate runtime behavior.** Re-test QoS compatibility, parameter handling, launch files, bag formats, and performance, since defaults and implementations change between releases.
6. **Stage the rollout** (simulation, test bench, canary robots, fleet) and keep a rollback path.
7. **Budget the window.** Compare the migration effort to $W$ from the support-window arithmetic above, and start early enough that slips do not push you past EOL.

### Common Pitfalls

- **Treating non-LTS as production-grade.** A 1.5-year window can force a migration before a product cycle completes.
- **Assuming an Ubuntu upgrade is optional.** Distributions are tied to specific Ubuntu releases, so a new ROS distribution often means a new OS.
- **Mixing distributions.** Sourcing overlays from different distributions in one shell leads to ABI mismatches and hard-to-diagnose failures.
- **Ignoring vendor lag.** Hardware SDKs and third-party stacks often support a new distribution months after GA.
- **Relying on EOL binaries.** Old packages may stay available but receive no fixes, including security fixes.
- **Using Rolling for deployment.** Rolling can change incompatibly at any time.
- **Trusting stale schedules.** Release milestones and policy statements change, as the delayed Lyrical freeze shows. Confirm dates against the official documentation.

### Verification Notes

- Release, EOL, and feature statements for Kilted and Lyrical above were checked against ROS documentation, the Open Robotics announcement, and the endoflife.date tracker as of October 2026.
- Dates for historic distributions, Ubuntu base versions for older releases, and the Humble and Jazzy EOL dates come from established release history and should be re-verified against the official releases page before use in compliance or contractual contexts.
- [Inference] Following the cadence policy, the next release (ROS "M") would be a standard, odd-year release around May 2027 with roughly 1.5 years of support. Confirm with the release team's announcements.

**Conclusion**

ROS 2 distributions follow a predictable yearly cadence in which even-year releases are five-year LTS releases and odd-year releases are short-lived standard releases, all tied to the Ubuntu LTS lifecycle. As of October 2026, Lyrical Luth is the current LTS, supported until May 2031. Jazzy Jalisco is supported until May 2029, Humble Hawksbill until May 2027, and Kilted Kaiju until the end of 2026. Sound distribution strategy means picking an LTS for long-lived systems, tracking deprecations across releases, keeping CI against more than one distribution during overlap windows, and starting migrations well before EOL.

**Related Topics**

- REP 2000 platform support tiers and the per-distribution target matrix
- REP 2005 and package-level API and ABI stability expectations
- ROS build farm, `rosdistro`, and the package release (bloom) workflow
- Rolling Ridley workflows for upstream contribution
- Deprecation policy and migration guides between distributions
- RMW selection and default middleware changes across releases
- Container and CI strategies for multi-distribution testing
- Ubuntu LTS lifecycle (standard support and Ubuntu Pro extended maintenance) and its effect on ROS deployments