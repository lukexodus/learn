## Discovering Packages via ROS Index

### Overview

ROS Index (index.ros.org) is a community-maintained, searchable index of ROS and ROS 2 packages, repositories, and system dependencies. It serves as the primary entry point for discovering existing packages before writing custom code — a critical first step in ROS 2 development, since a substantial portion of common robotics functionality (drivers, algorithms, message definitions) already exists as a maintained package rather than needing to be built from scratch. ROS Index is described as the entry point for searching ROS and ROS 2 resources, including packages, repositories, and system dependencies, and is generated from the federated `rosdistro` package index rather than hosting package code itself.

### What ROS Index Provides

- **Package List**: A searchable catalog of packages across all indexed ROS/ROS 2 distributions, browsable by keyword or filterable by resource type.
- **Repository List**: The source repositories containing indexed packages, useful for finding a package's actual source location and repository-level metadata.
- **System Dependencies**: A list of non-ROS system-level dependencies (apt/system packages) that ROS packages depend on, relevant when resolving `rosdep` dependency errors.
- **Package API documentation links**: Indexed packages typically link through to their generated API documentation on docs.ros.org, providing detailed interface/class-level reference material beyond just discovery.

### Federated Repository Model

ROS Index does not host package source code directly. Instead, it follows a federated repository model: rather than having one central place for all ROS packages, users and developers around the world are encouraged to host their own repositories, each managed and licensed as desired by its respective maintainer, who retains direct ownership and control over the code. ROS Index builds its index by cloning and scraping metadata from these distributed repositories (as registered in the `rosdistro` index), then presents the aggregated result through a unified search interface.

```mermaid
flowchart TD
    A[Individual Package Repositories<br/>GitHub, GitLab, etc.] --> B[rosdistro Index<br/>Federated Registry]
    B --> C[ROS Index Build Process<br/>Clones & Scrapes Metadata]
    C --> D[index.ros.org<br/>Searchable Package Catalog]
    D --> E[Developer Searches for Package]
    E --> F[Link to Source Repository]
    E --> G[Link to API Documentation]
```

### Searching for Packages

Package (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">

<rect x="0" y="0" width="700" height="260" fill="`#0d1117`" />

<text x="20" y="30" fill="`#58a6ff`" font-family="monospace" font-size="16" font-weight="bold">index.ros.org — Package Search (svg_diagram)</text>

<rect x="20" y="45" width="440" height="28" rx="4" fill="`#161b22`" stroke="`#30363d`" />

<text x="30" y="64" fill="`#8b949e`" font-family="monospace" font-size="13">nav2 costmap</text>

<rect x="470" y="45" width="90" height="28" rx="4" fill="`#238636`" />

<text x="490" y="64" fill="`#ffffff`" font-family="monospace" font-size="13">Search</text>

<text x="20" y="105" fill="`#c9d1d9`" font-family="monospace" font-size="13">Distribution filter:</text>

<rect x="150" y="90" width="70" height="22" rx="10" fill="`#1f6feb`" />

<text x="163" y="105" fill="#fff" font-family="monospace" font-size="11">Jazzy</text>

<rect x="230" y="90" width="80" height="22" rx="10" fill="`#21262d`" stroke="`#30363d`" />

<text x="242" y="105" fill="`#8b949e`" font-family="monospace" font-size="11">Humble</text>

<rect x="20" y="125" width="660" height="1" fill="`#30363d`" />

<text x="20" y="150" fill="`#79c0ff`" font-family="monospace" font-size="14">nav2_costmap_2d</text>

<text x="20" y="168" fill="`#8b949e`" font-family="monospace" font-size="12">2D costmap implementation used by planners and controllers in Nav2.</text>

<text x="20" y="184" fill="`#6e7681`" font-family="monospace" font-size="11">repo: ros-navigation/navigation2 · docs.ros.org link</text>

<rect x="20" y="196" width="660" height="1" fill="`#21262d`" />

<text x="20" y="216" fill="`#79c0ff`" font-family="monospace" font-size="14">nav2_bringup</text>

<text x="20" y="234" fill="`#8b949e`" font-family="monospace" font-size="12">Launch and configuration files for bringing up a Nav2 stack.</text>

</svg>

The search interface allows keyword-based lookup with filtering by resource type (package, repository, system dependency) and by ROS distribution — since package availability, versioning, and sometimes functionality differ across distributions (a package present in Humble may not yet be released for Jazzy, or vice versa).

### Active Distributions Coverage

ROS Index tracks packages across all actively maintained distributions simultaneously, distinguishing between stable release distributions and the rolling development distribution. As of current listings, active ROS 2 distributions tracked include Humble, Jazzy, Kilted, and Lyrical, alongside the Rolling development distribution used for in-progress package development ahead of the next stable release. [Unverified: the specific set of "active" distributions changes over time as older distributions reach end-of-life and new ones are released; consult index.ros.org directly for the current list rather than treating any fixed list as durable.]

### Using ROS Index in the Package Discovery Workflow

```mermaid
flowchart LR
    A[Identify Functionality Needed] --> B[Search ROS Index by Keyword]
    B --> C{Existing Package Found?}
    C -->|Yes| D[Check Distribution Availability]
    D --> E[Check Maintenance Activity/Repo]
    E --> F[apt install or Build from Source]
    C -->|No| G[Search Robotics Stack Exchange<br/>or ROS Discourse for Alternatives]
    G --> H{Found via Community Discussion?}
    H -->|No| I[Consider Building Custom Package]
```

A typical discovery workflow: before implementing custom functionality, search ROS Index by keyword or task description; if a package is found, verify it's available for the target ROS 2 distribution, check the linked repository for maintenance activity (recent commits, open issue responsiveness) before committing to a dependency, then either install the binary package via `apt`/`rosdep` or build from source if only source availability exists for the target distribution.

### Complementary Ecosystem Resources

ROS Index links to and is complemented by several other community resources relevant to package discovery and troubleshooting:

- **ROS Discourse**: The primary community discussion forum for announcements, package releases, and broader ecosystem discussion — useful for discovering newly released packages that may not yet be fully indexed, or for understanding community sentiment/experience with a given package.
- **Robotics Stack Exchange**: A question-and-answer site for ROS/ROS 2 troubleshooting and "what package should I use for X" style questions, often surfacing practical package recommendations and comparisons that a pure index search would not provide.
- **Service Status page**: Reporting the operational status of ROS infrastructure services (build farms, package servers), useful when troubleshooting why an expected package or release isn't appearing as expected.
- **docs.ros.org**: Linked from individual package entries, providing generated API documentation for packages that support it, complementing ROS Index's discovery role with deeper reference material once a package has been selected.

### Installing Discovered Packages

Once a package is identified via ROS Index, installation typically follows standard `apt`/`rosdep` conventions rather than requiring any ROS-Index-specific tooling:

```bash
sudo apt install ros-jazzy-nav2-bringup

# Or, when building a workspace with source dependencies:
rosdep install --from-paths src --ignore-src -r -y
```

For packages only available as source (not yet released as a binary `.deb` package for the target distribution), ROS Index's linked repository provides the clone URL needed to add the package as a source dependency within a `colcon` workspace.

### Evaluating Package Suitability

Discovery is only the first step; evaluating whether a found package is actually suitable involves considerations beyond what the index search itself surfaces:

- **Maintenance activity**: Checking the linked repository's commit history and issue responsiveness, since an indexed package is not automatically a currently-maintained one — ROS Index reflects what has been registered in `rosdistro`, not an endorsement of ongoing support.
- **Distribution and platform compatibility**: Confirming the package is released (not just source-available) for the target distribution and platform architecture, particularly relevant for ARM-based deployment targets.
- **License compatibility**: Reviewing the package's license against the project's own licensing requirements, since the federated model means license terms vary per-repository rather than being uniform across the ecosystem.
- **Community usage signal**: Cross-referencing discussion on ROS Discourse or Robotics Stack Exchange for real-world usage experience, which often surfaces practical caveats (known bugs, performance characteristics) not evident from the package listing alone.

### Common Pitfalls

- Assuming a package appearing in ROS Index is actively maintained or production-ready without checking the underlying repository's actual activity level, given the federated model's lack of centralized quality control.
- Searching without specifying the target distribution filter, potentially finding a package that is not actually available for the ROS 2 distribution actually in use.
- Overlooking the System Dependencies section when troubleshooting `rosdep` resolution failures, where the needed information may be a non-ROS system package rather than a ROS package itself.
- Treating ROS Index as the only discovery resource and missing recently-announced or niche packages better surfaced through ROS Discourse discussion or Robotics Stack Exchange community knowledge.
- Not verifying license terms before adopting a discovered package into a project with specific licensing constraints, given that license terms are set independently by each federated repository maintainer.

**Related Topics**

- `rosdep` Dependency Management
- ROS Discourse and Community Engagement
- Package Manifest Format and `rosdistro`
- Evaluating Third-Party ROS 2 Packages
- ROS1 to ROS2 Migration Strategies
- Docker Containerization for ROS2
- CI/CD Pipelines for Robotics Software