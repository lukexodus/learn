## Contributing to Open Source ROS Packages


### Overview

Contributing to open source ROS 2 packages means participating in the community-maintained ecosystem of packages that make up much of the ROS 2 landscape — submitting bug fixes, new features, documentation improvements, or entirely new packages back to the projects the robotics community relies on. This item covers the practical workflow, conventions, and expectations involved in making a contribution that is likely to be accepted, using the general open-source contribution model as applied specifically to ROS 2's package and repository structure.

### Why Contribute

- **Ecosystem dependency**: Most ROS 2 development relies on packages built and maintained by others (Nav2, MoveIt2, `ros2_control`, DDS implementations); contributing back sustains the ecosystem that individual projects depend on.
- **Faster fixes for your own use case**: A bug encountered in a dependency is often more durably fixed by contributing the fix upstream than by maintaining a local patch indefinitely, which drifts further from upstream with each release.
- **Community standing and learning**: Contributing to widely-used packages exposes a contributor to code review from experienced maintainers and community coding conventions, a valuable learning path beyond what solo project work provides.

### Finding a Package and an Issue to Work On

```mermaid
flowchart TD
    A[Identify Package of Interest] --> B[Check Issue Tracker]
    B --> C{Suitable Issue Found?}
    C -->|Yes, labeled good-first-issue| D[Comment to Claim/Discuss]
    C -->|No obvious issue| E[Encountered Bug Yourself?]
    E -->|Yes| F[Search Existing Issues First]
    F --> G{Already Reported?}
    G -->|No| H[File New Issue]
    G -->|Yes| I[Add Context/Comment]
    D --> J[Begin Work]
    H --> J
```

- **Starting from an existing bug or gap**: Contributions often originate from a real need encountered during your own project work — a missing feature, a bug, or unclear documentation discovered while using the package.
- **Issue trackers and labels**: Most active ROS 2 packages use GitHub issues, often labeled (`good first issue`, `help wanted`, `bug`) to indicate contribution-friendly entry points for newcomers.
- **Discussing before large changes**: For anything beyond a small, obvious fix, opening an issue or commenting on an existing one to discuss the intended approach before writing substantial code avoids wasted effort if the maintainers have a different design preference in mind.
- **ROS Index and Discourse as discovery tools**: Finding the correct upstream repository (per the package discovery workflow via ROS Index) and checking ROS Discourse for related community discussion helps confirm whether an issue is already known or being actively worked on elsewhere.

### Understanding Package Conventions Before Contributing

ROS 2 packages generally follow shared structural and style conventions, and consistency with these is typically a prerequisite for an accepted contribution:

- **`package.xml` and build system conventions**: Understanding the package's build system (`ament_cmake` or `ament_python`) and its existing dependency declarations before adding new dependencies, to avoid introducing unnecessary or conflicting requirements.
- **Style guides**: Many ROS 2 packages follow the ROS 2 style guide conventions (enforced via `ament_lint` tools — `ament_cpplint`, `ament_flake8`, `ament_uncrustify`) for C++/Python code formatting; running these linters locally before submitting avoids easily-avoidable review friction.
- **Testing conventions**: Understanding how the package structures its tests (`ament_cmake_gtest`, `ament_cmake_pytest`, `launch_testing` for integration tests) so a contribution includes tests following the same patterns as existing code, rather than introducing an inconsistent testing approach.
- **Contributing guide**: Many repositories include a `CONTRIBUTING.md` file documenting project-specific expectations (commit message format, required sign-off, branch naming) that should be read before submitting, since these conventions vary by project even within the broader ROS 2 ecosystem.

### Contribution Workflow

```mermaid
flowchart LR
    A[Fork Repository] --> B[Create Feature Branch]
    B --> C[Implement Change]
    C --> D[Run Local Tests & Linters]
    D --> E[Commit with Clear Message]
    E --> F[Push to Fork]
    F --> G[Open Pull Request]
    G --> H[Address CI Failures]
    H --> I[Respond to Review Comments]
    I --> J{Approved?}
    J -->|Yes| K[Merged by Maintainer]
    J -->|Changes Requested| I
```

```bash
git clone https://github.com/yourusername/nav2_costmap_2d.git
cd nav2_costmap_2d
git checkout -b fix-inflation-layer-bug

# Make changes...
colcon build --packages-select nav2_costmap_2d
colcon test --packages-select nav2_costmap_2d
ament_uncrustify --reformat src/

git add .
git commit -m "Fix inflation layer bounds calculation for negative coordinates"
git push origin fix-inflation-layer-bug
```

This follows the standard fork-branch-PR GitHub workflow common across open source generally, with the ROS 2-specific addition of building and testing the change within a properly sourced `colcon` workspace before submitting, to ensure the contribution actually builds and passes the package's existing test suite.

### Writing Good Commit Messages and PR Descriptions

- **Clear, descriptive commit messages**: Explaining what changed and why, not just restating the diff — future maintainers reviewing history benefit from understanding intent, not just mechanics.
- **PR description linking the issue**: Referencing the related issue number (e.g., "Fixes #142") and briefly describing the change's motivation and approach, giving reviewers context before reading the diff.
- **Scoped, focused changes**: A pull request addressing one clear issue or feature is substantially easier to review and merge than a large, multi-purpose change bundling unrelated fixes — reviewers are more likely to request splitting an overly broad PR than to review it efficiently as-is.

### CI and Automated Checks

Most actively maintained ROS 2 packages run CI (following the general CI/CD pipeline patterns applicable to ROS 2 projects, often using `industrial_ci` or similar ROS-specific tooling) on every pull request:

```mermaid
flowchart TD
    A[PR Opened] --> B[CI Triggered]
    B --> C[Lint Checks]
    B --> D[Build Across Supported Distributions]
    B --> E[Unit/Integration Tests]
    C --> F{All Checks Pass?}
    D --> F
    E --> F
    F -->|No| G[Fix Issues, Push Update]
    F -->|Yes| H[Ready for Maintainer Review]
    G --> B
```

A contribution failing CI checks (lint violations, build failures across a distribution matrix, test failures) is generally expected to be fixed by the contributor before a maintainer will invest review time, rather than being reviewed and merged with known CI failures.

### Code Review Process

- **Responsiveness matters**: Promptly addressing reviewer feedback and requested changes keeps momentum on a contribution; a stalled PR (no response to review comments for an extended period) is more likely to go stale or be closed by maintainers managing a large open PR backlog.
- **Review as collaborative improvement, not rejection**: Requested changes typically reflect maintainers' deeper familiarity with the codebase's edge cases and conventions rather than a judgment on the contributor's competence; treating review comments as opportunities to improve the contribution rather than obstacles generally leads to smoother collaboration.
- **Maintainer bandwidth considerations**: Many ROS 2 package maintainers are volunteers or have limited bandwidth for review; patience with review turnaround time, and understanding that smaller, well-tested, clearly-described PRs generally receive faster attention than large or under-documented ones, sets realistic expectations.

### Contributing Beyond Code

- **Documentation improvements**: Fixing unclear README instructions, adding missing parameter documentation, or improving API documentation comments are valuable, lower-barrier-to-entry contributions particularly suitable for newcomers to a codebase.
- **Issue triage**: Reproducing and clarifying reported bugs, or confirming whether an old issue is still relevant against the current codebase, is a valuable contribution that doesn't require deep familiarity with the package's implementation.
- **Answering community questions**: Participating in ROS Discourse or Robotics Stack Exchange discussions, sharing usage experience or troubleshooting help, supports the ecosystem in ways distinct from direct code contribution.

### Licensing Considerations

Since ROS 2 packages follow a federated repository model with per-repository licensing, contributors should confirm they understand and can comply with a given package's license terms (Apache 2.0 and BSD variants are common across the ROS 2 ecosystem, though not universal), and that any contributed code is either original work or appropriately licensed for inclusion, since maintainers generally cannot accept contributions with unclear or incompatible licensing provenance.

### Common Pitfalls

- Submitting a large, unscoped pull request bundling multiple unrelated changes, making it disproportionately difficult and time-consuming for a maintainer to review compared to several smaller, focused PRs.
- Skipping local build/test verification before submitting, resulting in immediate CI failures that could have been caught and fixed before consuming reviewer attention.
- Not reading a project's `CONTRIBUTING.md` or existing code style before submitting, producing a contribution that requires substantial rework to match project conventions.
- Proposing a significant design change or new feature without prior discussion via an issue, risking substantial wasted implementation effort if maintainers have a different architectural preference.
- Becoming unresponsive to review feedback for an extended period, causing an otherwise mergeable contribution to stall or be closed due to inactivity.

**Related Topics**

- Discovering Packages via ROS Index
- ROS 2 Style Guide and `ament_lint` Tooling
- CI/CD Pipelines for Robotics Software
- `launch_testing` and Integration Testing Patterns
- ROS Discourse and Community Engagement
- System Architecture Documentation Practices
- ROS1 catkin Build System