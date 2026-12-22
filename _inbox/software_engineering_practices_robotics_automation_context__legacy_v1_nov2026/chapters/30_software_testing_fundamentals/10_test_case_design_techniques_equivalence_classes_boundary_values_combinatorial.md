## Test Case Design Techniques (Equivalence Classes, Boundary Values, Combinatorial)


**Test case design techniques** are systematic methods for choosing a small, effective set of test inputs from a practically infinite input space. Instead of testing randomly or exhaustively, the tester uses the specification to derive cases that are likely to expose defects. This reference covers three complementary black-box (specification-based) techniques:

- **Equivalence Class Partitioning (ECP)** divides the input domain into groups that the system should treat identically, then tests one representative per group.
- **Boundary Value Analysis (BVA)** concentrates tests at the edges of those groups, where off-by-one and comparison-operator defects cluster.
- **Combinatorial testing** (pairwise and t-way) selects a small set of parameter combinations that covers all interactions up to a chosen strength, avoiding the explosion of the full Cartesian product.

In robotics and automation, inputs are often continuous (forces, velocities, angles, timestamps), configuration spaces are large (drive modes, sensor suites, payloads, terrains), and exhaustive testing on hardware or in simulation is too slow and expensive. These techniques provide principled test selection with measurable coverage criteria.

### Definitions and Terminology

- **Black-box testing**: designing tests from the specification of inputs and outputs, without relying on the internal code structure.
- **Input domain**: the set of all possible values an input (or combination of inputs) can take.
- **Equivalence class (EC)**: a subset of the input domain in which all members are expected to trigger the same behavior. If one member exposes a defect, the others are assumed to as well.
- **Valid / invalid equivalence class**: a class of inputs the specification accepts, or a class it must reject or handle as an error.
- **Representative value**: the single value chosen to stand for an equivalence class.
- **Boundary value**: a value at the edge of an equivalence class, such as the minimum, the maximum, or the values immediately next to them.
- **On-point / off-point**: a boundary value itself (on-point) and a value just outside the valid side (off-point). Terminology varies between sources.
- **Resolution ($\delta$)**: the smallest meaningful step of an input, determined by data type, sensor or actuator precision, or specification (for example, 0.01 N).
- **Parameter (factor)**: an independent input dimension in a combinatorial model, such as drive mode.
- **Value (level)**: one of the discrete options of a parameter, such as `Autonomous`.
- **Strength ($t$)**: the number of parameters whose full value combinations a combinatorial suite covers. $t=2$ is pairwise (all-pairs) testing.
- **Covering array** $CA(N;\,t,\,k,\,v)$: an $N \times k$ table in which, for every choice of $t$ columns, every combination of values appears in at least one row.
- **Orthogonal array** $OA(N,\,k,\,v,\,t)$: a covering array in which every $t$-way combination appears the same number of times (a stricter, balanced structure).
- **Test oracle**: the mechanism that decides whether an observed result is correct (an expected value, an invariant, or a property).
- **Failure masking**: a situation where one fault hides the effect of another, for example when two invalid inputs are combined in one test and only the first rejection is observed.

### Where the Techniques Fit

```mermaid
flowchart TD
    A["Specification: inputs, ranges, rules"] --> B{"What is being tested?"}
    B -->|"One input with an ordered domain"| C["Equivalence Classes + Boundary Values"]
    B -->|"Many independent parameters or configurations"| D["Combinatorial: pairwise or t-way"]
    B -->|"Business rules with conditions and actions"| E["Decision tables or cause-effect graphs"]
    B -->|"Behavior depends on history or mode"| F["State transition testing"]
    C --> G["Derive expected results with an oracle"]
    D --> G
    E --> G
    F --> G
    G --> H["Automate: parameterized tests"]
```

The techniques are most powerful in combination. A common workflow is to use ECP and BVA to choose meaningful *values* for each parameter, then use combinatorial testing to choose how those values are *combined*.

**Key Points**

- ECP reduces the number of values per input; combinatorial testing reduces the number of combinations across inputs.
- BVA adds depth at the places where defects are statistically most likely.
- All three depend on a clear specification. Ambiguity in the spec (for example, whether a limit is inclusive) is itself a defect to be resolved.

### Equivalence Class Partitioning

#### Principle

The input domain $D$ is partitioned into classes $C_1, C_2, \dots, C_m$ such that:

$$\bigcup_{i=1}^{m} C_i = D \qquad \text{and} \qquad C_i \cap C_j = \emptyset \ \ (i \neq j)$$

The central assumption is that all members of a class are processed equivalently. Testing one member per class then gives reasonable confidence about the whole class. This assumption is a hypothesis about the implementation and can be wrong, which is one reason BVA is added.

#### Derivation Process

```mermaid
flowchart TD
    A["1. List every input and its specified domain"] --> B["2. Identify distinct behaviors per input"]
    B --> C["3. Define valid and invalid classes"]
    C --> D["4. Assign a unique ID to each class"]
    D --> E["5. Pick one representative per class"]
    E --> F["6. Build tests: cover valid classes together, each invalid class alone"]
    F --> G["7. Define expected result for each test"]
    G --> H["8. Track EC coverage"]
```

#### Heuristics for Forming Classes

| Input condition | Typical valid classes | Typical invalid classes |
| --- | --- | --- |
| Continuous range $[a, b]$ | One class inside the range | One below $a$, one above $b$ |
| Discrete set of allowed values | One class per value (when each is handled differently) | One class for any value outside the set |
| Exactly $n$ items required | Exactly $n$ | Fewer than $n$, more than $n$ |
| Boolean | `True`, `False` | Non-boolean type (if the language permits) |
| Must-be-true condition (for example, "must be positive") | Condition holds | Condition fails |
| Data type or format | Correct type or format | Wrong type, null, malformed, NaN, infinity |
| Enumerated mode with different handling | Each mode | Unknown mode |

For floating-point inputs, always consider the special classes **NaN**, **positive infinity**, and **negative infinity**. They are common sources of unsafe behavior in control code, because comparisons involving NaN evaluate to false.

#### Worked Example: Gripper Force Command

**Specification**: a gripper accepts a grip force command as a real number in newtons. The valid range is 5.0 N to 50.0 N inclusive. Any value outside this range, NaN, or a non-numeric value must be rejected. Forces below 5.0 N risk dropping the object; forces above 50.0 N risk damaging the object or the gripper.

| ID | Class | Kind | Representative |
| --- | --- | --- | --- |
| EC1 | $5.0 \le F \le 50.0$ | Valid | 25.0 |
| EC2 | $F < 5.0$ | Invalid | 2.0 |
| EC3 | $F > 50.0$ | Invalid | 60.0 |
| EC4 | NaN | Invalid | `float("nan")` |
| EC5 | Non-numeric type (string, `None`, boolean) | Invalid | `"10"`, `None`, `True` |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 230" width="720" height="230" role="img" aria-label="Equivalence classes and boundary values for gripper force">
<rect width="720" height="230" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Equivalence Classes and Boundary Values: Grip Force (svg_diagram)</text>
<rect x="50" y="100" width="45" height="40" fill="#ffd9d9" stroke="#b42318" stroke-width="2" />
<rect x="95" y="100" width="405" height="40" fill="#d9f2dc" stroke="#1a7f37" stroke-width="2" />
<rect x="500" y="100" width="180" height="40" fill="#ffd9d9" stroke="#b42318" stroke-width="2" />
<text x="72" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">EC2</text>
<text x="298" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">EC1 valid: 5.0 to 50.0 N</text>
<text x="590" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">EC3 invalid: above 50.0 N</text>
<line x1="95" y1="92" x2="95" y2="148" stroke="#222222" stroke-width="2" />
<line x1="500" y1="92" x2="500" y2="148" stroke="#222222" stroke-width="2" />
<text x="95" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">4.99 | 5.00 | 5.01</text>
<text x="500" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">49.99 | 50.00 | 50.01</text>
<circle cx="68" cy="160" r="5" fill="#1f6feb" />
<circle cx="275" cy="160" r="5" fill="#1f6feb" />
<circle cx="590" cy="160" r="5" fill="#1f6feb" />
<text x="68" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">2.0</text>
<text x="275" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">25.0</text>
<text x="590" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">60.0</text>
<text x="360" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Grip force (N): blue dots are representatives, vertical lines are boundaries</text>
</svg>

#### Multiple Inputs: Weak vs. Strong Equivalence Testing

When a function has $k$ inputs and input $i$ has $c_i$ equivalence classes:

| Approach | Rule | Number of tests |
| --- | --- | --- |
| Weak (single-fault) | Each test covers one class per input; every class appears in at least one test | $\max_i c_i$ |
| Strong (multiple-fault) | Test every combination of classes across inputs | $\prod_{i=1}^{k} c_i$ |

Strong testing grows multiplicatively, which is the motivation for combinatorial testing later in this reference. For invalid classes, the standard practice is to **combine exactly one invalid class with valid classes for all other inputs**, so each failure can be attributed to a single cause.

#### Implementation Under Test

```python
# robot_core/gripper.py
import math

MIN_FORCE_N = 5.0
MAX_FORCE_N = 50.0


def validate_grip_force(force_n):
    """Return the force as a float if it lies in [MIN_FORCE_N, MAX_FORCE_N]."""
    if isinstance(force_n, bool) or not isinstance(force_n, (int, float)):
        raise TypeError(f"force must be a real number, got {type(force_n).__name__}")
    if math.isnan(force_n):
        raise ValueError("force must not be NaN")
    if not (MIN_FORCE_N <= force_n <= MAX_FORCE_N):
        raise ValueError(
            f"force {force_n} N outside [{MIN_FORCE_N}, {MAX_FORCE_N}]"
        )
    return float(force_n)
```

The explicit `bool` check is needed because in Python `bool` is a subclass of `int`, so `True` would otherwise be accepted as the number 1.

#### Equivalence Class Tests

```python
# tests/test_gripper_ecp.py
import pytest

from robot_core.gripper import validate_grip_force


def test_ec1_valid_mid_range():
    assert validate_grip_force(25.0) == 25.0


@pytest.mark.parametrize("force", [2.0, 60.0])
def test_ec2_ec3_out_of_range_rejected(force):
    with pytest.raises(ValueError):
        validate_grip_force(force)


def test_ec4_nan_rejected():
    with pytest.raises(ValueError):
        validate_grip_force(float("nan"))


@pytest.mark.parametrize("bad", ["10", None, True])
def test_ec5_non_numeric_rejected(bad):
    with pytest.raises(TypeError):
        validate_grip_force(bad)
```

**Key Points**

- Each invalid class gets its own test, so a failure identifies exactly which rule is broken.
- The valid class is covered by one test, not by dozens of near-identical ones.
- A class is only justified if the specification (or implementation) treats it differently. Splitting classes without a behavioral reason inflates the suite.

### Boundary Value Analysis

#### Principle

Defects concentrate at boundaries because of off-by-one mistakes, wrong comparison operators (`<` vs. `<=`), incorrect unit conversions, and ambiguous specifications. BVA picks values on and around each boundary of each equivalence class.

#### Variants

| Variant | Values chosen per boundary | Notes |
| --- | --- | --- |
| Two-value | The boundary value and the adjacent value on the other side of it | Compact; commonly used |
| Three-value | Just below, on, and just above the boundary | More thorough; catches operator mistakes on both sides |

For a boundary at $b$ with resolution $\delta$, three-value BVA uses $b-\delta,\ b,\ b+\delta$.

For $n$ independent variables, each with a minimum (`min`), a value just above it (`min+`), a nominal value (`nom`), a value just below the maximum (`max-`), and a maximum (`max`), the classical counts (following Jorgensen's formulation) are:

| Variant | Description | Number of tests |
| --- | --- | --- |
| Normal BVA | Vary one variable through its 5 values while others stay nominal | $4n + 1$ |
| Robust BVA | Adds `min-` and `max+` (just outside) | $6n + 1$ |
| Worst-case BVA | Cartesian product of the 5 values of every variable | $5^n$ |
| Robust worst-case BVA | Cartesian product of 7 values (including just-outside) | $7^n$ |

For $n = 2$ these give 9, 13, 25, and 49 tests respectively. The single-fault assumption behind the $4n+1$ and $6n+1$ forms (defects usually involve one variable at a time) is a heuristic, not a guarantee.

#### Applying BVA to the Gripper Example

With resolution $\delta = 0.01$ N and boundaries at 5.0 N and 50.0 N:

| Boundary | Below | On | Above | Expected |
| --- | --- | --- | --- | --- |
| Lower (5.0 N) | 4.99 (reject) | 5.00 (accept) | 5.01 (accept) | Inclusive lower limit |
| Upper (50.0 N) | 49.99 (accept) | 50.00 (accept) | 50.01 (reject) | Inclusive upper limit |

```python
# tests/test_gripper_bva.py
import pytest

from robot_core.gripper import validate_grip_force


@pytest.mark.parametrize("force", [5.0, 5.01, 49.99, 50.0])
def test_bva_accepts_values_on_and_inside_boundaries(force):
    assert validate_grip_force(force) == force


@pytest.mark.parametrize("force", [4.99, 50.01])
def test_bva_rejects_values_just_outside_boundaries(force):
    with pytest.raises(ValueError):
        validate_grip_force(force)
```

If the implementation mistakenly used `<` instead of `<=` for the lower limit, only the on-boundary case `5.0` would fail. Equivalence representatives such as 25.0 would never reveal this defect, which is exactly why BVA complements ECP.

**Output**

Illustrative output only; formatting, ordering, and timing vary by pytest version and machine.

```text
tests/test_gripper_ecp.py::test_ec1_valid_mid_range PASSED
tests/test_gripper_ecp.py::test_ec2_ec3_out_of_range_rejected[2.0] PASSED
tests/test_gripper_ecp.py::test_ec2_ec3_out_of_range_rejected[60.0] PASSED
tests/test_gripper_ecp.py::test_ec4_nan_rejected PASSED
tests/test_gripper_ecp.py::test_ec5_non_numeric_rejected[10] PASSED
tests/test_gripper_ecp.py::test_ec5_non_numeric_rejected[None] PASSED
tests/test_gripper_ecp.py::test_ec5_non_numeric_rejected[True] PASSED
tests/test_gripper_bva.py::test_bva_accepts_values_on_and_inside_boundaries[5.0] PASSED
tests/test_gripper_bva.py::test_bva_accepts_values_on_and_inside_boundaries[5.01] PASSED
tests/test_gripper_bva.py::test_bva_accepts_values_on_and_inside_boundaries[49.99] PASSED
tests/test_gripper_bva.py::test_bva_accepts_values_on_and_inside_boundaries[50.0] PASSED
tests/test_gripper_bva.py::test_bva_rejects_values_just_outside_boundaries[4.99] PASSED
tests/test_gripper_bva.py::test_bva_rejects_values_just_outside_boundaries[50.01] PASSED

============================ 13 passed in 0.03s ============================
```

#### Floating-Point and Resolution Considerations

- The "adjacent" value depends on the resolution. If the sensor or actuator quantizes to 0.1 N, then 4.99 N is not a meaningful input; use 4.9 N and 5.1 N instead.
- For raw floating-point comparisons, adjacent representable values can be obtained with `math.nextafter(x, direction)` (available in Python 3.9 and later). This is useful when no physical resolution is specified.
- Values computed through unit conversions or accumulated arithmetic may not land exactly on a boundary. Test the converted value, and use tolerance-based assertions for computed outputs.
- Always verify the specification states whether each limit is inclusive or exclusive. A BVA suite is only as precise as that statement.

#### Boundaries Specific to Robotics and Automation

| Domain | Boundary examples | What to test |
| --- | --- | --- |
| Angles | $-\pi$, $\pi$, 0, $2\pi$ (wraparound) | Normalization, shortest-rotation logic |
| Time and timeouts | Watchdog limit, command validity window | Just before, at, and just after the limit |
| Geofences and workspaces | Polygon edges, vertices, corners | Inside, on edge, on vertex, just outside |
| Buffers and queues | Capacity $N-1$, $N$, $N+1$ | Overflow and drop policy |
| Battery and thresholds | Low-battery trigger, hysteresis band | Behavior entering and leaving the band |
| Actuator limits | Joint limits, torque and velocity saturation | At the limit and just beyond |
| Rates | Message frequency at minimum and maximum | Too-slow and too-fast streams |

#### Worked Example: Angle Wraparound

Angle normalization is a classic boundary-rich function. The convention in this example is to wrap an angle to the half-open interval $(-\pi, \pi]$.

```python
# robot_core/angles.py
import math


def normalize_angle(theta):
    """Wrap an angle in radians to the interval (-pi, pi]."""
    wrapped = math.fmod(theta + math.pi, 2.0 * math.pi)
    if wrapped <= 0.0:
        wrapped += 2.0 * math.pi
    return wrapped - math.pi
```

```python
# tests/test_angles_bva.py
import math

import pytest

from robot_core.angles import normalize_angle

EPS = 1e-3


@pytest.mark.parametrize(
    "theta, expected",
    [
        (math.pi - EPS, math.pi - EPS),      # just inside upper boundary
        (math.pi, math.pi),                  # upper boundary is inclusive
        (math.pi + EPS, -math.pi + EPS),     # just past upper boundary wraps
        (-math.pi + EPS, -math.pi + EPS),    # just inside lower boundary
        (-math.pi, math.pi),                 # lower boundary is exclusive: maps to +pi
        (-math.pi - EPS, math.pi - EPS),     # just past lower boundary wraps
        (0.0, 0.0),                          # nominal value
        (2.0 * math.pi, 0.0),                # full-turn wraparound
    ],
)
def test_normalize_angle_boundaries(theta, expected):
    assert normalize_angle(theta) == pytest.approx(expected, abs=1e-9)
```

The case `-math.pi` documents a deliberate convention (the interval is half-open). BVA forces the team to state that convention explicitly, which prevents downstream disagreements between modules that assume $[-\pi, \pi]$ and modules that assume $(-\pi, \pi]$.

### Combining ECP and BVA

A typical derived suite for a single numeric range contains:

1. One representative from each valid class (interior value).
2. Boundary triples at each boundary (below, on, above).
3. One representative from each remaining invalid class (NaN, wrong type, extremes such as infinity).

| Technique | Contribution for the gripper input | Tests |
| --- | --- | --- |
| ECP | EC1 mid-range, EC2, EC3, NaN, three non-numeric types | 7 |
| BVA (three-value) | 4.99, 5.00, 5.01, 49.99, 50.00, 50.01 | 6 |
| Total |  | 13 |

Redundancy between the two sets is acceptable when it increases confidence, and it can be pruned if suite runtime matters.

### Combinatorial Testing

#### The Problem: Combinatorial Explosion

A mobile robot can be configured by many independent parameters. Testing every combination (the full factorial) grows as:

$$N_{full} = \prod_{i=1}^{k} v_i$$

where $k$ is the number of parameters and $v_i$ the number of values of parameter $i$. With 10 parameters of 3 values each, $3^{10} = 59{,}049$ combinations. Running that many simulations or hardware trials is infeasible.

#### Key Insight: Interaction Strength

Empirical studies on fault data, notably those from NIST researchers (Kuhn and colleagues), reported that most failures are triggered by the interaction of a small number of parameters, commonly between one and six, with the exact distribution varying by system. This suggests testing **all $t$-way interactions** rather than all full combinations.

| Strength $t$ | Name | Guarantee |
| --- | --- | --- |
| 1 | Each-choice | Every value of every parameter appears at least once |
| 2 | Pairwise (all-pairs) | Every pair of values from any two parameters appears at least once |
| 3 | 3-way | Every triple of values from any three parameters appears at least once |
| $t$ | $t$-way | Every $t$-tuple from any $t$ parameters appears at least once |
| $k$ | Exhaustive | Equivalent to the full factorial |

A $t$-way suite is a covering array. The number of $t$-way combinations that must be covered for $k$ parameters, each with $v$ values, is:

$$N_{combos} = \binom{k}{t} \, v^{t}$$

Each test row covers exactly $\binom{k}{t}$ of them, so a lower bound on the suite size is $N \ge v^{t}$. For parameters with different numbers of values, the lower bound for pairwise testing is the product of the two largest value counts. For fixed $v$ and $t$, the size of good covering arrays grows roughly logarithmically in $k$ [Inference: this is the known asymptotic behavior of covering arrays; actual sizes depend on the generator and parameter mix].

#### Worked Example: Robot Configuration Matrix

**Parameters** (4 parameters, 3 values each):

| Parameter | Values |
| --- | --- |
| Drive mode | Manual, Autonomous, Teleop |
| Sensor suite | Lidar, Camera, Fusion |
| Payload | Empty, Half, Full |
| Surface | Concrete, Carpet, Ramp |

- Full factorial: $3^4 = 81$ tests.
- Pairwise combinations to cover: $\binom{4}{2} \cdot 3^2 = 6 \cdot 9 = 54$.
- Each row covers $\binom{4}{2} = 6$ pairs, so the lower bound is $54 / 6 = 9$ tests.

The classical orthogonal array $L_9(3^4)$ (that is, $OA(9, 4, 3, 2)$) attains this bound and is therefore a minimum-size pairwise suite for this model:

| Test | Drive mode | Sensor suite | Payload | Surface |
| --- | --- | --- | --- | --- |
| 1 | Manual | Lidar | Empty | Concrete |
| 2 | Manual | Camera | Half | Carpet |
| 3 | Manual | Fusion | Full | Ramp |
| 4 | Autonomous | Lidar | Half | Ramp |
| 5 | Autonomous | Camera | Full | Concrete |
| 6 | Autonomous | Fusion | Empty | Carpet |
| 7 | Teleop | Lidar | Full | Carpet |
| 8 | Teleop | Camera | Empty | Ramp |
| 9 | Teleop | Fusion | Half | Concrete |

This reduces the suite from 81 to 9 tests (an 89% reduction) while guaranteeing that every pairing, such as `Fusion` with `Ramp` or `Full` payload with `Carpet`, is exercised at least once.

#### Verifying Pairwise Coverage

Coverage of any candidate suite can be checked mechanically.

```python
# tools/pairwise_check.py
from itertools import combinations, product

PARAMS = {
    "drive": ["Manual", "Autonomous", "Teleop"],
    "sensor": ["Lidar", "Camera", "Fusion"],
    "payload": ["Empty", "Half", "Full"],
    "surface": ["Concrete", "Carpet", "Ramp"],
}

ROWS = [
    ("Manual", "Lidar", "Empty", "Concrete"),
    ("Manual", "Camera", "Half", "Carpet"),
    ("Manual", "Fusion", "Full", "Ramp"),
    ("Autonomous", "Lidar", "Half", "Ramp"),
    ("Autonomous", "Camera", "Full", "Concrete"),
    ("Autonomous", "Fusion", "Empty", "Carpet"),
    ("Teleop", "Lidar", "Full", "Carpet"),
    ("Teleop", "Camera", "Empty", "Ramp"),
    ("Teleop", "Fusion", "Half", "Concrete"),
]


def uncovered_pairs(params, rows):
    names = list(params)
    total = 0
    missing = []
    for a, b in combinations(range(len(names)), 2):
        needed = set(product(params[names[a]], params[names[b]]))
        seen = {(row[a], row[b]) for row in rows}
        total += len(needed)
        for combo in sorted(needed - seen):
            missing.append(((names[a], names[b]), combo))
    return total, missing


if __name__ == "__main__":
    total, missing = uncovered_pairs(PARAMS, ROWS)
    print(f"pairs to cover: {total}, uncovered: {len(missing)}")
    for item in missing:
        print("missing:", item)
```

**Output**

```text
pairs to cover: 54, uncovered: 0
```

#### Running the Combinatorial Suite with pytest

```python
# tests/test_mission_matrix.py
import pytest

from tools.pairwise_check import ROWS

# `run_simulated_mission` is a hypothetical project helper that launches a
# simulation with the given configuration and returns a result object with
# `collision` and `goal_reached` attributes.
from sim_harness import run_simulated_mission


@pytest.mark.parametrize("drive, sensor, payload, surface", ROWS)
def test_mission_completes_safely(drive, sensor, payload, surface):
    result = run_simulated_mission(
        drive=drive, sensor=sensor, payload=payload, surface=surface, seed=1234
    )
    # Property-based oracle: invariants that must hold for every configuration.
    assert result.collision is False
    assert result.goal_reached is True
```

Combinatorial suites usually lack a per-row expected value, so the oracle is typically expressed as **invariants** (no collision, goal reached, no fault raised, speed within limit) that must hold for every configuration.

#### Generation Tools

| Tool | Notes |
| --- | --- |
| PICT (Microsoft) | Command-line generator; supports constraints, seeding, and higher-order combinations |
| NIST ACTS | Generator supporting t-way strengths up to 6 and constraints |
| `allpairspy` (Python) | Library for generating pairwise sets in code |
| Orthogonal array tables | Pre-computed balanced arrays such as $L_9$, $L_{16}$, $L_{27}$ |

Tool options and supported strengths change between versions, so confirm details against current documentation.

**PICT model with a constraint**

```text
Drive:   Manual, Autonomous, Teleop
Sensor:  Lidar, Camera, Fusion
Payload: Empty, Half, Full
Surface: Concrete, Carpet, Ramp

IF [Surface] = "Ramp" THEN [Payload] <> "Full";
```

```bash
# Pairwise (default order 2); use /o:3 for 3-way coverage
pict model.txt
pict model.txt /o:3
```

**Generating pairs in Python with `allpairspy`**

```python
from allpairspy import AllPairs

parameters = [
    ["Manual", "Autonomous", "Teleop"],
    ["Lidar", "Camera", "Fusion"],
    ["Empty", "Half", "Full"],
    ["Concrete", "Carpet", "Ramp"],
]

for index, row in enumerate(AllPairs(parameters), start=1):
    print(index, row)
```

The number and ordering of rows depend on the generator's algorithm. A greedy generator does not always reach the theoretical minimum, so counts from different tools can differ for the same model.

#### Constraints, Seeds, and Invalid Values

- **Constraints** exclude impossible or forbidden combinations (for example, a full payload on a ramp that violates a safety rule). Excluding combinations can make some pairs uncoverable, and the model should be reviewed when that happens.
- **Seeding** forces specific known-important or previously failing combinations into the suite, and generators then complete the coverage around them.
- **Invalid values** (for example, a corrupt sensor mode) must not be combined with each other. Test each invalid value in a row where all other parameters are valid, to avoid failure masking. Many tools support marking values as negative or invalid for this purpose.
- **Mixed strength** gives higher strength (for example, 3-way) to subsets of parameters known to interact strongly, and pairwise to the rest.

```mermaid
flowchart TD
    A["Identify parameters"] --> B["Apply ECP and BVA to choose values per parameter"]
    B --> C["Define constraints and invalid values"]
    C --> D["Choose strength t: pairwise, 3-way, or mixed"]
    D --> E["Generate covering array with a tool"]
    E --> F["Add seeds for known risky or past-failure combinations"]
    F --> G["Add single-invalid-value negative tests"]
    G --> H["Define oracle: invariants and expected outputs"]
    H --> I["Automate and verify coverage"]
```

#### Choosing the Strength

| Situation | Suggested strength |
| --- | --- |
| Fast smoke-level screening of configurations | $t = 2$ |
| Safety-relevant or historically interaction-prone subsystems | $t = 3$ or mixed strength |
| Very small models | Exhaustive may be cheaper than modeling |
| Failure analysis shows a 3-way fault slipped through pairwise | Raise strength for the involved parameters |

[Inference] Higher strength increases suite size sharply, so a common practice is to choose the lowest strength that the team's defect history supports, and raise it selectively.

### Comparison of the Techniques

| Aspect | Equivalence Classes | Boundary Values | Combinatorial |
| --- | --- | --- | --- |
| Question answered | Which *kinds* of input matter? | Which *edge* values matter? | Which *combinations* of parameters matter? |
| Reduces | Values per input | Values per class (focusing on edges) | Combinations across inputs |
| Typical defect found | Missing handling of a whole input category | Off-by-one, wrong comparison operator | Interaction faults between parameters |
| Input structure | Single or multiple inputs | Ordered or numeric domains | Several discrete parameters |
| Main limitation | Assumes uniform behavior within a class | Needs a defined ordering and resolution | Misses faults requiring more than $t$ interacting parameters |
| Needs an oracle per test | Yes, usually concrete expected results | Yes, usually concrete expected results | Often invariants or properties |

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| Classes based on guesses, not behavior | Wasted tests or missed behaviors | Derive classes from the specification and verify them against the implementation |
| Combining several invalid inputs in one test | Failure masking | One invalid class per test |
| Skipping NaN, infinity, and type errors for floats | Unsafe values slip through comparisons | Include special-value classes for every floating-point input |
| Ambiguous boundary inclusivity | Tests encode a guess | Resolve the specification before writing boundary tests |
| Ignoring resolution | Boundary values that cannot occur in practice | Derive $\delta$ from data type or sensor and actuator precision |
| Exact equality on floating-point outputs | False failures | Use tolerances such as `pytest.approx` |
| Treating pairwise as complete | Higher-order interaction faults escape | Use $t = 3$ for critical subsystems; seed known failure cases |
| Unconstrained combinatorial models | Impossible or unsafe combinations in the suite | Model constraints explicitly |
| Combinatorial tests with no oracle | Tests run but verify nothing | Define invariants and safety properties per run |
| Running unsafe combinations on real hardware | Physical damage or injury | Run risky configurations in simulation first; apply speed, force, and e-stop safeguards on hardware |
| Not updating the model | Suite drifts from the real configuration space | Review the parameter model whenever features or options change |
| Over-reliance on tools | Tool output used without understanding | Inspect generated rows and check coverage independently |

### Best Practices Summary

- Start from the specification and resolve every ambiguity (inclusive or exclusive limits, units, resolution) before writing tests.
- Partition each input into valid and invalid classes, assigning IDs so coverage can be tracked.
- Apply BVA to every boundary, using three-value boundaries when the cost is acceptable.
- Include special values for numeric inputs: NaN, infinity, zero, negative values, and wraparound points.
- Test each invalid class on its own, with all other inputs valid.
- Use combinatorial generation when parameters multiply, and choose values per parameter using ECP and BVA first.
- Model constraints and seed known-important combinations.
- Define oracles as invariants for configuration-matrix tests (no collision, within limits, no fault).
- Verify combinatorial coverage mechanically rather than trusting a tool blindly.
- Run the broad, low-cost combinations in simulation; reserve hardware for a prioritized subset with safety measures in place.
- Revisit the model after field failures, and raise the strength or add seeds where an interaction fault escaped.

**Conclusion**

Equivalence class partitioning, boundary value analysis, and combinatorial testing address three different dimensions of the test selection problem: which kinds of input to try, which edge values to try, and which combinations to try. Used together, they let robotics and automation teams cover wide input and configuration spaces with a small, justified set of tests, concentrating effort where defects are most likely. Their effectiveness depends on a precise specification, a clear oracle, and an honest awareness of their assumptions: uniform behavior within a class, and interaction faults involving no more than the chosen number of parameters.

**Related Topics**

- Decision table testing and cause-effect graphing
- State transition testing and finite state machine coverage
- Property-based testing and fuzzing for input generation
- Covering arrays, orthogonal arrays, and constraint handling in test generation
- Mutation testing to evaluate the strength of boundary tests
- Scenario-based testing and parameter sweeps in simulation
- Test oracles and metamorphic testing
- Code coverage criteria (statement, branch, MC/DC) as a complement to specification-based design
- Risk-based test prioritization