## Version Control Practices Supporting V&V


### Definition and Scope

Version control practices supporting V&V encompass the branching, tagging, commit-discipline, and repository-structuring conventions that make a source-code and artifact history usable as verification evidence rather than merely a change log. In safety-critical and regulated software/robotics contexts, the version control system (VCS) is frequently the authoritative record establishing exactly which code, configuration, and test artifacts were verified together, when, and under what review — making VCS practice itself a V&V infrastructure concern, not purely a software-engineering convenience.

The scope covers four interlocking practice areas:

- **Repository structure and artifact scope**: what is version-controlled (source, test cases, requirements-as-code, build scripts, calibration/configuration data) and how it is organized to preserve traceability.
- **Branching and merge strategy**: how parallel development, release stabilization, and safety-critical hotfixes are isolated without compromising the verified state of released baselines.
- **Commit and tagging discipline**: how individual changes and release points are recorded with sufficient metadata to support traceability, audit, and reproducibility.
- **Baseline and configuration management integration**: how a version-controlled snapshot becomes a formally identified, immutable baseline against which verification evidence is recorded.

### Key Points

- **A verified baseline must be an immutable, unambiguous snapshot.** For any V&V claim ("this build passed integration testing") to be meaningful and auditable later, the exact source state that was tested must be reproducible byte-for-byte from the VCS — typically via an immutable tag or commit hash referenced in the test execution record, never via a mutable branch pointer (like the tip of `main`) that can change after the fact.
- **Branching strategy directly determines whether verification evidence stays valid.** If ongoing development on a shared branch can silently alter code that has already been verified against a release candidate, the verification evidence becomes stale without any explicit signal; release/stabilization branches, isolated from unrelated ongoing development, are the standard mechanism to prevent verified code from being unknowingly modified before release.
- **Commit granularity and message discipline are traceability infrastructure, not style preference.** Commits that bundle unrelated changes, or that lack a reference to the requirement/issue/defect they address, break the ability to answer "which change satisfied requirement X" or "which change introduced this regression" — both of which are core V&V and root-cause-analysis questions; enforced commit conventions (e.g., mandatory issue-ID references, atomic single-purpose commits) exist specifically to keep these questions answerable.
- **Protected branches and required reviews are a control, not a courtesy.** For regulated codebases, direct pushes to release or safety-critical branches bypassing review defeat the purpose of any process requiring human review of safety-relevant changes; branch protection rules (required pull-request review, required passing CI status, restricted force-push/history-rewrite) are the technical enforcement mechanism for process requirements that would otherwise be only procedurally (not technically) mandated.
- **Reproducible builds depend on version-controlling the full build closure, not just application source.** If build tool versions, compiler flags, dependency versions, or calibration/configuration data are not version-controlled alongside source (or are not pinned to specific, recorded versions), a "rebuild from the same commit" may not reproduce the originally verified binary — a critical gap for any V&V claim that assumes the tested artifact and the released artifact are identical.
- **Tags provide the durable link between VCS state and V&V records, but only if applied consistently and immutably.** A tag applied at the moment of a formal verification milestone (e.g., `v2.3.0-verified`, or a baseline identifier matching a configuration management record) is what allows a test report, months or years later, to be traced back to an exact, reproducible source state — this requires organizational discipline to tag consistently and to never move or delete tags once published.
- **Merge strategy affects both history clarity and bisectability.** Squash-merging collapses a feature's development history into a single commit (simplifying the mainline history for traceability but losing intermediate development detail), while preserving full merge history retains fine-grained detail useful for `git bisect`-style regression localization at the cost of a noisier mainline; the choice should be made deliberately based on which trade-off better serves the project's traceability and defect-isolation needs, rather than defaulting without consideration.
- **Signed commits/tags and access control support integrity assurance for high-assurance contexts.** Where supply-chain integrity or non-repudiation of who authored/approved a change matters (common in safety-critical and security-sensitive robotics), cryptographically signed commits and tags, combined with strict repository access control, provide evidence that recorded authorship/approval cannot be silently altered after the fact.

### Branching Strategy Comparison for V&V Contexts

| Strategy | Isolation of Verified Baselines | Traceability Clarity | Typical Fit |
| --- | --- | --- | --- |
| Trunk-based development (short-lived feature branches, frequent merge to main) | Requires disciplined release tagging since main is continuously moving | High commit-level granularity; needs tagging discipline for baseline clarity | Fast-moving teams with strong CI gating and frequent releases |
| Release-branch model (dedicated stabilization branch per release) | Strong — release branch isolated from ongoing mainline development | Clear release-to-verification mapping via branch + tag | Regulated/safety-critical releases with formal verification milestones |
| GitFlow-style (develop/release/hotfix branch hierarchy) | Strong, with explicit hotfix isolation from in-progress development | High structural clarity, more process overhead | Long release cycles with parallel maintenance of prior releases |
| Long-lived feature branches | Weak — divergence risk and delayed integration testing | Poor — integration-time defects hard to attribute to a specific change | Generally discouraged for V&V-heavy contexts due to delayed verification |

### Baseline Identification Workflow

```mermaid
flowchart TD
    A[Feature/fix development on branch] --> B[Pull request with required review]
    B --> C{CI gate: build + automated tests + static analysis}
    C -->|Fail| A
    C -->|Pass| D[Merge to release/stabilization branch]
    D --> E[Integration test campaign against branch tip]
    E --> F{All planned verification activities pass?}
    F -->|No| G[Defect logged, linked to requirement]
    G --> A
    F -->|Yes| H[Tag immutable baseline: e.g. v2.3.0-verified]
    H --> I[Record baseline identifier in test/config management record]
    I --> J[Baseline becomes reference for release or further V&V milestones]
    J --> K[Any further change requires new branch, new verification cycle]
```

### Reference Architecture: VCS as V&V Evidence Infrastructure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="sans-serif">
<text x="450" y="28" font-size="18" font-weight="bold" text-anchor="middle">Version Control as V&amp;V Evidence Infrastructure (svg_diagram)</text>
<rect x="30" y="60" width="240" height="90" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="150" y="88" font-size="13" text-anchor="middle" font-weight="bold">Feature Branches</text>
<text x="150" y="108" font-size="11" text-anchor="middle">Atomic commits, issue-ID linked</text>
<text x="150" y="126" font-size="11" text-anchor="middle">PR review required</text>
<rect x="330" y="60" width="240" height="90" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="450" y="88" font-size="13" text-anchor="middle" font-weight="bold">Protected Release Branch</text>
<text x="450" y="108" font-size="11" text-anchor="middle">Isolated from unrelated dev</text>
<text x="450" y="126" font-size="11" text-anchor="middle">Required CI status + review</text>
<rect x="630" y="60" width="240" height="90" rx="8" fill="#dcfce7" stroke="#14532d" stroke-width="2" />
<text x="750" y="88" font-size="13" text-anchor="middle" font-weight="bold">Immutable Verified Tag</text>
<text x="750" y="108" font-size="11" text-anchor="middle">e.g. v2.3.0-verified</text>
<text x="750" y="126" font-size="11" text-anchor="middle">Never moved or deleted</text>
<line x1="270" y1="105" x2="330" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#arrow6)" />
<line x1="570" y1="105" x2="630" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#arrow6)" />
<rect x="180" y="200" width="540" height="90" rx="8" fill="#ede9fe" stroke="#4c1d95" stroke-width="2" />
<text x="450" y="228" font-size="13" text-anchor="middle" font-weight="bold">Build Closure (version-controlled)</text>
<text x="450" y="250" font-size="11" text-anchor="middle">Source + build scripts + pinned dependency versions</text>
<text x="450" y="268" font-size="11" text-anchor="middle">+ configuration/calibration data</text>
<line x1="750" y1="150" x2="450" y2="200" stroke="#334155" stroke-width="2" marker-end="url(#arrow6)" />
<rect x="130" y="330" width="640" height="100" rx="8" fill="#fee2e2" stroke="#7f1d1d" stroke-width="2" />
<text x="450" y="355" font-size="13" text-anchor="middle" font-weight="bold">V&amp;V Evidence Linkage</text>
<text x="450" y="378" font-size="11" text-anchor="middle">Test execution record references exact commit hash / tag</text>
<text x="450" y="398" font-size="11" text-anchor="middle">Reproducible rebuild from tag ⇔ traceable to verification report</text>
<line x1="450" y1="290" x2="450" y2="330" stroke="#334155" stroke-width="2" marker-end="url(#arrow6)" />
</svg>

### Example: Version Control Discipline for a Safety-Critical Firmware Release

**Scenario**: A robotics control firmware team must produce a verified release baseline for a collision-avoidance subsystem, with full reproducibility and traceability required for a compliance audit.

**Step 1 — Repository scope**: The repository includes application source, unit/integration test source, build scripts, and a pinned lockfile for all third-party dependency versions; compiler toolchain version is recorded in a version-controlled build configuration file rather than assumed from the local development environment.

**Step 2 — Branch isolation for the release**: A `release/2.3` branch is cut from `main` once feature-complete, isolating it from unrelated ongoing feature development on `main`; only reviewed, CI-gated fixes targeting this specific release are merged into `release/2.3`.

**Step 3 — Commit discipline**: Each commit on `release/2.3` references the specific defect or requirement ID it addresses (e.g., `Fixes REQ-4821: correct obstacle-distance threshold rounding`), and commits are kept atomic — one logical change per commit — to preserve bisectability if a regression is later found.

**Step 4 — Protected branch enforcement**: `release/2.3` is configured with branch protection requiring at least one independent reviewer approval, a passing CI status (build + automated test suite + static analysis), and disallowing force-push or history rewriting, technically enforcing the review policy rather than relying on procedural compliance alone.

**Step 5 — Integration verification campaign**: The full planned V&V test campaign (unit, integration, HIL) executes against the current `release/2.3` branch tip; all results are recorded referencing the specific commit hash tested, not merely "the release/2.3 branch" as a moving target.

**Step 6 — Immutable baseline tagging**: Upon successful completion of the verification campaign, the exact commit is tagged `v2.3.0-verified`; this tag is recorded as immutable (protected from deletion or re-pointing) in repository configuration, and this tag identifier becomes the formal baseline identifier referenced in the configuration management record and compliance documentation.

**Step 7 — Reproducibility check**: As part of the release process, the build is independently reproduced from a clean checkout of the `v2.3.0-verified` tag on a separate build environment to confirm the build closure is complete and the artifact matches the originally tested build, closing the loop between "what was verified" and "what will be deployed."

### Common Pitfalls

- **Referencing a branch name instead of a commit hash or immutable tag in verification records.** "Tested against `release/2.3`" is ambiguous and potentially false after any subsequent commit to that branch; verification records must reference an immutable identifier.
- **Allowing hotfixes to bypass the review/CI gate under time pressure.** Emergency fixes to safety-critical release branches are exactly the changes most in need of review discipline, not a justified exception to it; a defined expedited-but-still-gated hotfix process (rather than an ungated bypass) preserves both speed and control integrity.
- **Incomplete build closure version control.** Omitting compiler/toolchain version pinning, dependency version pinning, or configuration/calibration data from version control silently breaks reproducibility even when application source is perfectly tracked and tagged.
- **Deleting or force-moving tags after publication.** Once a tag has been referenced in a verification record or compliance artifact, moving or deleting it invalidates the evidentiary chain; tag immutability should be enforced technically (repository permission settings) rather than relying on convention alone.
- **Squash-merging without considering loss of bisectability.** Collapsing detailed development history into single squash commits simplifies mainline history but can materially hinder `git bisect`-based regression localization; this trade-off should be a deliberate project decision, not a default left unexamined.
- **Treating commit message discipline as optional style preference.** Without enforced linkage to requirement/issue IDs, the ability to answer "which commit addressed requirement X" degrades to manual archaeology, undermining traceability that regulated V&V processes depend on.

### Related Topics / Next Steps

- Configuration Management and Baseline Identification Practices
- Reproducible Build Systems for Safety-Critical Software
- CI/CD Pipeline Design for Continuous V&V
- Requirements Traceability Between Commits and Requirements Management Systems
- Code Review Process Design for Safety-Critical Changes
- Release Engineering for Regulated Software/Robotics Products
- Supply-Chain Integrity: Signed Commits and Dependency Provenance
- Regression Localization Techniques (git bisect and Automated Bisection)