## Code Ownership and Access Control


Code ownership and access control define who is responsible for each part of a codebase and who is permitted to read, modify, review, merge, and release it. Ownership assigns accountability (who must approve changes to a path); access control enforces permissions (who technically can push, merge, or administer). In robotics and automation software, where a merged change may alter motion limits, safety interlocks, or firmware that drives physical actuators, these controls act as a safeguard against unreviewed or unauthorized changes reaching machines in the field.

### 1. Core Concepts

#### 1.1 Ownership vs. Access Control

| Concept | Question answered | Mechanism | Example |
| --- | --- | --- | --- |
| Code ownership | Who is accountable for and must review this code? | `CODEOWNERS` files, ownership docs | Safety team owns `/firmware/safety/` |
| Access control | Who is allowed to perform this action? | Roles, permissions, branch/tag protection, rulesets | Only maintainers can push to `main` |
| Authentication | Who is this user? | SSO, SSH keys, tokens, MFA | Hardware key required for login |
| Authorization | What may this identity do? | Repository roles, teams, policies | Contributors open PRs but cannot merge |

**Key Points**

- Ownership is a social and process contract enforced by tooling; access control is a technical enforcement layer.
- The two complement each other: ownership routes reviews to the right people, while access control prevents bypassing that routing.
- Both should follow the **principle of least privilege**: grant only the minimum permissions needed for a role.

#### 1.2 Ownership Models

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Strong ownership | Each module has a designated owner or team; only they approve changes | Clear accountability, deep expertise | Bottlenecks, bus factor risk |
| Weak ownership | Owners exist, but others may modify with owner review | Balanced flexibility and accountability | Requires review discipline |
| Collective ownership | Anyone may change any code (common in XP-style teams) | Fast, shared knowledge | Needs strong tests and CI to stay safe |
| Hybrid | Collective ownership by default, strong ownership for critical paths | Practical for most teams | Requires explicit critical-path definition |

For robotics, a hybrid model is common: general application and tooling code uses weak or collective ownership, while safety-critical paths (emergency stop logic, torque limits, bootloaders, motion planners certified against a standard) use strong ownership with mandatory sign-off.

### 2. CODEOWNERS

The `CODEOWNERS` file maps file path patterns to responsible users or teams. GitHub, GitLab, and Bitbucket each support a variant (syntax and features differ per platform; verify against the documentation for the platform and version in use).

#### 2.1 File Locations (GitHub)

GitHub searches for `CODEOWNERS` in this order and uses the first one found:

1. `.github/CODEOWNERS`
2. `CODEOWNERS` (repository root)
3. `docs/CODEOWNERS`

#### 2.2 Syntax and Matching Rules

- Syntax resembles `.gitignore`, with each line holding a pattern followed by one or more owners.
- **The last matching pattern takes precedence**, so place general rules first and specific rules later.
- Owners can be `@username`, `@org/team-name`, or an email address associated with an account.
- Lines beginning with `#` are comments.

**Example**

```text
# Default owners for everything not matched below
*                           @org/platform-team

# Documentation
/docs/                      @org/docs-team

# Motion planning library
/src/planner/               @org/motion-team @alice

# Safety-critical firmware: requires the safety team
/firmware/safety/           @org/safety-team
/firmware/bootloader/       @org/safety-team @org/firmware-leads

# ROS message definitions are public contracts
/msgs/                      @org/api-owners

# CI and release configuration
/.github/workflows/         @org/devops-team
/.github/CODEOWNERS         @org/repo-admins

# Any file named package.xml in any directory
package.xml                 @org/release-managers

# Wildcard by extension inside a directory
/config/*.yaml              @org/integration-team
```

**Note:** Because the last matching pattern wins, a later, narrower rule *replaces* (does not merge with) the earlier rule for the same file. To keep the platform team involved on safety files, list them explicitly on the narrower line.

#### 2.3 Enforcement Mechanics

Ownership is only advisory until enforced. On GitHub, enable **Require review from Code Owners** in branch protection or rulesets. Then a pull request touching owned paths cannot merge until an owner approves. Behavior details (for example, how team review requests and required approval counts interact) may vary by platform and plan.

**Key Points**

- Protect the `CODEOWNERS` file itself by assigning it to repository administrators; otherwise a contributor could edit ownership in the same PR that changes owned code.
- Every owner or team must have at least write access to the repository, or the rule cannot be satisfied.
- Prefer **teams over individuals** to reduce single points of failure and to survive staff turnover.
- Validate the file in CI or via the platform's CODEOWNERS error view, since invalid lines are silently ignored on some platforms.

#### 2.4 GitLab Variant

GitLab supports sections and optional approval counts:

```text
[Documentation]
/docs/ @docs-team

[Safety Firmware][2]
/firmware/safety/ @safety-team @firmware-leads

^[Optional Style Review]
*.md @writers
```

In this syntax, `[Section]` groups rules, `[2]` requires two approvals, and a leading `^` marks a section as optional. Exact behavior depends on GitLab version and tier.

### 3. Access Control Models

#### 3.1 Role-Based Access Control (RBAC)

Permissions are bundled into roles, and users or teams are assigned roles. GitHub's repository roles, in increasing order of privilege, are typically:

| Role | Typical capabilities |
| --- | --- |
| Read | View and clone code, open issues and discussions |
| Triage | Manage issues and pull requests without write access to code |
| Write | Push to unprotected branches, manage pull requests |
| Maintain | Manage repository without sensitive or destructive actions |
| Admin | Full control, including settings, protection rules, and deletion |

Custom roles are available on some plans. GitLab (Guest, Reporter, Developer, Maintainer, Owner) and Bitbucket use comparable but differently named hierarchies.

#### 3.2 Other Models

| Model | Idea | Robotics/automation relevance |
| --- | --- | --- |
| Attribute-Based (ABAC) | Decisions based on attributes (team, environment, data classification) | Restricting production robot config repos to certified operators |
| Mandatory Access Control | Central policy that users cannot override | Regulated or safety-certified environments |
| Discretionary Access Control | Resource owners grant access at will | Small teams, prototypes |

Hosting platforms primarily implement RBAC with policy-style extensions (rulesets, environment rules, custom properties).

### 4. Repository Protection Mechanisms

#### 4.1 Branch Protection and Rulesets

Typical protections for `main` and `release/*` branches:

- Require pull requests before merging (no direct pushes).
- Require a minimum number of approving reviews.
- Require review from Code Owners.
- Dismiss stale approvals when new commits are pushed.
- Require approval of the most recent push by someone other than the pusher.
- Require status checks (build, unit tests, simulation, linting, security scans) to pass.
- Require branches to be up to date before merging (or use a merge queue).
- Require signed commits.
- Require linear history (optional).
- Block force pushes and branch deletion.
- Apply rules to administrators (avoid a permanent bypass).

**Example: GitHub ruleset expressed as JSON (illustrative structure; verify the current API schema before use)**

```json
{
  "name": "protect-main",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": { "include": ["refs/heads/main", "refs/heads/release/**"], "exclude": [] }
  },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    { "type": "required_signatures" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 2,
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": true,
        "require_last_push_approval": true,
        "required_review_thread_resolution": true
      }
    },
    {
      "type": "required_status_checks",
      "parameters": {
        "strict_required_status_checks_policy": true,
        "required_status_checks": [
          { "context": "build" },
          { "context": "unit-tests" },
          { "context": "simulation-regression" }
        ]
      }
    }
  ],
  "bypass_actors": []
}
```

#### 4.2 Tag Protection

Release tags define what gets built and deployed. Restrict who can create, move, or delete tags matching `v*`, so a compromised or careless account cannot re-point a released version. Rulesets with `"target": "tag"` provide this on GitHub; GitLab offers protected tags.

#### 4.3 Environment and Deployment Gating

Separate code access from deployment authority:

- Use protected **environments** (for example `staging`, `production-fleet`) with required reviewers and wait timers.
- Scope deployment credentials to the environment, not to the whole repository.
- Require manual approval before releasing firmware to physical robots.

```yaml
# .github/workflows/deploy.yml (excerpt)
jobs:
  deploy-fleet:
    runs-on: ubuntu-latest
    environment: production-fleet   # requires configured reviewers
    permissions:
      contents: read
      id-token: write               # short-lived cloud credentials via OIDC
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/deploy.sh
```

### 5. Authentication and Identity Hardening

**Key Points**

- Enforce **multi-factor authentication** for all contributors; prefer phishing-resistant methods (FIDO2/WebAuthn hardware keys) for maintainers.
- Use **SSO/SAML** and centralized identity so offboarding removes repository access immediately.
- Prefer **SSH keys or fine-grained tokens** over passwords; scope tokens to specific repositories and permissions, and set expiration dates.
- Use **deploy keys** (read-only when possible) or **GitHub Apps** for automation instead of personal access tokens tied to individuals.
- Require **signed commits and tags** to bind changes to verified identities.

#### 5.1 Configuring Commit Signing with SSH Keys

```bash
# Use an SSH key for signing
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
git config --global tag.gpgsign true

# Maintain an allowed-signers file for local verification
echo "alice@example.com $(cat ~/.ssh/id_ed25519.pub)" >> ~/.config/git/allowed_signers
git config --global gpg.ssh.allowedSignersFile ~/.config/git/allowed_signers

# Verify
git log --show-signature -1
```

**Note:** The signing key must also be registered with the hosting platform as a *signing key* for the platform to display a "Verified" badge.

### 6. Access Flow Overview

```mermaid
flowchart TD
    A[Developer opens pull request] --> B[CI: build, tests, simulation, scans]
    B --> C{All required checks pass?}
    C -- No --> X[Merge blocked]
    C -- Yes --> D[Match changed paths against CODEOWNERS]
    D --> E{Owner approval present for every owned path?}
    E -- No --> Y[Request review from owning teams]
    Y --> E
    E -- Yes --> F{Minimum approvals and non-author approval met?}
    F -- No --> Y
    F -- Yes --> G[Merge into protected branch]
    G --> H[Tag creation restricted to release managers]
    H --> I[Protected environment: manual approval]
    I --> J[Deploy to robot fleet]
```

### 7. Least Privilege in Practice

#### 7.1 Team-Based Permission Design

Example structure for a robotics organization:

| Team | Repository role | Ownership scope |
| --- | --- | --- |
| `platform-team` | Write | Default owner; shared libraries |
| `motion-team` | Write | Planner and kinematics |
| `safety-team` | Maintain | Safety firmware, interlock logic |
| `devops-team` | Maintain | CI/CD, infrastructure code |
| `release-managers` | Maintain | Tag creation, release environments |
| `repo-admins` | Admin (few people) | Settings, CODEOWNERS, rulesets |
| `contractors` | Read (or Write on a fork) | None; contribute via pull requests from forks |

#### 7.2 Limiting Workflow Permissions

CI systems are also principals. Restrict the default token scope so a compromised workflow cannot modify the repository:

```yaml
permissions:
  contents: read   # default to read-only; elevate per job only when needed
```

Pin third-party actions to full commit SHAs rather than mutable tags to reduce supply-chain risk.

### 8. Ownership Beyond Files

#### 8.1 Ownership Metadata in Repositories

Complement `CODEOWNERS` with human-readable ownership documentation:

```yaml
# OWNERS.yaml (custom convention; not a platform standard)
component: planner
owners:
  team: motion-team
  primary: alice
  backup: bob
escalation: "#motion-oncall"
criticality: safety-relevant
review_policy:
  min_approvals: 2
  requires_simulation_pass: true
```

Some ecosystems use their own formats (for example, Kubernetes-style `OWNERS` files with approvers and reviewers, consumed by bots). These require tooling that reads them; the file alone enforces nothing.

#### 8.2 Ownership Health Metrics

| Metric | Purpose |
| --- | --- |
| Bus factor per component | Number of people who could maintain it if key members left |
| Review latency by owner | Detects bottlenecks created by strong ownership |
| Orphaned paths | Paths whose owners left the organization |
| Stale ownership entries | Owners who no longer have repository access |

A script can surface stale owners:

```bash
#!/usr/bin/env bash
# List unique owners declared in CODEOWNERS (requires gh CLI for verification)
grep -v '^\s*#' .github/CODEOWNERS \
| awk '{ for (i=2; i<=NF; i++) print $i }' \
| sort -u
```

**Output**

```text
@alice
@org/api-owners
@org/devops-team
@org/docs-team
@org/firmware-leads
@org/integration-team
@org/motion-team
@org/platform-team
@org/release-managers
@org/repo-admins
@org/safety-team
```

Each entry can then be checked against the organization's member and team lists.

### 9. Handling Exceptions and Emergencies

Strict controls need a documented escape path so that urgent fixes do not lead to ad hoc circumvention.

**Break-glass procedure (example policy)**

1. A designated incident commander approves the bypass.
2. A named admin temporarily adds themselves to the ruleset bypass list, or uses an emergency branch policy.
3. The change is made and tagged, and every step is logged.
4. The bypass is revoked immediately afterward.
5. A retrospective pull request applies normal review after the fact.
6. Audit logs are reviewed to confirm scope.

**Key Points**

- Keep the bypass list empty by default; grant it temporarily and audit its use.
- Alert on bypass events through audit log streaming or webhooks.

### 10. Auditing and Monitoring

- **Audit logs** record permission changes, protection rule edits, token creation, and member changes. Retention and export capability vary by platform tier.
- **Webhook or event streaming** can forward events (repository visibility changes, branch protection changes, deploy key additions) to a security information system.
- **Periodic access reviews**: quarterly review of team membership, outside collaborators, deploy keys, and installed apps.
- **Secret scanning and push protection** block credentials (robot fleet API keys, cloud tokens, signing keys) from being committed.

```bash
# Example: list repository collaborators and permissions with the GitHub CLI
gh api repos/OWNER/REPO/collaborators --jq '.[] | {login, permissions}'

# List deploy keys
gh api repos/OWNER/REPO/keys --jq '.[] | {title, read_only, created_at}'

# Show branch protection for main (classic protection API)
gh api repos/OWNER/REPO/branches/main/protection
```

### 11. Open Source and Multi-Organization Considerations

- Use the **fork and pull request model** for external contributors so they need no write access.
- Adopt a **CLA or DCO** (Developer Certificate of Origin, using `git commit -s` sign-off) to track contribution provenance.
- Define **maintainer tiers** in a `GOVERNANCE.md` and `MAINTAINERS` file, including how maintainers are added and removed.
- Restrict `pull_request_target` and secret exposure in workflows triggered from forks, since untrusted code could otherwise access secrets.

```bash
# Sign off a commit under the DCO
git commit -s -m "fix(nav): handle empty waypoint list"
```

### 12. Robotics and Safety-Critical Considerations

| Concern | Control |
| --- | --- |
| Unreviewed change to torque or speed limits | Strong ownership by safety team on limit definitions; two-person review |
| Tampered firmware distributed to robots | Signed tags, signed artifacts, protected release environments, secure boot verification on device |
| Leaked fleet credentials | Secret scanning, OIDC short-lived credentials, environment-scoped secrets |
| Calibration or config drift in production | Separate config repository with restricted write access and mandatory review |
| Certification evidence (traceability) | Immutable history, required reviews, audit log retention aligned with the applicable standard |
| Simulated vs. real deployment mixups | Distinct environments and approvals; separate credentials per environment |

Compliance regimes (for example functional safety standards) may impose specific independence-of-review and traceability requirements. Confirm the exact obligations against the applicable standard and your organization's safety process; this material does not substitute for that determination.

### 13. Worked Example: Setting Up Ownership and Protection

**Scenario:** A new robot-arm monorepo has `/src/planner/`, `/firmware/safety/`, `/msgs/`, and CI workflows. The team wants safety-team sign-off on firmware, API-owner sign-off on messages, and no direct pushes to `main`.

**Step 1 – Create the CODEOWNERS file.**

```bash
mkdir -p .github
cat > .github/CODEOWNERS <<'EOF'
*                        @org/platform-team
/src/planner/            @org/motion-team
/firmware/safety/        @org/safety-team
/msgs/                   @org/api-owners
/.github/                @org/devops-team @org/repo-admins
EOF
git add .github/CODEOWNERS
git commit -S -m "chore: add CODEOWNERS"
```

**Step 2 – Grant team roles.**

```bash
gh api -X PUT orgs/org/teams/safety-team/repos/org/arm-control -f permission=maintain
gh api -X PUT orgs/org/teams/motion-team/repos/org/arm-control -f permission=push
```

**Step 3 – Apply a ruleset to `main`.** Create it through the repository settings UI or the rulesets API using the structure shown in section 4.1, with `require_code_owner_review` enabled and an empty bypass list.

**Step 4 – Protect release tags.** Add a tag ruleset for `refs/tags/v*` allowing creation only by the `release-managers` team.

**Step 5 – Gate deployments.** Configure a `production-fleet` environment with required reviewers from `release-managers` and `safety-team`.

**Step 6 – Verify behavior.** Open a test pull request that modifies `/firmware/safety/limits.h`.

**Output (expected merge box status; wording varies by platform)**

```text
Review required
  Code owner review required from @org/safety-team
Required checks
  build ... pending
  unit-tests ... pending
  simulation-regression ... pending
Merging is blocked until requirements are met.
```

**Conclusion**

Code ownership and access control work together: `CODEOWNERS` routes each change to the people accountable for it, while branch and tag protection, least-privilege roles, strong authentication, and gated deployments ensure those reviews cannot be bypassed. In robotics and automation, layering these controls across source, release, and deployment stages reduces the chance that an unreviewed or unauthorized change ever reaches a machine that moves in the physical world. Regular audits and a documented break-glass process keep the system both secure and workable.

**Related Topics**

- Branch protection rules and rulesets in depth
- Signed commits, signed tags, and Sigstore/gitsign keyless signing
- Pull request review practices and review checklists
- Merge queues and status check design
- Secret management and secret scanning
- Software supply-chain security (SLSA, provenance attestations, SBOM)
- Identity federation: SSO, SAML, SCIM, and OIDC for CI
- Developer Certificate of Origin (DCO) and Contributor License Agreements (CLA)
- Governance models for open-source projects
- Functional safety process requirements for software change control