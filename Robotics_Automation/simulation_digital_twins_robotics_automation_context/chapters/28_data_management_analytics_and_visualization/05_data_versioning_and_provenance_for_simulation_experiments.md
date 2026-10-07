## Data Versioning and Provenance for Simulation Experiments


### Definition and Scope

Data versioning and provenance for simulation experiments addresses the practices and tooling used to track exactly what produced a given simulation result — which scenario configuration, which model/engine version, which input data, and which code version — so that results can be reproduced, compared meaningfully across experiments, and audited after the fact. This topic formalizes and extends the provenance metadata concept introduced under data pipelines for simulation and twin telemetry, treating it as a dedicated discipline with its own tooling and practices rather than a single ingestion-time metadata field.

### Why Provenance Is a Distinct Concern from General Data Storage

Storing simulation output telemetry (covered under time-series databases and simulation pipelines) captures *what happened* during a run. Provenance tracking captures *why it happened that way* — the complete causal chain of configuration, code, and inputs that produced that specific output. Without rigorous provenance tracking, several practically important questions become difficult or impossible to answer reliably:

- "Can we reproduce this exact result if we need to investigate it further?"
- "Which specific model version produced the result we are currently relying on for a design decision?"
- "Did an unintentional configuration change between two runs explain an unexpected difference in outcome, or is the difference a genuine finding?"
- "Which of our historical simulation results are still valid given a since-corrected bug in the simulation engine, and which need to be re-run?"

### Core Provenance Elements to Track

```mermaid
flowchart TD
    A[Simulation Result] --> B[Scenario/Configuration Definition]
    A --> C[Simulation Engine Version]
    A --> D[Model/Asset Versions Used]
    A --> E[Input Data Version]
    A --> F[Code Version: Custom Logic, Scripts]
    A --> G[Compute Environment: Container Image, Hardware]
    A --> H[Random Seed - Where Applicable]
```

#### Scenario/Configuration Definition

The specific parameter set defining what was simulated — environment layout, robot configuration, physical parameters, duration — as introduced under the SimaaS job-submission pattern and the simulation-telemetry provenance schema.

#### Simulation Engine Version

The exact version of the physics/simulation engine used, since engine updates (bug fixes, physics model changes, numerical solver updates) can alter simulation behavior even with an identical scenario configuration.

#### Model/Asset Versions

Versions of any 3D models, sensor models, or trained ML models (e.g., a perception model used within a simulated pipeline) referenced by the scenario, since these commonly evolve independently of the simulation engine itself.

#### Input Data Version

For simulations initialized from real-world data (e.g., a digital twin snapshot used as a starting state, per the predictive-maintenance-validation example introduced earlier), the specific version or timestamp of that input data.

#### Code Version

Version control commit/tag identifying the exact version of any custom simulation logic, analysis scripts, or reward functions (for RL training contexts) used, typically tracked via standard source control tooling rather than a bespoke mechanism.

#### Compute Environment

The container image version and, where relevant, specific hardware characteristics used to execute the run — relevant because, as noted under containerized simulation deployment, subtle numerical or performance differences can arise from environment differences even with identical logical configuration. [Inference]

#### Random Seed

Where the simulation involves any stochastic element (randomized initial conditions, domain-randomization parameters, RL exploration), the specific seed value used, without which exact reproduction of a specific run's outcome is not possible even with every other provenance element held constant.

### Reproducibility Levels

Not all reproducibility needs are equal, and it is useful to distinguish tiers of reproducibility guarantee:

| Tier | Guarantee | Typical Requirement |
| --- | --- | --- |
| Exact reproducibility | Bit-for-bit identical output | All provenance elements pinned exactly, including seed, and deterministic execution (no floating-point non-determinism from parallel execution ordering) |
| Statistical reproducibility | Same statistical distribution of outcomes, not identical individual runs | Configuration and code pinned; seed may vary across runs, but multiple runs should show consistent aggregate behavior |
| Qualitative reproducibility | Same general conclusion/behavior pattern | Configuration and code approximately matched; useful for confirming a finding still holds after a minor, deliberate change |

Exact reproducibility is often harder to achieve in practice than it first appears, since parallelized simulation execution (particularly GPU-accelerated physics with non-deterministic execution ordering across parallel threads) can introduce floating-point non-determinism even with an identical seed and configuration — meaning exact bit-for-bit reproducibility may not be achievable for some simulation architectures without specific deterministic-execution configuration, if supported at all. [Unverified — determinism guarantees vary significantly by specific simulation engine and execution mode; verify against the specific engine's documentation before assuming exact reproducibility is achievable]

### Experiment Tracking Tooling

Dedicated experiment-tracking platforms (e.g., MLflow, Weights & Biases, and similar tools originating primarily in the ML training space but applicable to simulation experiment tracking more broadly) provide structured capability for capturing provenance systematically:

- **Automatic run logging**: capturing configuration parameters, code version (often via automatic git commit hash capture), and environment details automatically at run start, reducing reliance on manual provenance record-keeping which is prone to being forgotten or inconsistently applied
- **Artifact linking**: associating specific output artifacts (result datasets, trained model checkpoints, generated visualizations) with the specific run that produced them
- **Comparison tooling**: supporting side-by-side comparison of configuration and results across multiple runs, directly useful for the kind of "did a configuration change explain this difference" investigation provenance tracking is meant to support
- **Lineage/dependency tracking**: for pipelines where one experiment's output feeds a subsequent experiment's input (e.g., a trained model used to initialize a further training run), tracking this dependency chain so the full lineage back to original raw inputs can be traced

[Unverified — specific current feature sets and relative strengths of named experiment-tracking platforms should be verified against current vendor documentation, as this space evolves]

### Data Versioning for Large Simulation Assets

Beyond experiment-run metadata, the underlying data assets themselves (3D models, large training datasets, model checkpoints) commonly require their own versioning discipline, distinct from standard source-control tooling which is typically not well suited to large binary files:

- **Data version control tools**: tools designed specifically for versioning large data files alongside code (e.g., DVC-style approaches that track large-file versions via lightweight pointer files committed to standard source control, with actual large-file content stored separately in object storage) address the practical limitation of standard git-based version control for large binary simulation assets [Unverified — verify current tooling landscape and specific product capabilities against current documentation]
- **Immutable versioned storage**: storing dataset and asset versions in a way that a given version, once created, cannot be silently modified in place — new versions are created rather than overwriting prior versions — preserving the ability to reference an exact historical version reliably

### Provenance in Relation to Regulatory and Audit Requirements

For simulation results feeding safety-critical decisions (e.g., a virtual commissioning validation, or a safety interlock simulation validation, both covered earlier), provenance tracking is not merely a convenience but may be relevant to the audit trail expected to support formal validation and certification processes referenced under safety interlock simulation — since demonstrating exactly what was tested, under what configuration, and against what version of the control logic is often a component of a defensible validation record. [Unverified — specific audit/regulatory documentation requirements vary by jurisdiction, industry, and applicable standard; consult the specific regulatory framework governing the system under validation]

### Example: Provenance Tracking for a Robot Policy Development Pipeline

**Example**

A robotics team iterating on an RL-trained grasping policy (as introduced under machine learning models trained on twin-generated data) implements provenance tracking across their development pipeline:

1. **Experiment tracking integration**: every training run automatically logs the simulation engine version, the specific domain-randomization configuration used, the git commit hash of the training script and reward function, the container image tag defining the compute environment, and the random seed
2. **Dataset versioning**: the physical fine-tuning dataset (referenced in the earlier bin-picking example) is stored under a data-version-control tool, with each dataset version tagged and referenced by exact version in any training run's logged provenance, rather than referring to the dataset only by an ambiguous informal name like "latest bin-picking data"
3. **Lineage tracking**: because the final deployed model results from a simulation-pretraining stage followed by a real-data fine-tuning stage, the experiment-tracking system records the specific pretrained-model artifact used as the starting point for each fine-tuning run, preserving the full lineage from raw simulated training data through to the final deployed model
4. **Investigation use case**: when a deployed model's real-world grasp success rate unexpectedly drops after a routine update, the team uses the provenance record to compare the current deployed model's full configuration and lineage against the previous, better-performing version, quickly identifying that an intervening domain-randomization configuration change (rather than the intended fine-tuning data update) was the actual cause of the regression

This tracking discipline is what allows the investigation in step 4 to proceed by direct comparison of recorded provenance rather than through effortful, uncertain reconstruction of "what was different about the previous run." [Inference — illustrative composite pipeline]

### Common Pitfalls

- **Relying on informal naming conventions instead of structured provenance**: referring to datasets, models, or configurations by ambiguous informal labels ("the new dataset," "the improved model") rather than exact versioned references, making later precise comparison or reproduction unreliable
- **Assuming exact reproducibility without verifying determinism**: expecting bit-for-bit identical results from a pinned configuration and seed without confirming the specific simulation engine and execution mode actually guarantee deterministic execution, particularly relevant for GPU-parallelized physics simulation
- **Manual, inconsistently-applied provenance record-keeping**: relying on individual researchers or engineers to manually record configuration details for each run, leading to gaps or inconsistencies compared to automated capture via dedicated experiment-tracking tooling
- **Versioning code but not data/assets**: applying rigorous source-control discipline to simulation logic and scripts while treating large data assets (datasets, 3D models, model checkpoints) informally, undermining full reproducibility even when code versioning is otherwise well-managed

### Related Topics

- Data pipelines for simulation and twin telemetry
- Machine learning models trained on twin-generated data
- Cloud GPU infrastructure for large-scale simulation
- Virtual commissioning workflows
- Safety interlock simulation for automated systems
- Experiment tracking platforms and MLOps practices