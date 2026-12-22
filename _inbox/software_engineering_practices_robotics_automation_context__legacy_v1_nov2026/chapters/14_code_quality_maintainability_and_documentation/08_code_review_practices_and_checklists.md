## Code Review Practices and Checklists


### Purpose and Scope

**Code review** is the systematic examination of source changes by someone other than the author before those changes are integrated. Modern practice is mostly lightweight, asynchronous, and tool-mediated (pull requests or merge requests). Formal inspections are reserved for high-assurance code.

Reviews serve several goals at once:

- **Defect detection:** catch logic errors, edge cases, and integration mistakes before they reach a robot, a simulation, or a customer site.
- **Design quality:** keep architecture coherent and prevent gradual erosion of module boundaries.
- **Knowledge sharing:** reduce single-person dependency on drivers, calibration routines, or motion code.
- **Consistency:** enforce conventions for naming, units, frames, error handling, and logging.
- **Compliance and traceability:** produce an auditable record of who approved what, which matters for safety-related software.
- **Mentoring:** spread practices across experience levels.

In robotics and automation, review is also a *risk control*. A defect in motion, gripper, or interlock logic can damage equipment or endanger people, and it is often hard to reproduce because it depends on timing, sensor noise, or physical state. Reviewers therefore need to check hardware, timing, and safety concerns that a typical web-service review would not raise.

### Types of Review

| Type | Description | Best Used For | Trade-offs |
| --- | --- | --- | --- |
| **Asynchronous pull-request review** | Author opens a change, reviewers comment in a code-hosting tool | Default for day-to-day work | Latency; discussion can fragment |
| **Over-the-shoulder** | Author walks a colleague through the change live | Small changes, quick sanity checks | Weak audit trail; reviewer bias toward the author's narrative |
| **Pair / mob programming** | Continuous real-time review while writing | Complex or unfamiliar code, onboarding | Costs more person-hours per change |
| **Formal inspection (Fagan-style)** | Structured meeting with defined roles, entry/exit criteria, and recorded defects | Safety-critical functions, certification evidence | Heavy process overhead |
| **Design / architecture review** | Review of a proposal before code exists | Interfaces, message definitions, safety architecture | Requires discipline to keep the proposal and code aligned |
| **Post-merge (audit) review** | Review after integration | Emergency hotfixes, trusted low-risk changes | Defects reach the main branch first |
| **Automated review** | Linters, static analyzers, bots | Mechanical checks on every change | Cannot judge design, intent, or domain correctness |

### The Review Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>Code Review Workflow (svg_diagram)</title>
<rect width="760" height="330" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Code Review Workflow (svg_diagram)</text>
<rect x="20" y="70" width="120" height="60" rx="8" fill="#dbe9fb" stroke="#444444" />
<text x="80" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Author</text>
<text x="80" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">self-review, small PR</text>
<rect x="175" y="70" width="120" height="60" rx="8" fill="#eeeeee" stroke="#444444" />
<text x="235" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Automated checks</text>
<text x="235" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">lint, build, tests</text>
<rect x="330" y="70" width="120" height="60" rx="8" fill="#fde9c9" stroke="#444444" />
<text x="390" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Reviewer(s)</text>
<text x="390" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">design, logic, safety</text>
<rect x="485" y="70" width="120" height="60" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="545" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Approval</text>
<text x="545" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">gates satisfied</text>
<rect x="640" y="70" width="100" height="60" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="690" y="96" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Merge</text>
<text x="690" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">then CI on main</text>
<line x1="140" y1="100" x2="173" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="295" y1="100" x2="328" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="450" y1="100" x2="483" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="605" y1="100" x2="638" y2="100" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<rect x="175" y="200" width="275" height="60" rx="8" fill="#ffffff" stroke="#444444" stroke-dasharray="6 4" />
<text x="312" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Changes requested</text>
<text x="312" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">author revises, re-requests review</text>
<path d="M 390 130 L 390 165 L 340 165 L 340 198" fill="none" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<path d="M 200 200 L 200 165 L 100 165 L 100 132" fill="none" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<text x="110" y="290" font-family="sans-serif" font-size="12" fill="#555555">Failed automated checks also return the change to the author.</text>
</svg>

```mermaid
flowchart TD
    A[Author finishes change] --> B[Author self-review of diff]
    B --> C[Open PR with description and evidence]
    C --> D{Automated checks pass?}
    D -->|No| B
    D -->|Yes| E[Reviewer assigned via CODEOWNERS]
    E --> F[Reviewer reads description and design intent]
    F --> G[Review design, logic, tests, safety, docs]
    G --> H{Findings?}
    H -->|Blocking issues| I[Request changes]
    I --> B
    H -->|Only nits or none| J[Approve]
    J --> K{All required approvals and gates?}
    K -->|No| E
    K -->|Yes| L[Merge]
    L --> M[Post-merge CI and deploy pipeline]
```

### Author Practices

The author carries most of the responsibility for making a review effective.

- **Keep changes small and single-purpose.** Reviewers find fewer defects as change size grows. A widely cited case study of a network-equipment vendor's team (published by SmartBear) suggests that reviews of under roughly 200–400 lines, at under about 500 lines per hour, detect defects most effectively. [Unverified] This comes from limited case data and may not generalize to every codebase.
- **Separate refactoring from behavior changes.** Mixed diffs hide functional changes inside mechanical ones. Submit renames, formatting, and file moves as their own changes.
- **Write a descriptive title and body.** State *what* changed, *why*, how it was tested, and what the reviewer should focus on.
- **Self-review the diff first.** Read your own change in the review tool. Authors catch debug prints, leftover experiments, and missing tests this way.
- **Provide evidence.** Link CI results, simulation logs, recorded bag files or replay results, and hardware test notes.
- **Annotate non-obvious code.** Add review comments on your own diff to explain tricky decisions before the reviewer asks.
- **Respond to every comment.** Either make the change, or explain why not. Do not resolve threads silently.
- **Treat AI-assisted code as your own.** Code produced by a code-generation assistant needs the same scrutiny as hand-written code, and the author remains accountable for understanding and testing it. Reviewers should not lower their bar because a tool wrote the change.

### Reviewer Practices

- **Start with the description and design intent,** then the tests, then the implementation. Test code reveals how the author interprets the requirements.
- **Review in layers.** First check whether the change should exist and fits the architecture. Then check correctness and safety. Leave style and naming for last.
- **Favor progress over perfection.** A widely used engineering standard is to approve a change once it clearly improves the overall health of the codebase, even if it is not how the reviewer would have written it. Reserve blocking comments for real problems.
- **Review the whole context,** not only the diff. Open the surrounding file, callers, and message definitions. Some defects only appear when the change is read against unchanged code.
- **Respond promptly.** Delays stall teams and encourage large batched changes. Many teams set a target of a first response within one business day.
- **Time-box the session.** Review effectiveness declines with fatigue. [Inference] Sessions beyond about an hour tend to yield diminishing returns, so split large reviews.
- **Ask questions before asserting defects.** "What happens if the sensor times out here?" gets a better outcome than "This is wrong."
- **Do not review what a machine can check.** Leave formatting, import order, and simple lint rules to automation.
- **Run the code when risk warrants it.** For control logic or launch files, check out the branch and run the tests or simulation.

### Comment Conventions

Labelling the intent and severity of each comment reduces ambiguity and conflict.

| Label | Meaning | Blocks Merge? |
| --- | --- | --- |
| **issue (blocking):** | A defect or violation that must be fixed | Yes |
| **question:** | Reviewer needs clarification to judge correctness | Until answered |
| **suggestion:** | A proposed improvement the author may accept or decline | No |
| **nit:** | Minor stylistic preference | No |
| **risk:** | A concern about safety, timing, or operations needing an explicit decision | Usually yes |
| **praise:** | Positive reinforcement of good design or tests | No |
| **followup:** | Valid but out of scope; file a ticket | No |

**Example comments**

```text
issue (blocking): `cmd.linear.x` is clamped only on the positive side, so a large
negative command passes through unchanged. Please clamp symmetrically.

question: Why is a 50 ms sleep needed inside the subscription callback? This runs on
the executor thread and delays all other callbacks on this node.

risk: The QoS depth of 10 allows the limiter to publish stale velocity commands after a
stall. Should this use depth 1 so only the latest command is delivered?

nit: `MAX_V` could be `max_linear_mps_` so the unit is visible at call sites.

praise: Nice use of a pure function for the clamp logic. It makes the unit test trivial.
```

### Roles in a Formal Inspection

Formal inspections, based on Michael Fagan's method, use defined roles and measurable entry and exit criteria.

| Role | Responsibility |
| --- | --- |
| **Moderator** | Plans the inspection, verifies entry criteria, keeps the meeting on track, decides whether rework must be re-inspected |
| **Author** | Provides the artifact and answers questions; does not defend or fix during the meeting |
| **Reader / presenter** | Paraphrases the code aloud to reveal misunderstandings |
| **Inspectors** | Examine the artifact against a checklist and record defects |
| **Recorder / scribe** | Logs each defect with location, severity, and classification |

**Typical stages:** planning, overview, individual preparation, inspection meeting, rework, follow-up verification. Exit criteria commonly require that all major defects are fixed and verified, and that inspection data (effort, defects found, rate) is recorded.

### What to Look For: Review Dimensions

| Dimension | Guiding Questions |
| --- | --- |
| **Design** | Does the change fit the architecture? Is responsibility in the right module? Is there unnecessary coupling? |
| **Functionality** | Does it meet the requirement? Are edge cases, error paths, and failure modes handled? |
| **Complexity** | Can another engineer understand it quickly? Is there over-engineering or speculative generality? |
| **Tests** | Are there tests for new behavior and for the bug being fixed? Would they fail if the code were wrong? |
| **Naming** | Do names communicate purpose and units? |
| **Comments** | Do comments explain *why*, not *what*? Are they accurate? |
| **Style** | Does it follow the project's conventions? (Prefer automation.) |
| **Documentation** | Are READMEs, interface docs, parameter docs, and changelogs updated? |
| **Security** | Are inputs validated? Are secrets kept out of the repository? Are dependencies trustworthy? |
| **Performance** | Are there unbounded loops, allocations in hot paths, or blocking calls in latency-sensitive code? |
| **Operability** | Is there adequate logging, diagnostics, and configuration for field debugging? |

### Checklists

A checklist externalizes lessons from past defects. Effective checklists are **short, specific, and revised regularly**. A long, generic checklist tends to be ignored. Maintain separate lists by concern and apply the relevant ones per change.

#### General Checklist

- [ ] The change has a single clear purpose, and the description explains why it is needed
- [ ] The diff is small enough to review thoroughly; unrelated refactors are split out
- [ ] Logic matches the requirement, including boundary values and empty or null inputs
- [ ] Error paths are handled explicitly; errors are not swallowed silently
- [ ] Resources (files, sockets, memory, handles) are released on all paths
- [ ] No duplicated logic that should reuse an existing function
- [ ] Names are clear, and units are encoded in names or types where relevant
- [ ] No dead code, commented-out blocks, or leftover debug output
- [ ] New behavior has tests, and bug fixes include a regression test
- [ ] Public interfaces, configuration options, and behavior changes are documented
- [ ] No credentials, tokens, or site-specific paths committed
- [ ] New dependencies are justified, pinned, and license-compatible

#### Robotics and Automation Checklist

**Units, frames, and numerics**

- [ ] Every physical quantity has a documented unit (m, rad, m/s, N·m), preferably in the identifier name or type
- [ ] Coordinate frames are stated and consistent; transforms use the correct source and target frames
- [ ] Angles are normalized where required and wraparound is handled
- [ ] Floating-point comparisons use tolerances; NaN and infinity inputs are handled
- [ ] Division by values that can be zero (time deltas, norms) is guarded

**Timing and concurrency**

- [ ] No blocking calls (sleeps, file or network I/O, unbounded locks) in control loops or high-rate callbacks
- [ ] Time comes from the correct clock (simulation time vs. wall time), and time deltas are validated
- [ ] Shared state is protected, and lock ordering cannot deadlock
- [ ] Real-time threads avoid dynamic allocation and unbounded operations after initialization
- [ ] Callback groups and executor configuration are appropriate for the callbacks' concurrency needs
- [ ] Stale or out-of-order messages are detected (timestamps, sequence checks, watchdogs)

**Safety and failure behavior**

- [ ] The system defaults to a safe state on sensor loss, communication timeout, or invalid input
- [ ] Velocity, acceleration, force, and workspace limits are enforced and sourced from a reviewed configuration
- [ ] Safety-related logic is not weakened, bypassed, or made conditional on a debug flag
- [ ] Emergency-stop and interlock paths are unchanged, or the change has been through the safety-review process
- [ ] Failures are reported with enough context (which device, which state) for field diagnosis
- [ ] Recovery after a fault does not restart motion unexpectedly

**Interfaces and configuration**

- [ ] Message, service, and action definition changes are backward compatible, or the migration is documented
- [ ] QoS settings (reliability, durability, history depth) fit the data's semantics: latest-value command streams differ from reliable event streams
- [ ] Tunable values (gains, thresholds, limits) are parameters, not literals, and have documented defaults and valid ranges
- [ ] Per-site or per-robot values live in versioned configuration, not in conditionals in the code
- [ ] Calibration data is versioned and its provenance is recorded

**Hardware interaction and testing**

- [ ] Hardware access is behind an interface so it can be mocked or simulated
- [ ] Driver code handles disconnects, partial reads, and retries with bounded backoff
- [ ] Tests cover the change in simulation, and hardware-in-the-loop results are attached where behavior depends on hardware
- [ ] Tests do not depend on wall-clock sleeps or a specific machine's speed
- [ ] Recorded data replay results are provided for perception or state-estimation changes

#### Test Review Checklist

- [ ] Tests assert behavior, not implementation details, and would fail if the feature broke
- [ ] Both success and failure paths are covered, including boundary and invalid inputs
- [ ] Tests are deterministic (seeded randomness, fake clocks) and independent of execution order
- [ ] Test names describe the scenario and expected result
- [ ] Mocks and fakes do not hide the behavior being tested
- [ ] Flaky tests are fixed or quarantined with a tracked issue, not retried indefinitely

#### Security and Dependency Checklist

- [ ] External input (network messages, files, operator commands) is validated for range, size, and format
- [ ] No secrets in code, configuration, logs, or container images
- [ ] Remote-control and diagnostic interfaces require authentication and are not exposed by default
- [ ] New or updated dependencies come from trusted sources, with versions pinned
- [ ] Shell commands, file paths, and deserialization of untrusted data are handled safely

#### Documentation Checklist

- [ ] Interface documentation, README, and parameter tables match the new behavior
- [ ] Comments explain rationale, assumptions, and hardware constraints
- [ ] Deliberate compromises are recorded (a tracked issue or decision record), not left as anonymous `TODO` comments
- [ ] Changelog or release notes are updated for user-visible or operator-visible changes

### Worked Example: Reviewing a Velocity Limiter

**Example**

A change adds a node that limits velocity commands before they reach a mobile base. This is the submitted code.

```cpp
// velocity_limiter.cpp (submitted version)
#include "rclcpp/rclcpp.hpp"
#include "geometry_msgs/msg/twist.hpp"

class VelocityLimiter : public rclcpp::Node {
public:
  VelocityLimiter() : Node("velocity_limiter") {
    pub_ = create_publisher<geometry_msgs::msg::Twist>("cmd_vel", 10);
    sub_ = create_subscription<geometry_msgs::msg::Twist>(
      "cmd_vel_raw", 10,
      [this](geometry_msgs::msg::Twist::SharedPtr msg) {
        std::this_thread::sleep_for(std::chrono::milliseconds(50)); // wait for sensor
        if (msg->linear.x > 1.5) msg->linear.x = 1.5;
        pub_->publish(*msg);
      });
  }
private:
  rclcpp::Publisher<geometry_msgs::msg::Twist>::SharedPtr pub_;
  rclcpp::Subscription<geometry_msgs::msg::Twist>::SharedPtr sub_;
};
```

**Review findings**

| # | Severity | Finding | Checklist Item |
| --- | --- | --- | --- |
| 1 | Blocking | Only positive `linear.x` is clamped; negative and angular values pass unlimited | Limits enforced |
| 2 | Blocking | Non-finite input (NaN or infinity) is forwarded to the base | NaN handling; safe default |
| 3 | Blocking | 50 ms sleep blocks the executor thread and adds fixed latency to every command | No blocking in callbacks |
| 4 | Risk | Queue depth 10 lets stale commands be delivered after a stall | QoS fits data semantics |
| 5 | Suggestion | Limit `1.5` is a literal with no unit; move to a parameter with a documented default | Tunable values are parameters |
| 6 | Nit | `<thread>` and `<chrono>` are used without being included directly | Includes |
| 7 | Missing | No unit test for the clamp behavior | Tests for new behavior |

**Revised version**

```cpp
// velocity_limiter.cpp (revised)
#include <algorithm>
#include <cmath>
#include <memory>

#include "geometry_msgs/msg/twist.hpp"
#include "rclcpp/rclcpp.hpp"

class VelocityLimiter : public rclcpp::Node {
public:
  VelocityLimiter() : Node("velocity_limiter") {
    max_linear_mps_ = declare_parameter<double>("max_linear_mps", 0.5);
    max_angular_radps_ = declare_parameter<double>("max_angular_radps", 1.0);

    pub_ = create_publisher<geometry_msgs::msg::Twist>("cmd_vel", rclcpp::QoS(1));
    sub_ = create_subscription<geometry_msgs::msg::Twist>(
        "cmd_vel_raw", rclcpp::QoS(1),
        [this](const geometry_msgs::msg::Twist::SharedPtr msg) { on_command(*msg); });
  }

private:
  void on_command(geometry_msgs::msg::Twist cmd) {
    if (!std::isfinite(cmd.linear.x) || !std::isfinite(cmd.angular.z)) {
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 1000,
                           "Non-finite velocity command; publishing zero velocity");
      cmd = geometry_msgs::msg::Twist();  // safe default: all zeros
    } else {
      cmd.linear.x = std::clamp(cmd.linear.x, -max_linear_mps_, max_linear_mps_);
      cmd.angular.z = std::clamp(cmd.angular.z, -max_angular_radps_, max_angular_radps_);
    }
    pub_->publish(cmd);
  }

  double max_linear_mps_{0.5};
  double max_angular_radps_{1.0};
  rclcpp::Publisher<geometry_msgs::msg::Twist>::SharedPtr pub_;
  rclcpp::Subscription<geometry_msgs::msg::Twist>::SharedPtr sub_;
};
```

**Key Points**

- The clamp logic is symmetric, non-finite input produces a zero-velocity command, and the blocking sleep is removed.
- Limits are parameters whose names carry units, so they can be set per robot in versioned configuration.
- This sketch assumes a planar base and ignores `linear.y`, `linear.z`, and the other angular components. A reviewer should ask whether that assumption holds for the target platform.
- Parameters are read once at startup. If runtime reconfiguration is required, a parameter callback with range validation is needed. Exact parameter API behavior varies across ROS 2 distributions.
- A software limiter is not a substitute for a safety-rated speed-limiting function. Any safety claim needs separate assessment under the project's safety process.

**Regression test for the clamp logic**

Extracting the clamp into a pure function makes it testable without a running middleware.

```cpp
// limit_velocity.hpp
#pragma once
#include <algorithm>
#include <cmath>

// Returns the limited value, or 0.0 if the input is not finite.
inline double limit_velocity(double value, double max_abs) {
  if (!std::isfinite(value)) return 0.0;
  return std::clamp(value, -max_abs, max_abs);
}
```

```cpp
// test_limit_velocity.cpp
#include <gtest/gtest.h>
#include <limits>
#include "limit_velocity.hpp"

TEST(LimitVelocity, PassesValuesWithinLimit) {
  EXPECT_DOUBLE_EQ(limit_velocity(0.3, 0.5), 0.3);
}

TEST(LimitVelocity, ClampsBothDirections) {
  EXPECT_DOUBLE_EQ(limit_velocity(2.0, 0.5), 0.5);
  EXPECT_DOUBLE_EQ(limit_velocity(-2.0, 0.5), -0.5);
}

TEST(LimitVelocity, NonFiniteInputYieldsZero) {
  EXPECT_DOUBLE_EQ(limit_velocity(std::numeric_limits<double>::quiet_NaN(), 0.5), 0.0);
  EXPECT_DOUBLE_EQ(limit_velocity(std::numeric_limits<double>::infinity(), 0.5), 0.0);
}
```

**Output**

Illustrative test run (values hypothetical):

```plaintext
[==========] Running 3 tests from 1 test suite.
[ RUN      ] LimitVelocity.PassesValuesWithinLimit
[       OK ] LimitVelocity.PassesValuesWithinLimit (0 ms)
[ RUN      ] LimitVelocity.ClampsBothDirections
[       OK ] LimitVelocity.ClampsBothDirections (0 ms)
[ RUN      ] LimitVelocity.NonFiniteInputYieldsZero
[       OK ] LimitVelocity.NonFiniteInputYieldsZero (0 ms)
[==========] 3 tests from 1 test suite ran. (0 ms total)
[  PASSED  ] 3 tests.
```

### Tooling and Automation

Automation removes mechanical checks from human attention so reviewers can focus on design and domain correctness.

| Layer | Purpose | Representative Tools |
| --- | --- | --- |
| **Pre-commit hooks** | Catch formatting and lint issues locally | pre-commit, clang-format, black, ruff |
| **CI checks** | Build, test, static analysis on every PR | GitHub Actions, GitLab CI, Jenkins |
| **Static analysis** | Detect bug patterns, style violations | clang-tidy, cppcheck, pylint, flake8, mypy |
| **Ownership routing** | Request the right reviewers automatically | CODEOWNERS files |
| **Branch protection** | Enforce required approvals and checks | Repository settings and rulesets |
| **PR templates** | Prompt authors for evidence and checklists | Markdown templates in the repository |
| **Review bots** | Comment on style, coverage, or size | Danger, reviewdog, coverage bots |
| **Dependency updates** | Propose version bumps as reviewable PRs | Dependabot, Renovate |

**Pull request template**

```markdown
## Summary
<!-- What changed and why? Link the issue or requirement. -->

## Type of change
- [ ] Bug fix
- [ ] New feature
- [ ] Refactor (no behavior change)
- [ ] Configuration or parameter change
- [ ] Interface change (messages, services, APIs)

## Testing evidence
- [ ] Unit tests added or updated
- [ ] Simulation run (attach log or description)
- [ ] Hardware-in-the-loop or on-robot test (attach notes) — or N/A with reason
- [ ] Recorded-data replay (perception or state estimation changes)

## Safety and risk
- [ ] Does not modify safety-related logic — or safety review requested
- [ ] Failure behavior (timeouts, invalid input) considered
- [ ] Limits and parameters have documented units and ranges

## Reviewer focus
<!-- Where do you want the closest attention? -->
```

**CODEOWNERS file**

```text
# Default owners
*                               @org/platform-team

# Safety-related code requires the safety group
/src/safety/                    @org/safety-reviewers
/config/limits/                 @org/safety-reviewers

# Motion and drivers
/src/motion/                    @org/motion-team
/src/drivers/                   @org/hardware-team

# Interface definitions affect every consumer
/interfaces/                    @org/architecture-group
```

**CI workflow enforcing basic gates**

```yaml
# .github/workflows/pr-checks.yml
name: pr-checks
on:
  pull_request:
    branches: [main]

jobs:
  checks:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Check PR size
        run: |
          changed=$(git diff --shortstat origin/main...HEAD | awk '{print $4+$6}')
          echo "Changed lines: ${changed:-0}"
          if [ "${changed:-0}" -gt 800 ]; then
            echo "::warning::Large change (>800 lines). Consider splitting."
          fi

      - name: Lint and format check
        run: |
          pip install pre-commit
          pre-commit run --all-files

      - name: Build and test
        run: |
          colcon build
          colcon test
          colcon test-result --verbose
```

Repository setting names and workflow syntax vary by hosting platform and version. Verify against the platform's current documentation.

### Metrics for Review Effectiveness

Track a few metrics to spot bottlenecks and to evaluate whether the process is working.

**Inspection rate** (lines reviewed per hour):

$$R_{insp} = \frac{LOC_{reviewed}}{T_{hours}}$$

**Defect density found in review** (defects per thousand lines):

$$D_d = \frac{D_{found}}{LOC_{reviewed}/1000}$$

**Defect detection effectiveness** (share of defects caught by review rather than later):

$$DDE = \frac{D_{review}}{D_{review} + D_{escaped}}\times 100$$

**Review coverage** (share of merged changes that were reviewed):

$$C_r = \frac{N_{reviewed}}{N_{merged}}\times 100$$

**Review cycle time** (time from ready-for-review to merge):

$$T_{cycle} = T_{first\ response} + \sum_{i=1}^{k} \left(T_{revise,i} + T_{re\text{-}review,i}\right)$$

where $k$ is the number of review iterations.

| Metric | Healthy Signal | Warning Sign |
| --- | --- | --- |
| Time to first response | Consistently within about one business day | Growing queue; authors batch large changes |
| PR size (median lines changed) | Small and stable | Growing over time |
| Review iterations per PR | Low and stable | Many rounds suggest unclear requirements or design disagreements |
| Comments per PR | Some discussion on non-trivial changes | Zero comments on large changes suggests rubber-stamping |
| Escaped defects traced to reviewed code | Falling | Rising with high approval speed |
| Review load distribution | Spread across the team | A few people review most changes |

[Inference] Thresholds for these metrics are team-specific. Use them to track trends and start conversations, not to rank individuals. Once a metric becomes a target it tends to be gamed (for example, approving quickly to lower cycle time).

### Communication and Team Culture

- **Review the code, not the person.** Phrase comments as observations about the change ("this function can return before releasing the lock"), not judgments about the author.
- **Explain the reason.** Link to the principle, incident, or standard behind a request so the author can generalize it.
- **Distinguish preference from requirement.** Mark optional suggestions as such. Blocking status should be reserved for correctness, safety, and maintainability problems.
- **Move to synchronous discussion when a thread grows.** After two or three rounds of disagreement, talk it through and record the outcome in the review.
- **Resolve style disputes with automation or a written standard,** not repeated debate.
- **Recognize good work.** Positive comments reinforce practices worth repeating.
- **Escalate design disagreements** to an architecture decision process rather than blocking a single PR indefinitely.
- **Rotate reviewers** to spread knowledge and avoid a single gatekeeper.

### Review in Safety-Related Contexts

Software that performs or influences safety functions (protective stops, speed and separation monitoring, safety-rated I/O handling) usually needs stronger review than ordinary application code.

- **Independence:** the reviewer should not be the author, and applicable safety standards may require independence levels tied to the integrity level of the function. Confirm requirements with the organization's safety engineers.
- **Traceability:** link each change to a requirement or hazard-analysis item, and record evidence that it was verified.
- **Coding standards:** many teams apply restricted coding subsets and static analyzers configured for them (for example MISRA-oriented rule sets for C and C++). Deviations should be documented and approved.
- **Formal inspection:** consider structured inspections with recorded defects for the most critical modules.
- **Change control:** changes to safety-related code, limits, and configuration should pass through a controlled process with a defined approval group, not just a standard PR.
- **Regression evidence:** require test results at the appropriate level (unit, simulation, hardware) before approval.

Applicable standards and required processes differ by industry, jurisdiction, and product type. This section is general guidance, not a compliance procedure.

### Anti-Patterns

- **Rubber-stamping:** approving without reading. Signs include instant approvals on large diffs and no comments. Counter with size limits and reviewer accountability.
- **Nitpick-only reviews:** endless style comments while design and correctness go unexamined. Automate style so humans can focus on substance.
- **Mega-PRs:** thousands of lines that nobody can review meaningfully. Split into stacked or incremental changes.
- **Gatekeeper bottleneck:** one person must approve everything. Distribute ownership and use CODEOWNERS with multiple owners per area.
- **Reviewer as rewriter:** imposing personal preferences that do not affect quality. Apply the "improves code health" standard.
- **Author defensiveness:** treating feedback as criticism. Set norms that comments target the code.
- **Review as the only quality gate:** relying on reviewers to catch what tests and static analysis should catch.
- **Late design objections:** raising fundamental architecture concerns after the implementation is complete. Hold design reviews or short proposals before coding large features.
- **Stale reviews:** approvals that remain valid after significant new commits. Configure the platform to dismiss approvals on new pushes for critical branches.
- **Unreviewed hotfixes as a habit:** emergency paths that become the normal path. Require a retrospective review after every post-merge audit.
- **Blame culture:** using review findings in performance comparisons. This discourages honest disclosure and encourages defensive, minimal changes.

### Adoption Roadmap

1. **Define the baseline:** require at least one reviewer for all changes to the main branch, and enable branch protection.
2. **Automate the mechanical:** add formatters, linters, and CI so reviewers do not check style by hand.
3. **Add templates:** introduce a PR template and a short checklist tailored to the codebase's frequent defects.
4. **Route by ownership:** configure CODEOWNERS so safety-related, interface, and driver changes reach the right reviewers.
5. **Set norms:** agree on PR size guidance, response-time expectations, and comment labels.
6. **Measure lightly:** track cycle time, PR size, and escaped defects, and review the trends monthly.
7. **Iterate the checklist:** after each significant escaped defect, ask whether a checklist item or automated check would have caught it, and add it.
8. **Escalate rigor by risk:** apply independent review and formal inspection to safety-related modules.

**Conclusion**

Effective code review combines small, well-described changes, prompt and focused reviewers, automation for mechanical checks, and checklists that capture lessons from real defects. In robotics and automation, checklists should go beyond generic quality items to cover units and frames, timing, failure behavior, hardware interaction, and interface compatibility. Safety-related code warrants independent review and controlled change processes. The process works best when the team measures trends, keeps the tone constructive, and revises its practices as new failure modes appear.

**Related Topics**

- Static analysis configuration and quality gates in CI/CD
- Technical debt tracking and prioritization
- Pair programming and mob programming
- Trunk-based development and stacked pull requests
- Architecture Decision Records and design review processes
- Coding standards for C++ and Python (MISRA, PEP 8, style guides)
- Test strategy: unit, simulation, and hardware-in-the-loop testing
- Reviewing AI-assisted and generated code
- Functional-safety software lifecycle and inspection records
- Software supply-chain security and dependency review