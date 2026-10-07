## Documenting and Presenting Simulation Engineering Work


### Overview

Simulation and digital twin work is only as valuable as it is *reproducible*, *credible*, and *communicable*. A well-built physics-based robot simulation that nobody can rerun, validate, or understand has little portfolio or organizational value. This topic covers how to document simulation engineering artifacts (models, scenes, controllers, datasets, experiments) and how to present them to three distinct audiences: **engineers** (who need to reproduce and extend), **stakeholders** (who need decisions and risk framing), and **hiring or review committees** (who need evidence of depth and judgment).

**Key Points**

- Documentation is an engineering deliverable with its own acceptance criteria, not an afterthought.
- Every simulation claim should be traceable to a versioned model, configuration, seed, and software environment.
- Credibility comes from **verification, validation, and uncertainty quantification (VVUQ)**, not from visual polish.
- Presentation format should be matched to audience: reproducible repository, technical report, demo video, and executive summary each serve different purposes.
- Honest limitations sections increase trust; they do not weaken a portfolio.

---

### The Documentation Stack

A complete simulation project is documented in layers. Each layer answers a different question.

| Layer | Question Answered | Typical Artifact |
| --- | --- | --- |
| Purpose & scope | Why does this simulation exist? What decisions does it support? | Project charter, `README.md` intro |
| Architecture | How is the system structured? | Architecture diagram, ADRs |
| Model description | What is modeled, at what fidelity, with which assumptions? | Model card, parameter tables |
| Reproduction | How do I run it and get the same result? | Setup guide, lockfiles, container image |
| Validation | Why should I trust it? | VVUQ report, sim-to-real comparison |
| Results | What did it show? | Experiment logs, plots, tables |
| Limitations & next steps | Where does it break? What is next? | Limitations section, roadmap |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Helvetica, Arial, sans-serif">
<text x="380" y="28" text-anchor="middle" font-size="18" font-weight="bold">Simulation Documentation Stack (svg_diagram)</text>
<rect x="140" y="50" width="480" height="44" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="380" y="77" text-anchor="middle" font-size="14">Purpose &amp; Scope (why / which decisions)</text>
<rect x="140" y="104" width="480" height="44" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="380" y="131" text-anchor="middle" font-size="14">Architecture (components, interfaces, ADRs)</text>
<rect x="140" y="158" width="480" height="44" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="380" y="185" text-anchor="middle" font-size="14">Model Description (assumptions, parameters, fidelity)</text>
<rect x="140" y="212" width="480" height="44" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="380" y="239" text-anchor="middle" font-size="14">Reproduction (environment, seeds, run commands)</text>
<rect x="140" y="266" width="480" height="44" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="380" y="293" text-anchor="middle" font-size="14">Validation (VVUQ, sim-to-real gap)</text>
<rect x="140" y="320" width="480" height="44" fill="#f3e8ff" stroke="#7e22ce" stroke-width="1.5" />
<text x="380" y="347" text-anchor="middle" font-size="14">Results &amp; Limitations (evidence, honest caveats)</text>
<text x="380" y="395" text-anchor="middle" font-size="12" fill="#444">Each layer supports the credibility of the layers above it</text>
</svg>

---

### Repository Structure for Simulation Projects

A predictable layout lets reviewers find assets quickly. A recommended structure:

```text
warehouse-amr-digital-twin/
├── README.md                  # Entry point: purpose, quickstart, results summary
├── LICENSE
├── CITATION.cff               # How to cite the work
├── CHANGELOG.md
├── docs/
│   ├── architecture.md
│   ├── model_card.md          # Assumptions, fidelity, parameters
│   ├── validation_report.md   # VVUQ evidence
│   ├── decisions/             # Architecture Decision Records (ADRs)
│   │   ├── 0001-choose-physics-engine.md
│   │   └── 0002-time-step-policy.md
│   └── figures/
├── assets/
│   ├── urdf/                  # Robot descriptions
│   ├── meshes/
│   └── worlds/                # Scene / environment definitions
├── configs/
│   ├── baseline.yaml
│   └── experiments/           # One config per experiment
├── src/
│   ├── sim/                   # Simulation wrappers, environments
│   ├── control/               # Controllers under test
│   └── analysis/              # Metrics, plotting
├── experiments/
│   └── 2025-01-nav-benchmark/
│       ├── run.sh
│       ├── results.csv
│       └── notes.md
├── tests/                     # Unit, regression, and determinism tests
├── docker/
│   └── Dockerfile
├── environment.lock           # Pinned dependencies
└── media/                     # Demo videos, GIFs (small, LFS if large)
```

**Key Points**

- Keep **configs separate from code** so experiments are declarative and diffable.
- Store **one config file per experiment** so every reported number maps to a file.
- Use Git LFS or external artifact storage for large meshes, rosbags, and videos.

---

### Writing an Effective README

The README is the most-read document in any project. It should let a stranger understand the project in 60 seconds and run it in 10 minutes.

**Recommended README Skeleton**

```markdown
# Project Title

One-sentence purpose: what is simulated, for what decision or purpose.

![demo](media/demo.gif)

## Highlights
- Headline result with a number and its uncertainty
- Key technical contribution
- Simulation-to-real status (validated / unvalidated / partially validated)

## Quickstart
docker build -t amr-twin -f docker/Dockerfile .
docker run --rm -it amr-twin python -m src.sim.run --config configs/baseline.yaml

## Architecture
Link to docs/architecture.md and include one diagram.

## Results
Table of key metrics across scenarios, with seeds and confidence intervals.

## Validation
Summary of how the model was checked against reference data.

## Limitations
Explicit list of what the simulation does not capture.

## Reproducing the Results
Exact commands, expected runtime, expected outputs.

## Citation and License
```

**Key Points**

- Lead with the *result and purpose*, not the installation steps.
- Put a visual (GIF or diagram) above the fold.
- Provide a single copy-pasteable command that reproduces the headline result.

---

### Model Cards for Simulation Assets

Borrowing from machine learning, a **model card** documents a simulation model's intended use, assumptions, and known failure regions. This is especially valuable for digital twins, where stakeholders may over-trust a model.

**Model Card Template**

```markdown
# Model Card: Differential-Drive AMR Dynamics Model

## Intended Use
Path-planning and fleet-throughput studies at speeds up to 1.5 m/s on flat floors.

## Out-of-Scope Use
Not suitable for: collision-force estimation, slope traversal, wheel-slip on wet surfaces.

## Model Structure
- Rigid-body chassis, two driven wheels, one passive caster
- Wheel-ground contact: Coulomb friction, no slip model
- Motor: first-order torque-speed lag, time constant 0.05 s

## Parameters
| Parameter | Value | Source | Uncertainty |
|---|---|---|---|
| Mass | 42.0 kg | Scale measurement | ±0.5 kg |
| Wheel radius | 0.085 m | Datasheet | ±0.001 m |
| Motor time constant | 0.05 s | System identification | ±0.01 s |

## Fidelity and Time Step
Fixed step 1 ms physics, 10 ms control loop.

## Known Failure Regions
Accuracy degrades above 1.5 m/s and during aggressive turning.

## Validation Summary
Trajectory RMSE vs. motion-capture data: 0.043 m (n = 30 runs).

## Version and Provenance
Commit hash, date, author.
```

---

### Reproducibility Engineering

Reproducibility in simulation depends on controlling four sources of variation: **software environment**, **randomness**, **model/config versions**, and **numerical nondeterminism**.

#### Environment Capture

- Pin dependencies with a lockfile (`pip-tools`, `conda-lock`, `poetry.lock`, or similar).
- Provide a container image (Docker or Apptainer) so the physics engine, drivers, and OS libraries are fixed.
- Record simulator version, engine version, and GPU driver version in every run's metadata.

#### Seed Management

A single master seed should deterministically derive all sub-seeds so that each component (sensor noise, domain randomization, initial conditions) is independently controlled.

**Example**

```python
import json
import platform
import subprocess
import numpy as np


def make_rngs(master_seed: int) -> dict[str, np.random.Generator]:
    """Derive independent, reproducible RNG streams from one master seed."""
    ss = np.random.SeedSequence(master_seed)
    child_seeds = ss.spawn(3)
    return {
        "sensor_noise": np.random.default_rng(child_seeds[0]),
        "domain_randomization": np.random.default_rng(child_seeds[1]),
        "initial_conditions": np.random.default_rng(child_seeds[2]),
    }


def collect_run_metadata(config_path: str, master_seed: int) -> dict:
    """Capture provenance for a simulation run."""
    git_hash = subprocess.check_output(
        ["git", "rev-parse", "HEAD"], text=True
    ).strip()
    return {
        "git_commit": git_hash,
        "config_path": config_path,
        "master_seed": master_seed,
        "python_version": platform.python_version(),
        "platform": platform.platform(),
        "numpy_version": np.__version__,
    }


if __name__ == "__main__":
    rngs = make_rngs(master_seed=42)
    meta = collect_run_metadata("configs/baseline.yaml", 42)
    print(json.dumps(meta, indent=2))
    print(rngs["initial_conditions"].uniform(-0.1, 0.1, size=3))
```

**Output**

```text
{
  "git_commit": "<40-character commit hash>",
  "config_path": "configs/baseline.yaml",
  "master_seed": 42,
  "python_version": "3.11.x",
  "platform": "<OS and kernel string>",
  "numpy_version": "<installed version>"
}
[<three floats in [-0.1, 0.1], identical on every run with seed 42>]
```

The random values are deterministic for a given NumPy generator implementation and seed; exact digits may differ across NumPy major versions if the bit generator defaults change.

#### Determinism Caveats

- Bit-exact reproducibility across different CPUs, GPUs, or physics-engine versions is **not guaranteed**; floating-point reduction order, multithreading, and GPU kernels can introduce divergence. [Inference] Statistical reproducibility (same distribution of outcomes over many seeds) is the more realistic target for contact-rich robotics simulation.
- Chaotic or contact-heavy scenarios amplify tiny numerical differences, so report **distributions over seeds**, not single runs.
- Behavior varies by engine and version; verify determinism empirically with a regression test (below).

**Determinism Regression Test**

```python
import numpy as np


def run_episode(seed: int) -> np.ndarray:
    """Placeholder for a full simulation episode returning a trajectory."""
    rng = np.random.default_rng(seed)
    state = np.zeros(2)
    trajectory = []
    for _ in range(100):
        state = state + 0.01 * rng.normal(size=2)
        trajectory.append(state.copy())
    return np.array(trajectory)


def test_same_seed_same_trajectory():
    a = run_episode(seed=7)
    b = run_episode(seed=7)
    np.testing.assert_allclose(a, b, rtol=0, atol=1e-12)


def test_different_seed_different_trajectory():
    a = run_episode(seed=7)
    b = run_episode(seed=8)
    assert not np.allclose(a, b)
```

---

### Configuration as Documentation

Declarative experiment configs double as documentation because they record exactly what was run.

**Example**

```yaml
# configs/experiments/nav_benchmark_dense.yaml
experiment:
  name: nav_benchmark_dense
  description: Navigation success rate in dense-obstacle warehouse layouts
  master_seed: 1234
  num_episodes: 200

simulator:
  engine: mujoco          # example; substitute your engine
  timestep: 0.001         # seconds
  control_rate_hz: 100

scene:
  world_file: assets/worlds/warehouse_dense.xml
  obstacle_density: 0.35

robot:
  model_file: assets/urdf/amr_v2.urdf
  max_speed: 1.2          # m/s

controller:
  type: dwa_local_planner
  params:
    lookahead: 1.5
    obstacle_weight: 2.0

metrics:
  - success_rate
  - time_to_goal
  - min_clearance
```

**Key Points**

- Never embed magic numbers in code that appear in reported results; surface them in configs.
- Log the **resolved** config (after defaults and overrides) alongside each run's outputs.

---

### Verification, Validation, and Uncertainty Quantification (VVUQ)

Presenting simulation work credibly requires distinguishing three questions.

| Activity | Question | Example |
| --- | --- | --- |
| **Verification** | Are we solving the equations correctly? | Energy conservation check, convergence under time-step refinement |
| **Validation** | Are we solving the correct equations for the real system? | Compare simulated vs. measured trajectories |
| **Uncertainty Quantification** | How much do parameter and input uncertainties affect outputs? | Monte Carlo over mass, friction, latency |

#### Verification Example: Time-Step Convergence

For a numerical integrator of order $p$, halving the step size $h$ should reduce the error by roughly a factor of $2^p$. The observed order of convergence between two step sizes is:

$$p_{\text{obs}} = \frac{\ln\left(\dfrac{e_{h}}{e_{h/2}}\right)}{\ln 2}$$

where $e_h$ is the error with step $h$ and $e_{h/2}$ the error with step $h/2$.

```python
import numpy as np


def simulate_pendulum(dt: float, t_end: float = 5.0) -> float:
    """Semi-implicit Euler for a simple pendulum; return final angle."""
    g, L = 9.81, 1.0
    theta, omega = 0.5, 0.0
    steps = int(round(t_end / dt))
    for _ in range(steps):
        omega += -(g / L) * np.sin(theta) * dt
        theta += omega * dt
    return theta


# Use a very fine step as the reference solution
reference = simulate_pendulum(dt=1e-5)

errors = {}
for dt in [0.02, 0.01, 0.005]:
    errors[dt] = abs(simulate_pendulum(dt) - reference)

dts = sorted(errors.keys(), reverse=True)
for coarse, fine in zip(dts[:-1], dts[1:]):
    p_obs = np.log(errors[coarse] / errors[fine]) / np.log(coarse / fine)
    print(f"dt {coarse} -> {fine}: observed order ~ {p_obs:.2f}")
```

**Output**

```text
dt 0.02 -> 0.01: observed order ~ 1.0 (approximate)
dt 0.01 -> 0.005: observed order ~ 1.0 (approximate)
```

Semi-implicit Euler is a first-order method, so an observed order near 1 is the expected result; exact printed values depend on the reference step and problem.

#### Validation Metrics

For comparing a simulated trajectory $\hat{\mathbf{x}}_k$ against measured data $\mathbf{x}_k$ over $N$ samples, common metrics include root-mean-square error:

$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{k=1}^{N}\left\lVert \hat{\mathbf{x}}_k - \mathbf{x}_k \right\rVert^2}$$

and maximum deviation:

$$e_{\max} = \max_{k}\left\lVert \hat{\mathbf{x}}_k - \mathbf{x}_k \right\rVert$$

Report both: RMSE summarizes typical accuracy, while $e_{\max}$ exposes worst-case behavior that matters for safety.

```python
import numpy as np


def rmse(sim: np.ndarray, real: np.ndarray) -> float:
    """RMSE over trajectories of shape (N, D)."""
    diff = sim - real
    return float(np.sqrt(np.mean(np.sum(diff**2, axis=1))))


def max_deviation(sim: np.ndarray, real: np.ndarray) -> float:
    diff = sim - real
    return float(np.max(np.linalg.norm(diff, axis=1)))


rng = np.random.default_rng(0)
real = np.cumsum(rng.normal(0, 0.01, size=(200, 2)), axis=0)
sim = real + rng.normal(0, 0.02, size=real.shape)

print(f"RMSE: {rmse(sim, real):.4f} m")
print(f"Max deviation: {max_deviation(sim, real):.4f} m")
```

**Output**

```text
RMSE: ~0.028 m
Max deviation: ~0.09 m
```

Values are approximate because the noise is random; with the fixed seed they repeat on the same NumPy version.

#### Reporting Uncertainty Across Seeds

Report outcomes as a mean with a confidence interval, never a single run. For $n$ independent seeds with sample mean $\bar{x}$ and sample standard deviation $s$, an approximate 95% confidence interval for the mean is:

$$\bar{x} \pm t_{0.975,\,n-1}\,\frac{s}{\sqrt{n}}$$

```python
import numpy as np
from scipy import stats


def mean_ci(values: np.ndarray, confidence: float = 0.95):
    n = len(values)
    mean = np.mean(values)
    sem = stats.sem(values)  # uses ddof=1 (sample standard deviation)
    half_width = sem * stats.t.ppf((1 + confidence) / 2, df=n - 1)
    return mean, mean - half_width, mean + half_width


success_rates = np.array([0.91, 0.88, 0.93, 0.90, 0.87, 0.92, 0.89, 0.94, 0.90, 0.91])
m, lo, hi = mean_ci(success_rates)
print(f"Success rate: {m:.3f} (95% CI [{lo:.3f}, {hi:.3f}], n={len(success_rates)})")
```

**Output**

```text
Success rate: 0.905 (95% CI [0.891, 0.919], n=10)
```

**Key Points**

- The confidence interval above treats seeds as independent samples; this assumption should be stated, and it can be violated if seeds share hidden state.
- For success/failure metrics with few episodes, prefer a binomial interval (e.g., Wilson) over a normal approximation.

---

### Sim-to-Real Gap Documentation

For digital twins and sim-to-real work, an explicit **gap analysis** builds credibility.

| Gap Source | How to Document | Mitigation Evidence |
| --- | --- | --- |
| Dynamics mismatch | System-ID residuals, trajectory RMSE | Parameter refinement, domain randomization ranges |
| Sensor model error | Noise/bias comparison histograms | Calibrated noise models |
| Actuation latency | Measured vs. simulated step response | Latency injection |
| Unmodeled contacts | Failure case catalog | Contact-model upgrade or scope exclusion |
| Environment mismatch | Scene fidelity notes | Photogrammetry or measured layouts |

**Key Points**

- Include at least one **negative result** or failure case; it demonstrates engineering honesty.
- State clearly whether the model was validated against real data, or only against another simulator (a weaker form of evidence).

---

### Architecture Decision Records (ADRs)

ADRs capture *why* a design choice was made, which is often more valuable to future maintainers than the choice itself.

**ADR Template**

```markdown
# ADR 0002: Fixed 1 ms Physics Time Step

## Status
Accepted

## Context
Contact-rich gripper simulation showed penetration artifacts at 5 ms steps.

## Decision
Use a fixed 1 ms physics step with a 10 ms control loop (10 physics steps per control step).

## Consequences
- (+) Stable contacts, deterministic step count per control tick
- (-) 5x wall-clock cost versus 5 ms steps
- (-) Real-time factor drops below 1.0 in scenes with more than N bodies

## Alternatives Considered
Adaptive stepping (rejected: breaks determinism and control-loop synchronization).
```

---

### Visualization and Results Presentation

#### Choosing the Right Figure

| Goal | Recommended Figure |
| --- | --- |
| Show trajectory accuracy | Overlay of sim vs. real paths with shaded error band |
| Compare controllers | Box or violin plot across seeds |
| Show learning progress | Learning curve with confidence band across seeds |
| Show sensitivity | Tornado plot or Sobol index bar chart |
| Show system behavior | Annotated screenshot or short GIF |
| Show pipeline | Architecture / data-flow diagram |

#### Example: Comparison Plot with Uncertainty

```python
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(3)
controllers = ["PID", "MPC", "RL policy"]
data = [
    rng.normal(0.85, 0.04, 20),
    rng.normal(0.92, 0.03, 20),
    rng.normal(0.90, 0.06, 20),
]

fig, ax = plt.subplots(figsize=(6, 4))
ax.boxplot(data, labels=controllers, showmeans=True)
ax.set_ylabel("Task success rate")
ax.set_title("Controller comparison over 20 seeds")
ax.grid(axis="y", alpha=0.3)
fig.tight_layout()
fig.savefig("docs/figures/controller_comparison.png", dpi=200)
```

**Key Points**

- Label axes with units and state the number of seeds or episodes in the caption.
- Use colorblind-safe palettes and avoid encoding meaning in color alone.
- Save figures from scripts (not manual screenshots) so they regenerate when data changes.

---

### Demo Videos and Recordings

A short demo often communicates more than pages of text, but it must be honest about what it shows.

**Demo Video Checklist**

- 60 to 120 seconds; lead with the most compelling behavior.
- Show the **simulation and the metrics together** (a live plot or overlay).
- Include a picture-in-picture of real hardware if a sim-to-real comparison exists.
- Overlay text stating scenario, controller, and whether the run is a typical or best-case sample.
- Clearly label speed-ups (for example, "4x playback").
- Avoid cherry-picking: also show a failure case or link to a batch of unedited runs.

**Headless Recording Example**

```bash
# Example: record a headless render to video using ffmpeg from saved frames
ffmpeg -framerate 30 -i frames/frame_%05d.png \
       -c:v libx264 -pix_fmt yuv420p -crf 20 \
       media/demo.mp4

# Create a lightweight GIF for the README
ffmpeg -i media/demo.mp4 -vf "fps=12,scale=640:-1:flags=lanczos" media/demo.gif
```

---

### Technical Report Structure

For deeper documentation, structure a report like a short paper.

```markdown
1. Abstract (problem, method, headline result with uncertainty)
2. Introduction and Objectives (decision the simulation supports)
3. System and Model Description (assumptions, parameters, fidelity)
4. Implementation (architecture, tooling, performance)
5. Verification and Validation (methods and evidence)
6. Experiments and Results (setup, metrics, statistics)
7. Discussion (interpretation, failure modes, sim-to-real gap)
8. Limitations and Future Work
9. Reproducibility Statement (commit, container, seeds, runtime)
10. References and Appendices
```

**Key Points**

- Write a one-paragraph **reproducibility statement** naming the commit, container digest, seeds, and hardware.
- Put tuning tables, extended results, and derivations in appendices to keep the main text readable.

---

### Presenting to Different Audiences

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Helvetica, Arial, sans-serif">
<text x="390" y="26" text-anchor="middle" font-size="18" font-weight="bold">Audience-Tailored Presentation (svg_diagram)</text>
<rect x="290" y="120" width="200" height="60" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="390" y="146" text-anchor="middle" font-size="14" font-weight="bold">Simulation Work</text>
<text x="390" y="164" text-anchor="middle" font-size="12">(single source of truth)</text>
<rect x="20" y="50" width="220" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="130" y="76" text-anchor="middle" font-size="13" font-weight="bold">Engineers</text>
<text x="130" y="96" text-anchor="middle" font-size="11">Repo, configs, tests, ADRs</text>
<rect x="540" y="50" width="220" height="70" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="650" y="76" text-anchor="middle" font-size="13" font-weight="bold">Stakeholders</text>
<text x="650" y="96" text-anchor="middle" font-size="11">Decisions, risk, cost, timeline</text>
<rect x="150" y="210" width="220" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="260" y="236" text-anchor="middle" font-size="13" font-weight="bold">Reviewers / Hiring</text>
<text x="260" y="256" text-anchor="middle" font-size="11">Depth, judgment, evidence</text>
<rect x="410" y="210" width="220" height="70" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="1.5" />
<text x="520" y="236" text-anchor="middle" font-size="13" font-weight="bold">Operators / Users</text>
<text x="520" y="256" text-anchor="middle" font-size="11">Runbooks, dashboards, limits</text>
<line x1="240" y1="90" x2="290" y2="135" stroke="#333" stroke-width="1.5" />
<line x1="540" y1="90" x2="490" y2="135" stroke="#333" stroke-width="1.5" />
<line x1="300" y1="210" x2="340" y2="180" stroke="#333" stroke-width="1.5" />
<line x1="480" y1="210" x2="440" y2="180" stroke="#333" stroke-width="1.5" />
</svg>

#### Engineering Audience

- Emphasize reproducibility, architecture, extension points, and test coverage.
- Provide a "how to add a new robot / scene / controller" guide.

#### Stakeholder and Executive Audience

- Lead with the **decision** the simulation informs and the recommended action.
- Translate metrics into business or operational terms (throughput, downtime avoided, cost).
- Present confidence and risk explicitly, including what remains unvalidated.

**Executive One-Page Summary Template**

```markdown
# Summary: Fleet Throughput Study

**Decision supported:** Whether to deploy 12 vs. 16 AMRs in Zone B.
**Recommendation:** 14 AMRs (throughput plateau beyond 14 in simulation).
**Confidence:** Moderate. Model validated on single-robot trajectories (RMSE 4 cm);
multi-robot congestion behavior not yet validated on-site.
**Key risk:** Congestion at aisle intersections may be under-predicted.
**Next step:** 2-week on-site pilot with 6 robots to validate congestion model.
```

#### Portfolio and Interview Audience

- Curate **two or three flagship projects** rather than many shallow ones.
- For each, state your **specific contribution** (especially on team projects).
- Be prepared to discuss design tradeoffs, failure modes, and what you would change.

**Suggested Presentation Narrative (STAR-adapted for engineering)**

1. **Problem:** What decision or capability needed simulation?
2. **Approach:** Modeling choices and why (fidelity vs. cost).
3. **Validation:** How you established trust.
4. **Results:** Quantified outcomes with uncertainty.
5. **Reflection:** Limitations, surprises, and next steps.

---

### Capstone Presentation Structure

A typical 15-minute capstone talk can follow this timing.

| Segment | Time | Content |
| --- | --- | --- |
| Motivation and problem | 2 min | Why this simulation, what decision |
| System and model overview | 3 min | Architecture diagram, key assumptions |
| Live or recorded demo | 3 min | Behavior with metrics overlay |
| Validation and results | 4 min | Sim-vs-real or benchmark comparison, uncertainty |
| Limitations and lessons | 2 min | Honest failures, gap analysis |
| Next steps and Q&A prep | 1 min | Roadmap, open questions |

**Key Points**

- Prepare a **backup recording** for live demos; simulators and GPUs fail at the worst times.
- Prepare appendix slides for anticipated questions (parameter sources, solver settings, statistical method).
- Rehearse the "what would you do differently" answer.

---

### Continuous Documentation with CI

Automating documentation checks keeps docs from drifting from code.

**Example: GitHub Actions Workflow**

```yaml
# .github/workflows/docs-and-repro.yml
name: docs-and-repro
on:
  push:
    branches: [main]
  pull_request:

jobs:
  test-and-build-docs:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.11"

      - name: Install pinned dependencies
        run: pip install -r requirements.lock

      - name: Run determinism and regression tests
        run: pytest tests/ -q

      - name: Regenerate figures from committed results
        run: python -m src.analysis.make_figures --results experiments/ --out docs/figures

      - name: Build documentation site
        run: |
          pip install mkdocs mkdocs-material
          mkdocs build --strict

      - name: Upload docs artifact
        uses: actions/upload-artifact@v4
        with:
          name: docs-site
          path: site/
```

**Key Points**

- `mkdocs build --strict` fails on broken links and missing pages.
- Regenerate figures in CI to confirm the committed plots match the committed data.
- Consider a smoke-test job that runs one short episode in headless mode.

---

### Metadata and Citability

Making work citable and discoverable increases its long-term value.

**Example `CITATION.cff`**

```yaml
cff-version: 1.2.0
title: "Warehouse AMR Digital Twin"
message: "If you use this work, please cite it as below."
authors:
  - family-names: "Doe"
    given-names: "Jane"
version: "1.0.0"
date-released: "2025-01-15"
license: MIT
repository-code: "https://github.com/example/warehouse-amr-digital-twin"
```

- Tag releases (`v1.0.0`) so results in a report map to an immutable snapshot.
- Archive releases in a long-term repository that issues a persistent identifier (for example, via Zenodo's GitHub integration) if citation is desired.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Reporting a single best run | Overstated performance | Report distributions over many seeds |
| No parameter provenance | Untrustworthy model | Cite source and uncertainty for every parameter |
| Screenshots only, no code | Unverifiable claims | Provide a runnable, containerized repo |
| Hiding failures | Loss of credibility | Include failure case catalog |
| Validating against another simulator only | Weak evidence | State this explicitly; seek real data |
| Undocumented time step and solver settings | Irreproducible results | Record in config and model card |
| Stale README | Confused users | CI checks and a documented quickstart test |
| Over-polished visuals, thin validation | Skeptical reviewers | Balance rendering effort with VVUQ effort |

---

### Quality Checklist

**Reproducibility**

- [ ] One command reproduces the headline result
- [ ] Dependencies pinned; container provided
- [ ] Master seed and derived seeds recorded
- [ ] Resolved config logged per run

**Credibility**

- [ ] Assumptions and fidelity documented in a model card
- [ ] Verification checks (e.g., convergence) reported
- [ ] Validation evidence with quantitative metrics
- [ ] Uncertainty reported (confidence intervals, seed counts)
- [ ] Limitations and failure cases listed

**Communication**

- [ ] README leads with purpose and result
- [ ] Architecture diagram present
- [ ] Demo video with metrics overlay
- [ ] Audience-specific summaries prepared
- [ ] Specific personal contribution stated (team projects)

---

### Conclusion

Documenting and presenting simulation engineering work is the discipline of converting a running simulation into *evidence*: evidence that the model is appropriate for its purpose, that the results can be reproduced, and that the limits are understood. Strong capstones and portfolios pair technical depth (validated models, quantified uncertainty) with clear communication tailored to each audience. Treating documentation, reproducibility infrastructure, and presentation as first-class deliverables, versioned and tested like code, is what separates a demo from an engineering contribution.

---

### Related Topics

- Verification, Validation, and Accreditation (VV&A) standards for simulation
- Sensitivity analysis methods (Sobol indices, Morris screening)
- System identification workflows for digital twin calibration
- Domain randomization reporting and sim-to-real benchmarks
- Experiment tracking tools (MLflow, Weights & Biases, DVC)
- Container and workflow orchestration for large-scale simulation (Docker, Apptainer, Kubernetes)
- Technical writing for engineering reports and papers
- Open-source licensing and contribution guidelines for robotics projects
- Building interactive dashboards for digital twin monitoring
- Peer review and code review practices for simulation codebases