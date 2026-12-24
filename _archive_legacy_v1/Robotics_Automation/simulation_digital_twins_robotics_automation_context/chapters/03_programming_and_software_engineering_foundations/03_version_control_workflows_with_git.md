## Version Control Workflows with Git


### Overview

Git is the dominant distributed version control system used across robotics and simulation software development, enabling teams to track changes to code, models, and configuration files over time, collaborate concurrently without overwriting each other's work, and maintain a complete, auditable history of a project's evolution. In robotics and simulation contexts specifically, effective Git workflows must additionally account for large binary assets (simulation scenes, 3D models, trained neural network weights) and the tight coupling between code changes and hardware/simulation validation.

### Core Git Concepts

**Key Points**:

- **Repository**: A directory tracked by Git, containing the complete history of all tracked file changes, stored in a hidden `.git` subdirectory.
- **Commit**: A recorded snapshot of the repository's tracked files at a point in time, along with metadata (author, timestamp, message) and a reference to its parent commit(s), forming a chain (or graph) representing project history.
- **Branch**: A movable pointer to a specific commit, allowing multiple independent lines of development to proceed in parallel without interfering with one another until explicitly merged.
- **Merge**: Combines changes from two branches into one, automatically integrating non-conflicting changes and requiring manual resolution when the same lines of a file were changed differently on both branches.
- **Remote repository**: A version of the repository hosted elsewhere (e.g., on GitHub, GitLab, or a self-hosted server), enabling distributed collaboration through `push` (uploading local commits) and `pull`/`fetch` (downloading remote commits) operations.

### Common Branching Workflows

**Key Points**:

- **Feature branch workflow**: Each new feature or fix is developed on its own dedicated branch, created from a stable main branch, and merged back only after review and testing — isolating in-progress work from the stable codebase.
- **Trunk-based development**: Developers commit frequently and directly to a single shared main branch (or very short-lived feature branches merged quickly), favoring continuous integration and frequent small changes over long-lived isolated branches; this approach places greater reliance on automated testing to catch integration issues early. [Inference — general characterization of a well-documented workflow philosophy]
- **Git Flow**: A more structured branching model defining specific long-lived branches for ongoing development, release preparation, and production-stable code, along with conventions for feature, release, and hotfix branches — historically popular for projects with formal release cycles, though considered heavier-weight than trunk-based approaches for fast-moving projects. [Inference]
- **Pull/merge requests**: A collaboration mechanism (implemented by hosting platforms such as GitHub and GitLab) where a developer proposes merging their branch into another, enabling code review, automated testing (CI), and discussion before changes are integrated into the target branch.

### Illustration: Feature Branch Workflow

```mermaid
gitGraph
    commit id: "main: stable baseline"
    branch feature/new-controller
    checkout feature/new-controller
    commit id: "implement controller"
    commit id: "add unit tests"
    checkout main
    commit id: "hotfix: sensor bug"
    checkout feature/new-controller
    merge main
    checkout main
    merge feature/new-controller id: "merged via pull request"
```

### Version Control Considerations Specific to Robotics and Simulation

**Key Points**:

- **Large binary assets**: Simulation environments frequently involve large binary files — 3D mesh models, texture files, recorded sensor datasets, and trained neural network model weights — which standard Git handles poorly, since Git's native design is optimized for tracking line-by-line changes in text files rather than storing many large binary versions efficiently.
- **Git LFS (Large File Storage)**: An extension to Git that stores large binary files outside the main repository history (replacing them with lightweight text pointers within Git itself), commonly adopted by robotics and simulation projects to manage large assets without bloating repository size or degrading Git performance. [Inference — general characterization of a widely used but optionally adopted tool]
- **Configuration and parameter file tracking**: Robot configuration files (URDF/SDF robot description files, simulation scene definitions, controller parameter files) are typically tracked as ordinary text-based Git content, benefiting from Git's diff and merge capabilities for text, unlike opaque binary assets.
- **Reproducibility linkage between code and data**: Because simulation results and trained model performance depend on the exact code version, simulation environment configuration, and (for learned policies) the trained model weights used, robotics/ML projects commonly adopt practices that tag or record the specific Git commit hash associated with a given simulation run or trained model, supporting reproducibility and auditability of results. [Inference]
- **Submodules and monorepos**: Robotics projects with multiple interdependent components (e.g., separate perception, planning, and control packages, or a shared simulation environment used across several robot projects) commonly face a choice between Git submodules (linking separate repositories together) and a monorepo (all components in a single repository) — each with distinct trade-offs in dependency management complexity versus cross-component change coordination. [Inference]

### Comparison: Submodules vs. Monorepo

| Aspect | Git Submodules | Monorepo |
| --- | --- | --- |
| Component independence | Each component has its own history/repo | All components share one history |
| Cross-component changes | Requires coordinating updates across repos | Single atomic commit can span components |
| Tooling complexity | Additional submodule commands required | Simpler day-to-day Git usage |
| Common use case | Sharing a component across many independent projects | Tightly coupled robot software stack (e.g., ROS workspace) |

### Practical Example: A Typical Robotics Feature Development Cycle

A robotics engineer working on a new grasp-planning algorithm creates a feature branch from the main development branch, commits incremental progress as they develop and test the algorithm against a simulation environment, and includes references to the specific simulation scenario configurations used for validation in their commit messages or associated pull request description. Once testing (potentially including automated CI-triggered simulation runs) confirms the change behaves correctly, the branch is merged via a reviewed pull request, and the specific commit hash of the merge is recorded alongside any newly trained model artifacts to preserve reproducibility of the validation results. [Inference — illustrative composite workflow, not a documented specific case]

### Common Pitfalls in Robotics/Simulation Git Workflows

- **Committing large binaries directly to Git history**: Adding large simulation assets or trained model checkpoints directly to standard Git tracking (rather than Git LFS or an external artifact store) can cause repository size to grow rapidly and significantly degrade clone/fetch performance over time. [Inference]
- **Losing reproducibility linkage**: Failing to record which exact code commit and configuration produced a specific simulation result or trained model can make it difficult or impossible to later reproduce or debug that result — a particular risk in fast-moving research and development workflows. [Inference]
- **Merge conflicts in generated or binary configuration files**: Text-based configuration files that are partly auto-generated (e.g., some simulation scene formats) can produce difficult-to-resolve merge conflicts when edited concurrently by multiple contributors, motivating careful ownership conventions for such files. [Inference]

### Relevance to Simulation and Digital Twins

- **Simulation environment version tracking**: As simulation scenes, robot models, and configuration files evolve alongside application code, Git-based version control ensures that a specific simulation environment configuration used to validate a design or train a policy remains reproducible and auditable.
- **Digital thread connection**: Git commit history for control software and configuration files can serve as one component of the broader digital thread concept (discussed elsewhere in this curriculum), providing traceable lineage from a specific software version to the physical or simulated behavior it produced. [Inference]
- **CI/CD integration with simulation testing**: Modern robotics development pipelines commonly integrate automated simulation-based testing directly into Git-triggered continuous integration workflows, running a battery of simulated test scenarios automatically whenever code is pushed or a pull request is opened. [Inference]

### Related Topics

- Git LFS for large binary asset management
- Continuous integration/continuous deployment (CI/CD) for robotics
- Digital thread and traceability across the product lifecycle
- Reproducibility practices in simulation-based machine learning
- ROS workspace and package dependency management
- Code review practices for safety-critical robotics software