## Git and Version Control Practices


### Overview

ROS2 workspaces present version-control challenges distinct from typical software projects: a single workspace commonly aggregates multiple independent packages (each potentially its own repository), generates large build artifacts that must never be committed, and depends on external repositories pinned to specific versions. This section covers repository structuring strategies, the `.gitignore` requirements specific to `colcon` workspaces, multi-repository management via `vcstool`, and commit/branching conventions suited to robotics development.

### Repository Structuring Strategies

Two dominant patterns exist for organizing ROS2 source under version control:

**Monorepo (single repository, multiple packages)**

```plaintext
robot_ws/
└── src/
    ├── .git/
    ├── my_robot_bringup/
    ├── my_robot_description/
    ├── my_robot_perception/
    └── my_robot_navigation/
```

All packages share one Git history and are versioned together. This suits tightly-coupled packages developed by one team, since a single commit can atomically update an interface change and every package that depends on it.

**Multi-repo (one repository per package)**

```plaintext
robot_ws/
└── src/
    ├── my_robot_bringup/      (own .git/)
    ├── my_robot_description/  (own .git/)
    ├── vendor_driver_pkg/     (external, own .git/)
    └── nav2/                  (external, own .git/)
```

Each package versions independently, which suits reusable packages, vendored third-party drivers, and teams that want independent release cadences per package.

**Key Points**

- [Inference] Large ROS2 ecosystem projects (e.g., Navigation2, MoveIt2) predominantly use the multi-repo pattern, since it lets consumers pin to specific tagged releases of each dependency independently rather than inheriting an entire monorepo's history.
- A workspace frequently combines both: an organization's own packages live in a monorepo `src/`, while third-party dependencies are pulled in as separate repositories via `vcstool` (below).

### `.gitignore` for `colcon` Workspaces

`colcon build` generates `build/`, `install/`, and `log/` directories at the workspace root, none of which should be committed, since they are regenerated from source and are platform/architecture-specific.

**Example — workspace-root `.gitignore`**

```gitignore
# colcon build artifacts
build/
install/
log/

# Python
__pycache__/
*.pyc

# IDE
.vscode/settings.json
*.code-workspace

# ROS2 bag files (large binary; usually excluded or tracked with LFS)
*.db3
*.mcap
```

**Key Points**

- `.vscode/tasks.json`, `launch.json`, and `c_cpp_properties.json` are commonly committed (shared team configuration), while `.vscode/settings.json` (personal editor preferences) is often excluded — teams differ on this convention, so it should be made explicit in a contributing guide.
- Bag files (`.db3` for SQLite-based storage, `.mcap` for the MCAP format) are typically large binary recordings; committing them directly bloats repository history. Git LFS (Large File Storage) or an external artifact store is the standard alternative for teams that need to version datasets alongside code.

### Managing External Dependencies with `vcstool`

`vcstool` (`vcs`) manages collections of repositories declared in a single manifest file, analogous to how a monorepo's `src/` might otherwise require manually cloning a dozen individual dependencies.

**Example — `.repos` file**

```yaml
repositories:
  nav2:
    type: git
    url: https://github.com/ros-navigation/navigation2.git
    version: jazzy
  vendor_driver:
    type: git
    url: https://github.com/example-org/vendor_driver.git
    version: v2.3.1
```

```bash
sudo apt install python3-vcstool

vcs import src < dependencies.repos
vcs pull src          # update all repos to latest on their tracked branch
vcs status src         # show local modifications across all repos
```

**Key Points**

- Pinning `version` to a tag (`v2.3.1`) rather than a branch name produces reproducible builds; pinning to a branch (`jazzy`) tracks ongoing upstream changes, which is appropriate for actively co-developed dependencies but riskier for stable release pipelines.
- `.repos` files are themselves committed to the consuming monorepo, so that a fresh clone plus `vcs import` fully reconstructs the multi-repo workspace — this is the standard bootstrap pattern documented across major ROS2 ecosystem projects.

### Branching and Commit Conventions

While ROS2 does not mandate a specific Git workflow, several conventions are common in robotics teams due to the hardware-in-the-loop nature of testing:

**Trunk-based development with short-lived feature branches** is frequently favored over long-lived `git-flow`-style branches, since integration issues between perception, planning, and control packages are often only discoverable when tested together on real or simulated hardware — long-lived divergent branches delay that discovery.

**Example — commit message convention referencing packages**



```
perception: fix point cloud downsampling crash on empty input

The voxel grid filter in my_robot_perception segfaulted when
receiving an empty PointCloud2 message from the depth camera
during startup, before the first valid frame arrived.

Fixes #142
```

**Key Points**

- Prefixing commit subjects with the affected package name (`perception:`, `navigation:`, `bringup:`) is a widely-adopted convention in multi-package ROS2 repositories, improving `git log --oneline` scanability across a monorepo touching many packages.
- Conventional Commits (`feat:`, `fix:`, `chore:`) is also common and integrates with automated changelog generation tools, though it is a general software convention rather than ROS2-specific.

### `package.xml` Versioning and Releases

Each ROS2 package declares its version in `package.xml`, which is the basis for `bloom`-based releases into the official ROS package index (not to be confused with the Git repository's own tags):

```xml
<package format="3">
  <name>my_robot_perception</name>
  <version>1.4.2</version>
  ...
</package>
```

**Key Points**

- Semantic Versioning (`MAJOR.MINOR.PATCH`) is the de facto convention for `package.xml` versions, since ROS's release tooling (`bloom`, `catkin_generate_changelog`) is built around it.
- [Unverified] Whether a given team also tags the corresponding Git commit with a matching `vX.Y.Z` tag is a local convention choice, not a requirement enforced by ROS2 tooling itself.

### Handling Generated and Large Files

| File Type | Recommended Handling |
| --- | --- |
| `build/`, `install/`, `log/` | Always `.gitignore` — fully regenerable |
| Generated interface headers (from `.msg`/`.srv`) | `.gitignore` — regenerated at build time |
| URDF/Xacro mesh files (`.stl`, `.dae`) | Commit directly if small; Git LFS if large (multi-MB) |
| Calibration files (camera intrinsics, extrinsics) | Commit directly — small, text-based, and essential to reproducibility |
| Trained model weights | Git LFS, or external artifact registry (not raw Git) |
| Rosbag recordings | External storage or LFS; rarely committed to source repos |

### Repository Composition Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Workspace Version Control Composition (svg_diagram)</text>
<rect x="40" y="50" width="640" height="220" rx="8" fill="#f7f7f7" stroke="#999" stroke-width="1.5" />
<text x="60" y="72" font-size="12" font-weight="bold" fill="#333">robot_ws/ (not a git repo itself)</text>
<rect x="60" y="85" width="280" height="160" rx="6" fill="#e3eefc" stroke="#3b6ea5" stroke-width="1.5" />
<text x="200" y="105" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">src/ (monorepo)</text>
<text x="200" y="125" text-anchor="middle" font-size="11" fill="#444">Single .git/</text>
<rect x="80" y="140" width="240" height="26" rx="4" fill="#ffffff" stroke="#3b6ea5" />
<text x="200" y="157" text-anchor="middle" font-size="10" fill="#333">my_robot_bringup/</text>
<rect x="80" y="172" width="240" height="26" rx="4" fill="#ffffff" stroke="#3b6ea5" />
<text x="200" y="189" text-anchor="middle" font-size="10" fill="#333">my_robot_perception/</text>
<rect x="80" y="204" width="240" height="26" rx="4" fill="#ffffff" stroke="#3b6ea5" />
<text x="200" y="221" text-anchor="middle" font-size="10" fill="#333">.repos manifest</text>
<rect x="380" y="85" width="280" height="160" rx="6" fill="#fdf1e0" stroke="#c98a2b" stroke-width="1.5" />
<text x="520" y="105" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">External (vcs import)</text>
<rect x="400" y="140" width="240" height="26" rx="4" fill="#ffffff" stroke="#c98a2b" />
<text x="520" y="157" text-anchor="middle" font-size="10" fill="#333">nav2/ (own .git/, tag jazzy)</text>
<rect x="400" y="172" width="240" height="26" rx="4" fill="#ffffff" stroke="#c98a2b" />
<text x="520" y="189" text-anchor="middle" font-size="10" fill="#333">vendor_driver/ (own .git/, v2.3.1)</text>
<line x1="320" y1="215" x2="380" y2="215" stroke="#666" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arrow2)" />
<text x="350" y="230" text-anchor="middle" font-size="9" fill="#666">vcs import</text>
</svg>

### Contribution and Review Workflow

```mermaid
flowchart TD
    A[Create short-lived feature branch] --> B[Implement change in affected package]
    B --> C[colcon build + colcon test locally]
    C --> D{Tests pass?}
    D -->|No| B
    D -->|Yes| E[Push branch, open pull/merge request]
    E --> F[CI: rebuild + ament_lint + integration tests]
    F --> G{CI green?}
    G -->|No| B
    G -->|Yes| H[Code review]
    H --> I[Merge to trunk]
    I --> J[Delete feature branch]
```

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Repository size balloons over time | Bag files or model weights committed directly to Git history | Use Git LFS or external storage; for existing history, consider `git filter-repo` to purge (coordinate carefully — rewrites history) |
| `colcon build` output accidentally committed | Missing or incomplete `.gitignore` | Add `build/`, `install/`, `log/` at workspace root before first commit |
| Fresh clone fails to build — missing packages | External dependencies not tracked via `vcstool`, only present on original developer's machine | Introduce a `.repos` manifest and document `vcs import` as a required setup step |
| Merge conflicts constantly in generated interface files | Generated message/service headers committed to Git | Ensure generated headers are `.gitignore`d — they should never be hand-edited or version-controlled |

**Related Topics**

- **`vcstool` Manifest Management for Multi-Robot Fleets**
- **Git LFS Setup for Bag Files and Sensor Datasets**
- **`bloom` Release Process and the ROS Package Index**
- **CI Pipeline Design for Multi-Package ROS2 Repositories**
- **Semantic Versioning and Changelog Automation for `package.xml`**