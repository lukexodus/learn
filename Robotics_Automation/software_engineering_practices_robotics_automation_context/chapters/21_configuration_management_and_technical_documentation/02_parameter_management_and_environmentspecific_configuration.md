## Parameter Management and Environment-Specific Configuration


### Conceptual Overview

Parameter management and environment-specific configuration addresses how a software system's runtime-adjustable values — tuning constants, feature flags, connection endpoints, operational thresholds — are defined, organized, and correctly applied across the different contexts in which the same underlying codebase runs: development, simulation, a specific robot's individual hardware, a test fleet, and full production deployment. This is distinct from the hardware/firmware/calibration configuration management covered previously in that it concerns primarily software-level, frequently-adjusted values rather than infrequently-changing hardware or firmware identity — but the two domains intersect meaningfully, since some parameters (control gains, sensor thresholds) are themselves per-unit calibration data that must be managed with the same rigor as any other configuration item.

**Key Points**

- A useful organizing distinction is between **static configuration** (values fixed at build or deployment time, changed only through a new deployment) and **dynamic/runtime parameters** (values that can be adjusted while the system is running, without requiring a restart or redeployment) — ROS 2's parameter server exemplifies the latter, allowing a node's behavior to be tuned live, which is operationally powerful but introduces its own discipline requirements around who can change what, when, and how that change is tracked.
- Environment-specific configuration exists specifically to allow the same, unmodified application code to behave correctly across genuinely different deployment contexts (a simulated robot with no real hardware, a physical robot in a test lab, a physical robot in a customer's production facility) without requiring divergent code branches or manual code edits between environments — the parameter values differ; the logic that consumes them should not.

### The Configuration Precedence Hierarchy

```mermaid
flowchart TD
    A[Hardcoded defaults<br/>in source code] --> B[Environment-specific<br/>config file<br/>e.g. production.yaml]
    B --> C[Environment variables]
    C --> D[Command-line arguments /<br/>launch file overrides]
    D --> E[Runtime parameter<br/>server adjustment]
    E --> F[Effective value<br/>at any given moment]
```

**Key Points**

- A well-designed configuration system establishes a clear, documented **precedence order** — which source wins when the same parameter is specified in more than one place — since without an explicit and consistently-applied precedence rule, diagnosing why a system is behaving as though a parameter has a value different from what's in the "obvious" config file becomes a recurring and often confusing troubleshooting scenario, particularly once multiple team members are each accustomed to overriding parameters through different mechanisms.
- Layering configuration this way (defaults, then environment-specific overrides, then deployment-time overrides, then runtime adjustment) allows the vast majority of parameters to be set once at the appropriate layer and left alone, while still permitting targeted, well-scoped overrides for the specific cases that need them — a system with no layering, where every parameter must be explicitly and identically specified for every environment, both invites copy-paste drift between environment configs and obscures which values actually differ meaningfully between contexts.

### ROS 2 Parameter Architecture

**Key Points**

- ROS 2's parameter system associates parameters with individual nodes, declared at node startup (with a default value and optionally a descriptor specifying type, range, and constraints), and settable via YAML configuration files loaded at launch, command-line overrides, or live adjustment through `ros2 param set` or the parameter service API — this per-node scoping is a deliberate architectural choice distinguishing it from a single global configuration namespace, reflecting that most parameters are meaningfully owned by and relevant to a specific node's internal logic rather than being system-wide.

```yaml
# production_params.yaml
planning_node:
  ros__parameters:
    max_velocity: 1.2
    obstacle_inflation_radius: 0.35
    planning_frequency_hz: 10.0
```

```yaml
# simulation_params.yaml
planning_node:
  ros__parameters:
    max_velocity: 0.5  # conservative for simulation testing
    obstacle_inflation_radius: 0.35
    planning_frequency_hz: 10.0
```

- **Parameter descriptors** — specifying a parameter's type, valid numeric range, or a read-only flag at declaration time — provide a validation layer that rejects an invalid runtime adjustment (setting a velocity parameter to a negative value, or attempting to change a read-only parameter meant to be fixed at launch) before it can take effect, which is a meaningfully stronger safeguard than relying on the consuming code to defensively validate every parameter read at every use site.

### Environment-Specific Configuration Layering

```mermaid
flowchart TD
    A[Base configuration:<br/>values common across<br/>all environments] --> B[Development overlay:<br/>verbose logging,<br/>relaxed safety margins<br/>for bench testing]
    A --> C[Simulation overlay:<br/>simulated sensor noise models,<br/>use_sim_time enabled]
    A --> D[Staging/test-fleet overlay:<br/>production-like values,<br/>enhanced diagnostics enabled]
    A --> E[Production overlay:<br/>full safety margins,<br/>minimal diagnostic overhead]
```

**Key Points**

- Structuring configuration as a **base layer plus environment-specific overlays** (rather than four or more fully independent, complete configuration files) means a parameter common to all environments is defined once, and only genuinely environment-differing values need to be explicitly called out in each overlay — this both reduces duplication and, importantly, makes the overlays themselves function as a form of documentation: reading the "production overlay" file directly communicates exactly which values differ from the common baseline for production specifically, which a set of four independently-complete config files would not make as immediately apparent.
- A safety-relevant consideration specific to this layering: parameters affecting safety margins, speed limits, or operational envelopes should have their environment-specific overlay values subject to the same review rigor as any other safety-relevant change, since a "relaxed for testing" value accidentally left in place, or incorrectly carried into a production overlay through a copy-paste error, represents a realistic and consequential configuration management failure mode distinct from a purely functional bug.

### Secrets and Sensitive Configuration Values

**Key Points**

- Configuration management practice must distinguish **ordinary operational parameters** (tuning values, thresholds) from **secrets** (API keys, database credentials, certificates and private keys for the secure communication mechanisms covered earlier) — secrets should never be committed to version control alongside ordinary configuration files, even in an environment-specific overlay intended only for internal use, since version control history is difficult to fully purge and a leaked credential in history remains a risk even after the offending file is later removed from the current codebase.
- Dedicated secrets management tooling (HashiCorp Vault, cloud-provider secret managers, or at minimum environment-variable injection from a secured deployment pipeline rather than plaintext files checked into a repository) should handle the secrets category specifically, while ordinary parameter management (YAML files, ROS 2 parameter declarations) remains appropriate for non-sensitive operational values — conflating the two categories under one unified "configuration" handling approach is a common and consequential anti-pattern.

```mermaid
flowchart LR
    A[Ordinary parameters:<br/>tuning values, thresholds] --> B[Version-controlled<br/>YAML config files]
    C[Secrets:<br/>API keys, certificates,<br/>credentials] --> D[Dedicated secrets manager /<br/>injected at deploy time,<br/>never committed to VCS]
```

### Feature Flags as a Category of Parameter

**Key Points**

- **Feature flags** (boolean or enumerated parameters that toggle a specific behavior or code path on or off, independent of a full software deployment) extend parameter management's scope beyond simple tuning values into controlling which functionality is active — enabling a staged, controlled rollout of new behavior to a subset of a fleet without requiring a separate software build per rollout stage, connecting directly to the staged deployment and canary rollout practices covered under vulnerability management and general fleet deployment.
- A feature flag left permanently in an ambiguous or forgotten state (neither cleanly removed once a feature is fully rolled out, nor clearly documented as a long-term configurable option) accumulates as a form of technical debt — a codebase that must indefinitely support many code paths behind old, half-forgotten flags becomes harder to reason about and test comprehensively than one that periodically retires flags once their transitional purpose (a staged rollout, a specific experiment) has concluded.

### Configuration Validation and Schema Enforcement

**Key Points**

- Beyond ROS 2's per-parameter descriptor validation, **schema validation** applied to entire configuration files (using a tool like JSON Schema for YAML/JSON configs, or a typed configuration-loading library) catches structural errors — a misspelled parameter name, an incorrectly nested value, a type mismatch — at deployment or load time rather than allowing a malformed configuration to be silently accepted with the misspelled or mistyped value simply falling back to whatever default the consuming code happens to apply for an unrecognized key, a failure mode that can be difficult to detect precisely because it doesn't produce an outright error, only quietly incorrect behavior.
- Validating configuration as part of a CI pipeline — checking that every environment's configuration file is schema-valid, and optionally that safety-relevant parameter values fall within pre-approved bounds — extends the same automated quality-gate discipline applied to code (via linting and static analysis) to the configuration files themselves, catching a class of deployment-time error before it ever reaches a running system rather than discovering it only through observed anomalous behavior in the field.

### Common Pitfalls

- **No documented precedence order across configuration sources**: when defaults, config files, environment variables, launch arguments, and runtime parameter adjustments can all set the same value with no clear, consistently-understood rule for which wins, diagnosing unexpected effective parameter values becomes a recurring and disproportionately time-consuming troubleshooting exercise.
- **Configuration drift between environment overlays through copy-paste maintenance**: maintaining separate, largely-duplicated configuration files per environment rather than a base-plus-overlay structure invites values to silently diverge over time as changes are applied inconsistently across the duplicated files, until an environment's actual configuration no longer reflects what an engineer would reasonably assume from its intended relationship to the others.
- **Safety-relevant parameter values accidentally carried from a testing overlay into production**: a relaxed safety margin, elevated speed limit, or disabled safety check intended only for controlled bench or simulation testing reaching a production configuration through an overlay or copy-paste error represents a distinctly consequential configuration management failure, warranting the same review rigor as any other safety-relevant code change.
- **Secrets committed to version control alongside ordinary configuration**: even a single instance of a credential or private key committed to a repository, later "removed," typically remains recoverable from version control history unless deliberately purged — treating secrets with the same casual handling as ordinary tunable parameters creates a persistent, easily-overlooked exposure.
- **Feature flags never retired after their transitional purpose concludes**: accumulating an increasing number of permanent, half-forgotten flags controlling code paths whose original staged-rollout or experimental purpose has long since resolved makes the codebase progressively harder to fully test and reason about, since the actual number of meaningfully distinct configurations grows combinatorially with each unretired flag.
- **No schema or structural validation of configuration files before deployment**: allowing a malformed configuration file (a typo'd parameter name, an incorrect type) to be silently accepted by the consuming code, falling back to an unintended default rather than raising a clear validation error, can produce quietly incorrect behavior that is considerably harder to diagnose than an explicit, fail-fast configuration error would have been.

**Related Topics**

- Secrets management tooling (HashiCorp Vault, cloud provider secret managers) integration with fleet deployment pipelines
- JSON Schema and typed configuration validation libraries for structural config file enforcement
- Feature flag lifecycle management and technical debt from unretired flags
- ROS 2 parameter descriptors, constraints, and dynamic reconfiguration callback design
- CI-integrated configuration linting as a complement to code-level static analysis practice