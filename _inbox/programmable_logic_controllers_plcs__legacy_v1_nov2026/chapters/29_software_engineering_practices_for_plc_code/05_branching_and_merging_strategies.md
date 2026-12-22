## Branching and Merging Strategies


### Overview

A **branch** is an independent line of development inside a version control repository. A **merge** is the operation that combines the changes from one branch into another. A **branching strategy** is the documented set of rules that defines which branches exist, how they are named, how long they live, who may merge into them, and what checks must pass before a merge is accepted.

Branching and merging in PLC projects is harder than in conventional software projects for these reasons:

- Many engineering tools store projects in **proprietary binary or compressed formats** that a version control system cannot merge automatically.
- The deliverable runs on **physical machinery**, so a faulty merge can produce unsafe or damaging behavior.
- The **live controller** can diverge from the repository through online edits, which makes a "merge" sometimes mean reconciling a repository with a running machine.
- Several **sites or machines** often share a common code base but carry local variations.
- **Graphical languages** (Ladder Diagram, Function Block Diagram, Sequential Function Chart) produce verbose or order-sensitive exports, so textual merges can succeed syntactically and still be logically wrong.
- Releases pass through **factory acceptance testing (FAT)** and **site acceptance testing (SAT)**, which creates natural freeze points that the branching model must respect.

**Key Points**

- Choose the strategy that fits the file format first and the team preference second. Binary projects favor short-lived branches, locking, and ownership. Text-exported projects can use parallel branches and automated merges.
- Keep branches short-lived. The longer two branches diverge, the more expensive and risky the merge.
- A successful automatic merge is not proof of correct logic. Every merge into a protected branch needs review and testing.
- Keep one branch (commonly `main`) always in a releasable, approved state that matches what has been verified on a controller.
- Behavior of merge tools, locking, and export formats varies by vendor, platform, and software version. Verify against your tooling documentation and test merges on a non-production copy.

### Core Terminology

| Term | Definition |
| --- | --- |
| Branch | A movable pointer to a line of commits |
| Trunk / mainline | The primary branch holding the approved configuration (often `main`) |
| Feature branch | A branch created to implement one change |
| Release branch | A branch that stabilizes a version for testing and deployment |
| Hotfix branch | A branch created from a released version to apply an urgent correction |
| Merge commit | A commit with two parents that joins two lines of history |
| Fast-forward merge | A merge that only moves the branch pointer, because no divergent commits exist |
| Squash merge | A merge that collapses all branch commits into one commit on the target |
| Rebase | Re-applying a branch's commits on top of a different base, rewriting history |
| Cherry-pick | Copying a single commit's changes onto another branch |
| Merge base | The most recent common ancestor of the two branches being merged |
| Conflict | Overlapping changes the system cannot reconcile automatically |
| Protected branch | A branch with rules (required review, required checks, no direct push) |
| Drift | Divergence between a repository version and the program on a controller or another branch |

### How a Three-Way Merge Works

Most version control systems merge using a **three-way merge**. They compare the *merge base* (the common ancestor), the *source branch tip*, and the *target branch tip*, line by line.

For each region of a file:

| Base | Source | Target | Result |
| --- | --- | --- | --- |
| A | A | A | A (no change) |
| A | B | A | B (only source changed) |
| A | A | C | C (only target changed) |
| A | B | B | B (both made the same change) |
| A | B | C | Conflict (both changed it differently) |

```mermaid
flowchart TD
    BASE["Merge base (common ancestor)"] --> S["Source branch tip"]
    BASE --> T["Target branch tip"]
    S --> M{"Three-way comparison"}
    T --> M
    BASE --> M
    M -- "Only one side changed" --> R1["Take the changed version automatically"]
    M -- "Both sides identical change" --> R2["Take either (identical)"]
    M -- "Both sides changed same region differently" --> R3["Conflict: manual resolution"]
    R1 --> OUT["Merged result"]
    R2 --> OUT
    R3 --> OUT
```

**Why this matters for PLC code.** A three-way merge is a textual operation. It has no knowledge of scan order, data types, or interlock semantics. Two non-overlapping changes can merge cleanly and still interact badly. For example, one branch renames a tag and another branch adds a new rung using the old name. The merge may succeed textually, and the compile or the machine behavior will then fail.

### Factors That Determine the Right Strategy

| Factor | Question | Effect on strategy |
| --- | --- | --- |
| File format | Is the project text-based, XML-exported, or an opaque binary archive? | Binary favors locking and short branches |
| Team size | How many engineers edit the same project concurrently? | Larger teams need stricter rules and automation |
| Number of installations | One machine, a product line, or many sites? | Many sites need a variant management plan |
| Release cadence | Continuous improvement or infrequent validated releases? | Infrequent releases suit release branches |
| Regulatory burden | Are validated or audited releases required? | Requires protected branches and traceable approvals |
| Testing capability | Is there simulation or automated testing? | Good testing enables more frequent merging |
| Commissioning model | Are large changes made on site under time pressure? | Needs a clear process to bring field changes back |
| Modularity | Is code split into many small files or one monolithic project? | Modular code reduces conflicts |

### Strategy 1: Trunk-Based Development

Everyone integrates small changes into a single main branch frequently, using very short-lived branches (hours to a couple of days) or committing directly.

| Aspect | Detail |
| --- | --- |
| Strengths | Minimal divergence; merges are small; continuous integration is natural |
| Weaknesses | Requires strong automated checks and discipline; incomplete work must be hidden |
| Fit for PLC | Good with text exports, simulation tests, and a team that can verify changes quickly. Poor fit with unmergeable binary files and many concurrent editors |

**Handling incomplete work.** Because unfinished logic cannot sit on `main` in a releasable state, teams use **feature flags** (also called **configuration switches**): a configuration parameter that disables new logic until it is validated.

```iecst
VAR CONSTANT
    c_Feature_NewJamLogic : BOOL := FALSE;  // Enable only after FAT of CR-0431
END_VAR

IF c_Feature_NewJamLogic THEN
    Conv01_Jam_Latched := Conv01_NewJam_Detect;
ELSE
    Conv01_Jam_Latched := Conv01_LegacyJam_Detect;
END_IF;
```

Use feature switches sparingly in PLC code. Dormant code paths add scan time, memory, and review burden, and a switch left in the program indefinitely becomes untested dead logic. Remove the switch and the unused path once the feature is validated. [Inference] In safety-related logic, dormant alternative paths are generally undesirable, and the applicable safety validation rules should govern whether they are permitted at all.

### Strategy 2: Feature Branches

Each change request gets its own branch. The branch is reviewed and tested, then merged into `main`.

```mermaid
gitGraph
    commit id: "v1.0 baseline"
    branch feature/cr-0412-valve-timeout
    checkout feature/cr-0412-valve-timeout
    commit id: "add timer"
    commit id: "add fault latch"
    checkout main
    branch feature/cr-0420-hmi-faceplate
    checkout feature/cr-0420-hmi-faceplate
    commit id: "update faceplate"
    checkout main
    merge feature/cr-0412-valve-timeout
    merge feature/cr-0420-hmi-faceplate tag: "v1.1"
```

| Aspect | Detail |
| --- | --- |
| Strengths | Isolation; clear mapping from change request to branch; review gate before merging |
| Weaknesses | Branches that live too long cause painful merges; many parallel branches multiply integration work |
| Fit for PLC | The most common choice. Works well when branches are short and files are mergeable, or when each branch touches different files |

**Naming convention.** Use a consistent, searchable pattern that carries the type and the change identifier.

| Branch type | Pattern | Example |
| --- | --- | --- |
| Feature | `feature/<cr-id>-<short-description>` | `feature/cr-0412-valve-timeout` |
| Bug fix | `fix/<ticket-id>-<short-description>` | `fix/tk-2210-sensor-polarity` |
| Hotfix | `hotfix/<site>-<short-description>` | `hotfix/site-a-estop-reset` |
| Release | `release/<version>` | `release/1.2` |
| Experiment | `spike/<short-description>` | `spike/test-opcua-gateway` |

### Strategy 3: Gitflow-Style Branching

Gitflow-style branching uses two long-lived branches (a stable `main` and an integration branch such as `develop`) plus supporting branches for features, releases, and hotfixes.

```mermaid
gitGraph
    commit id: "v1.0" tag: "v1.0"
    branch develop
    checkout develop
    commit id: "dev work"
    branch feature/a
    checkout feature/a
    commit id: "feature A"
    checkout develop
    merge feature/a
    branch release/1.1
    checkout release/1.1
    commit id: "stabilize"
    checkout main
    merge release/1.1 tag: "v1.1"
    checkout develop
    merge release/1.1
    checkout main
    branch hotfix/urgent
    checkout hotfix/urgent
    commit id: "urgent fix"
    checkout main
    merge hotfix/urgent tag: "v1.1.1"
    checkout develop
    merge hotfix/urgent
```

| Branch | Lifetime | Source | Merges into | Purpose |
| --- | --- | --- | --- | --- |
| `main` | Permanent | n/a | n/a | Released, approved configurations only |
| `develop` | Permanent | `main` | `release/*` | Integration of completed features |
| `feature/*` | Short | `develop` | `develop` | One change |
| `release/*` | Short | `develop` | `main` and `develop` | Stabilization, FAT, release notes |
| `hotfix/*` | Very short | `main` | `main` and `develop` | Urgent production fixes |

| Aspect | Detail |
| --- | --- |
| Strengths | Clear separation of released and in-development code; supports multiple supported versions; matches FAT/SAT cycles |
| Weaknesses | Heavy process; more branches means more merging; hotfixes must be merged in two places or they are lost |
| Fit for PLC | Suitable for products with periodic validated releases and several versions in the field. Excessive for a single small machine |

### Strategy 4: Release Branches and Long-Term Support

A **release branch** is cut when a version is feature-complete. Only stabilization and bug fixes are allowed on it while it goes through FAT and SAT. Older release branches can be kept alive for sites that cannot upgrade.

| Practice | Rationale |
| --- | --- |
| Cut the release branch when features freeze | Testing proceeds on a stable target |
| Allow only fixes on the release branch | Prevents scope creep during validation |
| Merge fixes forward to `main` (or `develop`) | Prevents regression in later releases |
| Tag the final commit of the release | Provides an immutable reference |
| Keep supported release branches open only as long as needed | Limits the number of versions to maintain |

**Back-porting fixes.** When a defect is fixed on `main` and an older supported release needs the same fix, **cherry-pick** the fix commit onto the release branch.

```bash
git checkout release/1.2
git cherry-pick -x 4f7a91c       # -x records the original commit id in the message
git push origin release/1.2
```

Cherry-picking copies a change but also creates a separate commit, so Git does not automatically recognize the two as the same change. Record cherry-picks in release notes and verify that the code around the change is equivalent on both branches, because the fix may rely on context that differs between versions.

### Strategy 5: Site, Machine, and Variant Management

Control systems often exist in many near-identical copies: the same machine built for different customers, or the same line at several plants. Choosing how to handle the differences is one of the most consequential branching decisions.

| Approach | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Branch per site | Each installation has its own long-lived branch | Simple to understand; full freedom per site | Branches diverge; fixes must be merged or cherry-picked into every branch; high long-term cost |
| Single code base with configuration data | One program; site differences live in configuration files, recipes, parameter sets, or data blocks | Fixes apply everywhere; least divergence | Requires up-front design for configurability; more complex configuration management |
| Shared libraries plus per-site project | Common logic in versioned libraries; per-site repository assembles them | Balance of reuse and local freedom | Library version management required |
| Conditional compilation or option switches | One code base with options selected at build or configuration time | One source to maintain | Dormant code paths; testing matrix grows with options |

```mermaid
flowchart TD
    A["Many similar installations?"] -->|No| B["Single repository, feature branches"]
    A -->|Yes| C{"Do differences exceed what configuration data can express?"}
    C -->|No| D["Single code base + per-site configuration files"]
    C -->|Yes| E{"Is most logic shared?"}
    E -->|Yes| F["Shared versioned libraries + per-site projects"]
    E -->|No| G["Per-site branches or repositories, with a documented backport process"]
```

**Recommendation pattern.** [Inference] Where possible, move variation out of logic and into data (parameters, configuration structures, recipe or option tables). This reduces the number of divergent code lines and makes merging unnecessary for routine site differences. Long-lived per-site branches are generally the most expensive option to maintain, so use them only when variation truly cannot be expressed as data.

### Merge Methods Compared

| Method | History result | Preserves branch commits | Rewrites history | Typical use |
| --- | --- | --- | --- | --- |
| Merge commit (`--no-ff`) | Explicit merge point with two parents | Yes | No | Default for protected branches; clear traceability to a change request |
| Fast-forward | Linear history, no merge commit | Yes | No | Small, up-to-date branches |
| Squash merge | One commit per branch on the target | No (collapsed) | Yes (for the branch commits) | Noisy branches; clean main history |
| Rebase then merge | Linear history; commits re-applied | Yes (re-created) | Yes | Keeping a branch current before merging |

```bash
# Explicit merge commit (always creates a merge commit, preserving the branch shape)
git checkout main
git merge --no-ff feature/cr-0412-valve-timeout

# Squash merge (one commit on main)
git merge --squash feature/cr-0412-valve-timeout
git commit -m "Add valve travel supervision (CR-0412)"

# Update a feature branch with the latest main (merge variant)
git checkout feature/cr-0412-valve-timeout
git merge main

# Update a feature branch with the latest main (rebase variant, private branches only)
git rebase main
```

| Guidance | Rationale |
| --- | --- |
| Prefer `--no-ff` merge commits for merging into `main` | Keeps a visible record of each change request's integration |
| Rebase only branches that no one else uses | Rebasing rewrites commit identifiers and breaks others' copies |
| Never rebase or force-push shared or protected branches | Destroys audit history and can orphan others' work |
| Prefer squash merging only if the branch commits carry no audit value | Squashing hides intermediate history that reviewers or auditors may need |

### Merging Binary and Proprietary Project Files

When the project is stored as a binary archive, the VCS cannot compute a meaningful merge. The options are:

| Option | How it works | Trade-off |
| --- | --- | --- |
| Exclusive locking | One engineer holds a lock on the file while editing | Prevents conflicts; serializes work |
| Ownership by file or area | Each program or module is edited by one assigned person | Needs a modular project structure |
| Modular project design | Split logic into many small files, libraries, or programs | Reduces collision probability |
| Vendor merge or compare tool | Use the engineering software's own compare and import features | Capability and quality vary by vendor and version |
| Text export merge | Export to a text or XML format, merge as text, re-import | Requires reliable round-trip; verify carefully |
| Manual re-application | Engineer repeats one branch's changes in the other project | Slow and error-prone; keep branches short to limit it |

```mermaid
flowchart TD
    A["Two branches both changed the project"] --> B{"Is the project file mergeable as text?"}
    B -->|Yes| C["Run VCS merge, resolve conflicts, compile and test"]
    B -->|No| D{"Does the vendor tool provide compare/merge or import?"}
    D -->|Yes| E["Use vendor tool: compare, import selected changes, compile and test"]
    D -->|No| F["Pick the authoritative branch; manually re-apply other changes from the diff report"]
    C --> G["Peer review and simulation test"]
    E --> G
    F --> G
    G --> H["Merge approved result into protected branch"]
```

**Practical rule.** When a file cannot be merged, avoid creating the situation in the first place: lock before editing, keep branches short, and split work along file boundaries.

**Locking with Git LFS (example, if server support exists):**

```bash
git lfs lock plc/project/Line2_Main.acd
# ... edit, save, commit, push ...
git lfs unlock plc/project/Line2_Main.acd
```

The file name above is illustrative. Replace it with the actual project file. Lock support depends on the hosting platform.

### Conflict Detection and Resolution

A **conflict** occurs when two branches change the same region differently. Git marks the region in the file.

**Example**

Conflict markers in a Structured Text file:



```
<<<<<<< HEAD
Tank01_Inlet_Close_Cmd := Tank01_Level_PV > 90.0;
=======
Tank01_Inlet_Close_Cmd := Tank01_Level_PV > c_Level_InletClose_Pct;
>>>>>>> feature/cr-0425-level-constants
```

Resolution steps:

1. Understand both intents. The target (`HEAD`) side changed the limit value. The source side replaced the literal with a named constant.
2. Combine both intents. Use the named constant and update its value to match the new limit.
3. Remove all conflict markers.
4. Compile and test.



```
Tank01_Inlet_Close_Cmd := Tank01_Level_PV > c_Level_InletClose_Pct;
// and in the constant declaration: c_Level_InletClose_Pct := 90.0;
```

```bash
git status                         # lists files with conflicts
# edit each conflicted file, remove markers, then:
git add <resolved-file>
git commit                         # completes the merge
```

**Conflict-prevention measures**

| Measure | Effect |
| --- | --- |
| Frequent small merges from `main` into long branches | Conflicts appear while still small |
| Separate commits for renames and formatting | Reduces large, meaningless conflicts |
| Consistent export normalization (stable ordering, no timestamps) | Prevents false conflicts |
| Modular code in many files | Lowers the chance two engineers touch the same file |
| Communication and ownership | Prevents duplicate work on the same logic |
| Avoid mass reformatting on shared branches | Prevents huge conflicts |

**Semantic conflicts.** A merge can complete without any textual conflict and still produce wrong behavior. Common examples:

| Scenario | Why a textual merge misses it |
| --- | --- |
| Branch A renames a tag; Branch B adds logic using the old name | Different lines; compile error or, worse, a silently different tag |
| Branch A changes a UDT; Branch B adds code that assumes the old layout | Different files; type mismatch or wrong data |
| Both branches add a routine to the main task order | Execution order becomes unintended |
| Both branches use the same spare memory area or address | No textual overlap; runtime data corruption |
| Branch A changes a timer's meaning; Branch B relies on the old meaning | Logic remains syntactically valid |
| Two branches change the I/O configuration differently | Different files; hardware mismatch |

Because semantic conflicts are invisible to the merge tool, the answer is a mandatory **compile, static check, and simulation test after every merge**, not only after conflicts.

### Post-Merge Verification

```mermaid
flowchart LR
    A["Merge completed"] --> B["Compile / verify project"]
    B --> C{"Compile clean?"}
    C -- No --> D["Fix references, types, duplicates"]
    D --> B
    C -- Yes --> E["Run lint: naming, headers, magic numbers"]
    E --> F["Run simulation or unit tests"]
    F --> G{"Tests pass?"}
    G -- No --> H["Investigate and correct"]
    H --> B
    G -- Yes --> I["Peer review of merged result"]
    I --> J["Approve and tag if releasing"]
```

Checklist of post-merge checks:

| Check | Purpose |
| --- | --- |
| Full compile or project verify | Catches unresolved references and type errors |
| Duplicate-name and duplicate-address scan | Detects collisions between branches |
| Cross-reference review of changed tags | Detects unintended usage |
| Simulation of affected sequences | Confirms intended behavior |
| Interface compatibility check for changed blocks | Detects broken callers |
| Review of the merged diff, not only each branch's diff | The combination may differ from either branch |
| Compare against the controller before download | Detects unrecorded online changes |

### Handling Online and Field Changes

Online edits during commissioning or troubleshooting are the largest source of drift between a controller and the repository. Each field change is effectively an unplanned branch that exists only in the controller.

```mermaid
flowchart TD
    A["Engineer edits controller online on site"] --> B["Save the as-running project from the controller"]
    B --> C["Create a field branch from the last released tag"]
    C --> D["Commit as-running project with change description"]
    D --> E["Compare field branch with the released baseline"]
    E --> F["Review: keep, revise, or revert each change"]
    F --> G["Merge approved changes into main via normal review"]
    G --> H["Re-test and tag a new release"]
    H --> I["Download and verify so controller and repository match again"]
```

Rules:

1. Capture the controller's as-running state the same day the change is made.
2. Commit it to a dedicated branch (for example `field/site-a-2025-03-14`) based on the released tag the site was running.
3. Review the difference against that baseline, and decide for each change whether it enters `main`, is revised, or is reverted.
4. Do not merge field changes into `main` without the same review and testing as any other change.
5. After merging, deploy a verified release so the controller and repository agree.

### Protecting Branches

A **protected branch** enforces rules that cannot be bypassed by an individual.

| Rule | Purpose |
| --- | --- |
| No direct pushes to `main` | Forces changes through review |
| Require at least one (or two for safety-related code) approving reviewers | Independent review |
| Require passing automated checks | Prevents merging broken or non-compliant code |
| Require branch to be up to date before merge | Reduces integration surprises |
| Block force-pushes and branch deletion | Preserves history and audit trail |
| Require signed commits (where used) | Author verification |
| Restrict who can merge or tag releases | Role separation |
| Require linked change request | Traceability |

The configuration of these rules is a feature of the hosting platform, and the available options differ among providers. Verify what your server supports.

### Code Review in the Merge Process

| Review item | Question |
| --- | --- |
| Intent | Does the branch implement exactly the approved change request? |
| Scope | Are unrelated changes included? |
| Safety | Are interlocks, safe states, and fault handling preserved? |
| Interfaces | Are changes to tags, blocks, or UDTs compatible with all users, including HMI and historian? |
| Merge integrity | If the branch was merged with another, was the combined result retested? |
| Test evidence | Are simulation or FAT results attached? |
| Deployment impact | Does the merge require a download, a restart, or a process stop? |
| Rollback | Is there a clear revert plan? |

For binary projects where the pull request shows no readable diff, require a vendor compare report, a written summary of changes, and a second engineer's inspection of the project.

### Reverting and Recovering

| Situation | Approach |
| --- | --- |
| Undo a merged change safely on a shared branch | `git revert` creates a new commit that reverses the change and preserves history |
| Recover a deleted branch | Find the commit with `git reflog` or the hosting platform, then recreate the branch |
| Restore a known-good file version | `git checkout <tag-or-commit> -- <path>` |
| Roll back a release | Re-deploy the previous tagged release and verify against the controller |

```bash
# Undo a merge commit on main (-m 1 keeps the mainline parent)
git revert -m 1 <merge-commit-id>

# Restore a single file from a tagged release
git checkout v1.0.0 -- plc/export/ValveBlock.st

# Find and recover a lost commit
git reflog
git branch recovered-work <commit-id>
```

Avoid `git reset --hard` and force-push on shared branches. They rewrite or discard history and can permanently remove work that auditors or colleagues depend on.

### Release Tagging and the Merge Flow

```mermaid
flowchart LR
    F["Feature branches"] --> I["Integration (develop or main)"]
    I --> R["Release branch (feature freeze)"]
    R --> T["FAT / SAT on release candidate"]
    T --> P{"Accepted?"}
    P -- No --> X["Fix on release branch"]
    X --> T
    P -- Yes --> M["Merge to main and tag vX.Y.Z"]
    M --> B["Merge fixes back to integration branch"]
    M --> D["Deploy and verify against controller"]
```

Practices:

- Tag every release that reaches a plant, using a consistent pattern such as `v1.2.0`.
- Never move or delete a release tag. If an error is found, create a new version.
- Merge release-branch fixes back into the integration branch so they are not lost.
- Record in the release notes which change requests are included.

```bash
git tag -a v1.2.0 -m "Release 1.2.0 (CR-0412, CR-0425)"
git push origin v1.2.0
```

### Choosing a Strategy: Decision Guide

| Situation | Suggested strategy |
| --- | --- |
| Single machine, one or two engineers, text-based project | Trunk-based or simple feature branches |
| Team with binary project files and no merge support | Short feature branches with locking and strict file ownership |
| Product with periodic validated releases (FAT/SAT) | Feature branches plus release branches |
| Several supported versions in the field | Gitflow-style with long-term support release branches |
| Many near-identical sites | Single code base with configuration data, plus shared versioned libraries |
| Regulated environment | Any of the above, with protected branches, required reviews, signed tags, and change-request linkage |
| Large team with strong automated testing | Trunk-based with feature switches and continuous integration |

[Inference] These recommendations are general guidance. The best fit depends on team skills, tooling, and risk tolerance, and it should be adjusted after observing where merges cause the most pain.

### Common Anti-Patterns

| Anti-pattern | Problem | Better practice |
| --- | --- | --- |
| Long-lived feature branches | Large, risky merges | Merge small and often; keep branches short |
| One branch per site with no backport plan | Divergence; fixes lost | Move variation into data; define backport process |
| Merging without recompiling and testing | Semantic conflicts reach the plant | Mandatory post-merge verification |
| Editing binary files in parallel | Lost work | Lock or assign ownership |
| Rebasing shared branches | Broken histories for colleagues | Rebase only private branches |
| Force-pushing to `main` | Destroyed audit trail | Protect `main` |
| Hotfix applied to one branch only | Fix lost in later releases | Merge hotfixes into every affected line |
| Mixing reformatting with logic changes | Unreadable diffs and conflicts | Separate commits |
| Field changes never captured | Repository diverges from reality | Capture and review as-running state |
| Merging directly from an unreviewed field copy | Unreviewed logic enters `main` | Use a field branch and normal review |
| Unlabeled branches (`test`, `new`, `temp2`) | Nobody knows their purpose | Naming convention with identifiers |
| Stale branches never deleted | Clutter and confusion | Delete merged branches; keep tags |
| Feature switches left in forever | Dormant, untested logic | Remove after validation |

### Branch Hygiene and Governance

1. **Document the strategy.** Write the branch types, naming patterns, merge rules, and review requirements in a short standard that every engineer can find in the repository.
2. **Set a maximum branch lifetime.** For example, flag any branch older than two weeks for review.
3. **Delete merged branches.** The history and tags preserve everything needed.
4. **Automate enforcement.** Use branch protection rules and CI checks rather than relying on memory.
5. **Review merge pain.** If merges are repeatedly painful, shorten branches, modularize the project, or change the strategy.
6. **Train the team.** Practice resolving a conflict and reverting a merge on a training repository before it matters on a live project.

**Example**

A shell snippet that lists branches not updated in the last 30 days (a starting point for hygiene reviews):

```bash
#!/bin/sh
# List remote branches whose last commit is older than 30 days
cutoff=$(date -d '30 days ago' +%s 2>/dev/null || date -v-30d +%s)

git fetch --prune
git for-each-ref --format='%(committerdate:unix) %(refname:short)' refs/remotes/origin |
while read ts name; do
    if [ "$ts'' -lt ''$cutoff" ]; then
        echo "STALE: $name"
    fi
done
```

**Output**



```
STALE: origin/feature/cr-0301-old-experiment
STALE: origin/spike/test-opcua-gateway
```

The `date` option syntax differs between GNU and BSD systems, which is why the script tries both forms. Behavior may vary by operating system.

### Review Checklist

- [ ] Is the branching strategy documented and known to the whole team?
- [ ] Does the strategy match the file format (mergeable text versus binary)?
- [ ] Are branches short-lived and named with a consistent pattern including a change identifier?
- [ ] Is `main` protected, with required review and passing checks?
- [ ] Are binary files handled with locking, ownership, or vendor merge tools?
- [ ] Is every merge followed by compile, static checks, and simulation tests?
- [ ] Are renames and reformatting committed separately from logic changes?
- [ ] Are hotfixes merged into every affected line?
- [ ] Are online and field changes captured on a dedicated branch and reviewed before merging?
- [ ] Is site variation expressed as data or shared libraries where possible?
- [ ] Are releases tagged immutably and recorded in release notes?
- [ ] Are merged and stale branches removed regularly?
- [ ] Has the team practiced conflict resolution and revert procedures?

**Conclusion**

Effective branching and merging for PLC projects balances the needs of collaboration against the realities of proprietary file formats, physical risk, and long-lived installations. Short-lived branches tied to change requests, a protected mainline that always reflects an approved state, explicit merge methods, and a mandatory compile-and-test step after every merge form the core of a dependable approach. Binary project files call for locking, file ownership, modular design, or vendor compare tools. Multi-site deployments are best handled by moving variation into data and shared versioned libraries rather than multiplying long-lived branches. Field changes should be treated as branches of their own and brought back through normal review. Because merge capabilities, export formats, and locking support differ among vendors and hosting platforms, validate the chosen workflow on a non-production copy before adopting it for live systems.

**Related Topics**

- Version Control for Control Projects
- Git Fundamentals: Commits, Branches, Tags, and Remotes
- Rebase, Cherry-Pick, and Interactive History Editing
- Git LFS and File Locking for Binary Assets
- Text Export Formats for PLC Projects (PLCopen XML, Structured Text)
- Variant and Configuration Management for Multi-Site Control Systems
- Library Versioning and Dependency Management for Function Blocks
- Code Review Practices and Pull Request Checklists
- Continuous Integration and Automated Testing for PLC Code
- Simulation and Virtual Commissioning
- Release Management and Deployment Verification
- Change Management and Management of Change (MOC) Procedures