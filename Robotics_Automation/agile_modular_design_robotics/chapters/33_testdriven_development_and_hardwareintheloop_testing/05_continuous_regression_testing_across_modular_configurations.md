## Continuous Regression Testing Across Modular Configurations


### Overview

Continuous regression testing across modular configurations addresses a problem specific to modular robotic platforms: when a system is composed of interchangeable modules (different sensor payloads, gripper types, chassis variants, compute modules), a change to shared code can silently break one configuration while every test the team happens to run passes, simply because that configuration wasn't included in the run. This topic covers how to structure regression testing so that changes are continuously validated across the *combinatorial space* of supported configurations, not just a single reference configuration — extending the unit testing, SIL, and HIL disciplines covered elsewhere in this chapter across that configuration space rather than introducing a new testing technique in isolation.

### The Combinatorial Problem

A modular robot's actual deployed identity is a combination of independent axes: sensor suite variant, end-effector type, compute hardware revision, firmware baseline, and software version. A regression suite validated against only one point in this space provides no guarantee about the others, yet exhaustively testing every combination is typically computationally and operationally infeasible as the number of axes grows.

$$|\text{Configuration Space}| = \prod_{i=1}^{n} |\text{Options}_i|$$

Even a modest system with, say, 3 sensor suite options, 2 gripper types, and 2 compute revisions already yields 12 distinct configurations — and this multiplies further with firmware and software version combinations, making brute-force full coverage the first thing regression strategy must explicitly reject as infeasible at scale, in favor of a deliberate sampling and prioritization strategy.

```mermaid
flowchart TD
    A[Configuration Axes] --> B[Sensor Suite Variant]
    A --> C[End-Effector Type]
    A --> D[Compute Hardware Revision]
    A --> E[Firmware Baseline]
    A --> F[Software Version]
    B --> G[Full Combinatorial Space - Often Infeasible to Test Exhaustively]
    C --> G
    D --> G
    E --> G
    F --> G
```

### Configuration Matrix Definition

The first structural requirement is an explicit, machine-readable **configuration matrix** naming supported combinations, rather than leaving "which configurations are supported" as tribal knowledge:

```yaml
# Example configuration matrix definition
configurations:
  - id: standard-lidar-parallel-gripper
    sensor_suite: lidar_2d_v2
    end_effector: parallel_gripper_v1
    compute: onboard_arm64_rev3
    tier: primary  # always tested on every change
  - id: stereo-vision-suction-gripper
    sensor_suite: stereo_camera_v4
    end_effector: suction_gripper_v2
    compute: onboard_arm64_rev3
    tier: primary
  - id: legacy-lidar-rev1-compute
    sensor_suite: lidar_2d_v2
    end_effector: parallel_gripper_v1
    compute: onboard_arm64_rev1  # older hardware revision
    tier: secondary  # tested nightly, not per-commit
  - id: experimental-multi-sensor
    sensor_suite: lidar_2d_v2+stereo_camera_v4
    end_effector: suction_gripper_v2
    compute: onboard_arm64_rev3
    tier: experimental  # tested weekly or on-demand only
```

Tiering configurations by test frequency (`primary`, `secondary`, `experimental`) is the core mechanism for making regression testing computationally tractable: not every configuration needs per-commit validation, but every *supported* configuration needs a defined, non-zero test cadence — an unsupported combination should be explicitly absent from the matrix rather than silently untested.

### Tiered Regression Cadence

```mermaid
flowchart TD
    A[Code Change Committed] --> B[Primary Tier Configurations]
    B --> C[Run Full Regression Suite - Per Commit]
    A --> D[Secondary Tier Configurations]
    D --> E[Run Full Regression Suite - Nightly]
    A --> F[Experimental Tier Configurations]
    F --> G[Run Reduced Regression Suite - Weekly/On-Demand]
    C --> H{All Primary Configs Pass?}
    H -- No --> I[Block Merge]
    H -- Yes --> J[Allow Merge]
    E --> K{Secondary Config Regression?}
    K -- Yes --> L[Flag for Priority Investigation - Non-Blocking]
```

This tiering reflects a deliberate risk allocation: primary-tier configurations (typically the most widely deployed or highest-revenue-relevant combinations) gate merges directly, while secondary and experimental tiers surface regressions on a delayed but still bounded cadence — trading immediate blocking for computational feasibility, on the premise that a regression caught the next morning is still vastly better than one caught only in the field.

### Test Parameterization Across Configuration Axes

Rather than duplicating test suites per configuration, regression tests should be written parametrically against the configuration matrix, so a single test definition automatically expands across all applicable configurations:

```python
import pytest

CONFIG_MATRIX = load_configuration_matrix(tier="primary")

@pytest.mark.parametrize("config", CONFIG_MATRIX, ids=lambda c: c.id)
def test_obstacle_avoidance_scenario(config):
    sim_env = build_simulation_environment(
        sensor_suite=config.sensor_suite,
        end_effector=config.end_effector,
        compute_profile=config.compute
    )
    result = run_scenario(sim_env, scenario="corridor_dynamic_obstacle")
    assert result.no_collision
    assert result.goal_reached_within_seconds <= 30
```

This pattern ensures that adding a new supported configuration to the matrix automatically extends existing regression coverage to it, rather than requiring every test author to remember to manually add a new configuration-specific test case — the coverage expansion is structural, not dependent on individual test-writing discipline.

### Interaction With Simulation and HIL Tiers

Configuration-matrix regression testing applies across the verification stack described elsewhere in this chapter, with cost/fidelity tradeoffs compounding:

| Verification Tier | Configuration Coverage Strategy |
| --- | --- |
| Unit tests | Typically configuration-agnostic where possible (pure logic tests), since most unit-level code doesn't depend on configuration identity |
| SIL / simulation | Full parametrization across primary-tier configurations feasible per-commit given SIL's lower cost, as covered under SIL testing approaches |
| HIL | Physical rig scarcity typically limits HIL to primary-tier configurations only, given the cost of maintaining physical rigs per configuration variant |
| Field/canary deployment | Configuration-aware canary selection, ensuring canary tier robots span multiple configurations rather than only the most common one |

The HIL row is usually the binding constraint: since physical HIL rigs are expensive to build and maintain per hardware variant (as covered in HIL rig design), full-matrix HIL coverage is rarely economically justified, which is why the tiering strategy above concentrates the most expensive verification tier on the smallest, highest-priority configuration subset.

### Cross-Configuration Regression Detection

A regression that is specific to one configuration but absent in others requires the test infrastructure to distinguish "broken everywhere" from "broken only in configuration X," which shapes result reporting:

```mermaid
flowchart TD
    A[Regression Suite Results Across Configurations] --> B{Failure Pattern}
    B -- Fails in All Configs --> C[Likely Core Logic Regression]
    B -- Fails in One Config Only --> D[Likely Configuration-Specific Interaction Bug]
    B -- Fails in Configs Sharing Specific Axis Value --> E[Likely That Axis Component's Regression]
    C --> F[High Priority - Broad Impact]
    D --> G[Investigate Configuration-Specific Interface]
    E --> H[Investigate Shared Component - e.g. Specific Sensor Driver]
```

The third branch — correlating failures against a *shared axis value* rather than a single configuration — is a diagnostically valuable pattern specific to matrix-based regression testing: if every configuration using a particular sensor suite variant fails while others pass, this strongly localizes the regression to that sensor's driver or interface code, considerably narrowing root-cause investigation compared to treating each configuration's failure as an independent, unrelated data point.

### Configuration Matrix Maintenance

The matrix itself requires ongoing maintenance discipline to remain trustworthy:

- **Deprecation of unsupported configurations**: configurations no longer deployed in the field should be removed or explicitly archived from the active matrix, since testing resources spent on genuinely unsupported combinations do not reduce real regression risk.
- **Promotion/demotion between tiers**: a configuration's tier should be revisited as its fleet deployment share changes — a configuration that grows from experimental to widely deployed should be promoted to primary tier testing cadence, and the reverse for configurations being phased out.
- **New configuration onboarding checklist**: introducing a new supported configuration should include, as a matter of process, adding it to the matrix at an appropriate tier — configuration support that exists in deployment but not in the test matrix is precisely the scenario this entire discipline exists to prevent.

### Common Pitfalls

- **Single-configuration regression suites presented as comprehensive**: a team may believe its regression suite provides broad protection while it in fact only validates one configuration, with other deployed configurations silently unprotected — this is the central failure mode the entire topic addresses.
- **Untiered, uniform testing cadence**: attempting to run the full regression suite against every configuration on every commit typically becomes computationally infeasible as the configuration space grows, leading teams to informally and inconsistently skip configurations under schedule pressure rather than through a deliberate, documented tiering policy.
- **Configuration matrix drift from actual fleet composition**: an unmaintained matrix that no longer reflects which configurations are actually deployed in the field creates a false sense of coverage — the matrix must be treated as an actively maintained artifact, not a one-time setup task.
- **Non-parametric test duplication across configurations**: hand-copying test suites per configuration rather than parameterizing against the matrix causes coverage of new configurations to depend on manual, error-prone duplication rather than automatic structural inclusion.

**Related Topics:**

- Configuration matrix design and tiered test cadence policy
- Parametric test authoring patterns for multi-configuration coverage
- Fleet composition tracking and configuration-aware canary deployment selection
- Root-cause localization via cross-configuration failure correlation
- Cost/fidelity tradeoffs between SIL and HIL coverage across configuration variants
- Configuration deprecation and lifecycle management processes