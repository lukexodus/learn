## ROS2 Distributions and Release Cycle


### Definition

A ROS 2 **distribution** ("distro") is a versioned, coherent set of ROS 2 packages, analogous to a Linux distribution such as Ubuntu. Distributions let developers work against a stable, tested combination of core packages for an extended period, with changes to those core packages during that period limited primarily to bug fixes and non-breaking improvements, rather than continuous breaking churn.

### Release Cadence

Historically, ROS 2 distributions were released roughly annually. Beginning with **Kilted Kaiju** (released May 23, 2025), Open Robotics moved to a new release rather than a rolling continuation of the prior annual pattern, with Kilted Kaiju released May 23, 2025, and given an end-of-life date of December 2026 — a shorter support window than a full LTS release. This reflects a broader shift toward alternating **LTS (Long Term Support)** and **shorter-support** distributions rather than every release carrying multi-year support. [ros2](https://repo.test.ros2.org/en/jazzy/Releases.html)

The most recent LTS-class release referenced in official documentation is **Jazzy Jalisco**, released May 23, 2024 with an end-of-life date of May 2029, and **Humble Hawksbill**, released May 23, 2022 with an end-of-life date of May 2027. The most recent distribution identified in current documentation is **Lyrical Luth**, released May 22, 2026 with an end-of-life date of May 2031, indicating it is the current LTS-class release as of that documentation snapshot. [Unverified] Confirm the currently "active" and "recommended" distribution against the live ROS 2 documentation index at the time of use, since a further distribution may have been released after this content was produced. [docs.ros.org +2](https://docs.ros.org/en/jazzy/Releases.html)

### Representative Distribution Table

| Distro | Release Date | EOL Date | Support Class |
| --- | --- | --- | --- |
| Foxy Fitzroy | June 5, 2020 | June 20, 2023 | Standard |
| Galactic Geochelone | May 23, 2021 | December 9, 2022 | Standard (short) |
| Humble Hawksbill | May 23, 2022 | May 2027 | LTS |
| Iron Irwini | May 23, 2023 | December 4, 2024 | Standard (short) |
| Jazzy Jalisco | May 23, 2024 | May 2029 | LTS |
| Kilted Kaiju | May 23, 2025 | December 2026 | Standard (short) |
| Lyrical Luth | May 22, 2026 | May 2031 | LTS |

Rows marked as currently supported distributions change over time as new releases occur and older ones reach end-of-life; always verify current support status against the official documentation rather than relying on a fixed snapshot. [ros](https://docs.ros.org/en/jazzy/Releases.html)

### The Alternating LTS Pattern

```mermaid
timeline
    title ROS 2 Distribution Cadence (Illustrative)
    2022 : Humble Hawksbill (LTS, EOL 2027)
    2023 : Iron Irwini (Standard, EOL 2024)
    2024 : Jazzy Jalisco (LTS, EOL 2029)
    2025 : Kilted Kaiju (Standard, EOL 2026)
    2026 : Lyrical Luth (LTS, EOL 2031)
```

The practical implication of this pattern: an LTS distribution (Humble, Jazzy, Lyrical) receives roughly five years of support and is the recommended choice for production systems that cannot tolerate frequent forced upgrades. A non-LTS distribution released between LTS releases receives a shorter support window (often under two years) and is generally intended for developers who want earlier access to newer features, accepting a nearer-term forced migration.

### Ubuntu Version Alignment

Each ROS 2 distribution targets a specific Ubuntu LTS release as its primary supported platform (with Windows and RHEL support varying by distribution). This alignment exists because ROS 2 depends on system-level package versions (compiler toolchains, Python versions, DDS implementation packages) that are tied to the underlying OS release. Consult the specific distribution's REP (ROS Enhancement Proposal) or its documentation page for the exact supported platform matrix, since platform support (Ubuntu version, Windows version, RHEL support) varies distribution-to-distribution.

### The `rolling` Distribution

In addition to named, versioned distributions, ROS 2 maintains a distribution called **Rolling Ridley**, which represents the continuously updated development line that eventually becomes the basis for the next named release. Rolling is not intended for production use; it exists so that package maintainers can develop and test against upcoming ROS 2 core changes before they are frozen into a stable, named distribution.

### Package Release Process

Within a given distribution, individual packages are released and versioned independently through a build farm infrastructure:

1. A package maintainer prepares a release using `bloom`, a release automation tool that generates the necessary packaging metadata.
2. The release is submitted to the `ros/rosdistro` repository, which tracks which package versions belong to which ROS distribution.
3. The ROS build farm builds binary packages (`.deb` for Debian/Ubuntu) for the target platforms.
4. Binaries become available via the standard ROS package repository, installable via the system package manager (`apt install ros-<distro>-<package-name>`).

This means a "distribution" is not a single monolithic release artifact but rather a continuously updated collection of independently versioned packages, all built and tested against a common, frozen set of core dependencies.

### Choosing a Distribution

| Consideration | Recommendation |
| --- | --- |
| Production deployment, long lifecycle | Choose the current LTS distribution |
| Need cutting-edge features/packages | Consider the current non-LTS distribution, accepting a shorter support window |
| Package/library development and testing | Use Rolling to test against upcoming changes |
| Long-term industrial or safety-relevant systems | Favor LTS and plan migration well before EOL, since post-EOL distributions receive no further security or bug fixes |

### Key Points

- A ROS 2 distribution is a versioned, coherent package set with a defined support (EOL) window, not a single monolithic release.
- Distributions generally alternate between LTS releases (approximately five years of support) and shorter-support releases (roughly 18 months), rather than every release carrying identical support duration.
- `Rolling Ridley` is the continuously updated development distribution from which future named releases are eventually cut; it is not intended for production use.
- Package-level releases within a distribution flow through `bloom` and the `rosdistro` repository to the ROS build farm, meaning individual packages can be updated within a distribution's lifetime without changing the distribution's name.
- Distribution-to-platform alignment (Ubuntu version, in particular) is fixed per distribution due to system-level toolchain dependencies; always verify the current platform matrix for the distribution in use.

### Conclusion

The ROS 2 release cycle is designed to balance stability (via long-support LTS distributions suitable for production systems) against the ability to incorporate newer features and architectural improvements at a faster cadence (via shorter-support distributions and the continuously moving Rolling line). Understanding this structure — rather than treating "ROS 2" as a single monolithic version — is essential for making informed platform and migration decisions on any real robotics project.

### Related Topics

- Choosing Between LTS and Non-LTS ROS 2 Distributions for Production
- The `bloom` Release Process and `rosdistro` Repository
- Migrating a ROS 2 Codebase Between Distributions
- REP (ROS Enhancement Proposals) and Platform Support Policy
- Rolling Ridley and Continuous Integration Against Upcoming ROS 2 Changes