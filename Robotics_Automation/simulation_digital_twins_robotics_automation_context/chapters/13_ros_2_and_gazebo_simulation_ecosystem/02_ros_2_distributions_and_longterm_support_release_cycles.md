## ROS 2 Distributions and Long-Term Support Release Cycles


### Overview

ROS 2 is versioned through named **distributions** ("distros") — snapshots of a compatible set of core and community packages released on a periodic cycle, analogous to Linux distribution releases such as Ubuntu LTS versions. Each distro is tied to a specific Ubuntu (and, for some distros, Windows/RHEL) base OS version, has a defined support window, and receives only bug fixes and non-breaking improvements to core packages after release, in order to give developers a stable target to build and validate against. Understanding the distribution lifecycle is essential for simulation work, since simulator versions (Gazebo, Isaac Sim, MoveIt, Nav2) are typically only certified against specific ROS 2 distros, and long-lived robotics projects must plan migrations around distro end-of-life (EOL) dates.

### Key Points

- **Release cadence**: ROS 2 distributions are released on a roughly annual to semi-annual cadence, each tied to a codename following an alphabetical, alliterative naming convention (adjective + animal, e.g., "Humble Hawksbill," "Jazzy Jalisco").
- **LTS vs. non-LTS distinction**: Distributions released alongside an Ubuntu LTS version (typically the May release in an even year) receive an extended ~5-year support window; distributions released in other cycles receive a shorter support window (historically closer to 6 months to 1.5 years, though this has evolved over time).
- **Rolling distribution**: A continuously updated, unstable distribution (`rolling`) exists in parallel, tracking the latest development snapshot; it is the integration target before a distro's actual release branch is cut.
- **REP 2000**: The distribution release cadence and support policy is formally defined in ROS Enhancement Proposal (REP) 2000, which specifies target release dates and support durations.
- **Simulator/tooling coupling**: Because major simulation tools (Gazebo, Nav2, MoveIt 2, Isaac Sim's ROS 2 bridge) are validated against specific distros, projects should generally standardize on the most recent LTS-aligned distro that all required tools officially support, rather than the newest release.

### Distribution List and Support Windows

The table below reflects distribution data as verified via search; always confirm current EOL status against the official ROS 2 releases page before making long-term planning decisions, since dates are periodically extended or revised.

| Distribution | Codename | Release Date | Ubuntu Base | EOL Date |
| --- | --- | --- | --- | --- |
| Lyrical Luth | Lyrical | May 22, 2026 | (not yet released at time of writing) | May 2031 |
| Kilted Kaiju | Kilted | May 23, 2025 | Ubuntu 24.04 | December 2026 |
| Jazzy Jalisco | Jazzy | May 23, 2024 | Ubuntu 24.04 | May 2029 |
| Iron Irwini | Iron | May 23, 2023 | Ubuntu 22.04 | December 4, 2024 (EOL) |
| Humble Hawksbill | Humble | May 23, 2022 | Ubuntu 22.04 | May 2027 |
| Galactic Geochelone | Galactic | May 23, 2021 | Ubuntu 20.04 | December 9, 2022 (EOL) |
| Foxy Fitzroy | Foxy | June 5, 2020 | Ubuntu 20.04 | June 20, 2023 (EOL) |
| Eloquent Elusor | Eloquent | November 22, 2019 | Ubuntu 18.04 | November 2020 (EOL) |
| Dashing Diademata | Dashing | May 31, 2019 | Ubuntu 18.04 | May 2021 (EOL) |

This distribution data is drawn from the official ROS 2 releases documentation. [Unverified] Given the rapid pace of ROS 2 releases, always cross-check the current status of any distro (especially "currently supported" designations) against `docs.ros.org/en/rolling/Releases.html` before relying on it for production planning, since new distributions are released and older ones reach EOL on an ongoing basis. [ros](https://docs.ros.org/en/jazzy/Releases.html)

**Pattern observed**: Distributions released in May of an even year (Humble 2022, Jazzy 2024, presumably future even-year releases) align with Ubuntu's biennial LTS releases and receive the longest support window (~5 years). Distributions released in odd years or off-cycle (Iron 2023, Kilted 2025) receive materially shorter support windows (roughly 1.5 years or less).

### LTS vs. Non-LTS Release Cycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">ROS 2 Distribution Support Timeline (svg_diagram)</text>
<line x1="60" y1="340" x2="860" y2="340" stroke="#333" stroke-width="2" />
<text x="60" y="360" font-size="10">2022</text>
<text x="230" y="360" font-size="10">2023</text>
<text x="400" y="360" font-size="10">2024</text>
<text x="570" y="360" font-size="10">2025</text>
<text x="740" y="360" font-size="10">2026</text>
<rect x="60" y="70" width="510" height="40" rx="4" fill="#c6f6d5" stroke="#2f855a" />
<text x="315" y="95" font-size="13" text-anchor="middle" font-weight="bold">Humble Hawksbill (LTS) — May 2022 → May 2027</text>
<rect x="230" y="130" width="90" height="40" rx="4" fill="#fed7d7" stroke="#c53030" />
<text x="275" y="155" font-size="11" text-anchor="middle" font-weight="bold">Iron</text>
<rect x="400" y="190" width="450" height="40" rx="4" fill="#c6f6d5" stroke="#2f855a" />
<text x="625" y="215" font-size="13" text-anchor="middle" font-weight="bold">Jazzy Jalisco (LTS) — May 2024 → May 2029</text>
<rect x="570" y="250" width="120" height="40" rx="4" fill="#fed7d7" stroke="#c53030" />
<text x="630" y="275" font-size="11" text-anchor="middle" font-weight="bold">Kilted</text>
<rect x="740" y="310" width="40" height="20" rx="4" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="760" y="325" font-size="9" text-anchor="middle">Lyrical→</text>
<rect x="60" y="30" width="20" height="14" fill="#c6f6d5" stroke="#2f855a" />
<text x="90" y="41" font-size="10">LTS distro (~5yr support)</text>
<rect x="260" y="30" width="20" height="14" fill="#fed7d7" stroke="#c53030" />
<text x="290" y="41" font-size="10">Non-LTS distro (~1.5yr support)</text>
</svg>

### Rolling Distribution

`rolling` is a special, non-versioned distribution that always contains the latest development code targeted for the next stable release. It is the default integration branch for package maintainers and is used for continuous integration testing against upcoming changes before a new named distro is branched from it. `rolling`'s underlying Ubuntu base and package set changes over time as new distros are cut from it — it should generally not be used for production robots, since it carries no stability guarantee.

### Choosing a Distribution for a Project

```mermaid
flowchart TD
    A[New robotics project] --> B{Need long-term stability, 3+ year deployment?}
    B -- Yes --> C[Select most recent LTS-aligned distro]
    B -- No / rapid prototyping --> D{Need bleeding-edge features?}
    D -- Yes --> E[Consider Rolling, accept instability]
    D -- No --> F[Select most recent stable distro]
    C --> G{Do required tools support this distro?}
    F --> G
    G -- No --> H[Fall back to prior LTS distro with tool support]
    G -- Yes --> I[Lock distro version, pin Docker base image / apt sources]
    I --> J[Plan migration path before EOL date]
```

### Installation and Version Identification

```bash
# Check currently sourced distro
printenv | grep -i ROS_DISTRO

# Ubuntu package installation (example: Jazzy on Ubuntu 24.04)
sudo apt update && sudo apt install ros-jazzy-desktop

# Source the environment
source /opt/ros/jazzy/setup.bash
```

```bash
# Docker-based isolation for running multiple distros side-by-side
docker run -it --rm osrf/ros:humble-desktop-full
docker run -it --rm osrf/ros:jazzy-desktop-full
```

Running distros in separate Docker containers (using official `osrf/ros:<distro>-desktop-full` images) is a common pattern for teams supporting multiple simulation/deployment targets simultaneously, avoiding conflicts between distro-specific system dependencies on a single host.

### Migration Considerations Across Distros

- **API/ABI breaking changes**: While core APIs are generally stable within a distro's lifetime, migrating between distros (e.g., Humble → Jazzy) can involve breaking changes to `rclcpp`/`rclpy` APIs, deprecated message fields, or changed default QoS behavior; official migration guides should be consulted per distro pair.
- **DDS vendor defaults**: Default RMW (ROS middleware) implementations have changed across distros (e.g., shifts in default DDS vendor), which can affect discovery behavior and cross-distro interoperability testing.
- **Simulator compatibility lag**: [Inference] Major simulation platforms typically require a period after a new ROS 2 distro's release before officially certifying support, since bridge packages, plugins, and message interfaces must be updated and validated — projects adopting a very new distro should verify their simulator's supported-distro list before committing.
- **Ubuntu EOL coupling**: Since each ROS 2 distro targets a specific Ubuntu LTS release, a distro's practical EOL is also bounded by its underlying Ubuntu version's own end-of-life and security update cutoff.

### Design Considerations

- **Standardizing on LTS distros** (Humble, Jazzy, and their successors) is the common recommendation for production robotics deployments, since it maximizes the window before a mandatory migration and generally has the broadest third-party package and simulator support.
- **Non-LTS distros** (Iron, Kilted) suit teams that want earlier access to newer core features and are willing to accept a materially shorter support window and more frequent migration cycles.
- **Version pinning in CI/CD and containerized deployments** is standard practice to avoid unplanned breakage when a distro's underlying packages receive updates.
- [Unverified] Exact support-duration policies and specific EOL dates are periodically revised by the ROS 2 Technical Steering Committee; the values in this document should be treated as a point-in-time snapshot rather than a permanent reference.

### Next Steps

- ROS 1 to ROS 2 migration strategies
- Distro-specific migration guides (Humble → Jazzy, Jazzy → Kilted)
- Containerized ROS 2 development workflows (Docker, Dev Containers)
- RMW/DDS vendor selection and configuration
- Gazebo version-to-ROS-2-distro compatibility matrix
- REP 2000 and the ROS 2 release process governance