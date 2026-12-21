## Spreadsheet and Scripting Foundations


### Purpose and Scope

Facility location work rests on two practical tools:

- **Spreadsheets** for transparent, inspectable models that analysts and stakeholders can audit cell by cell.
- **Scripts** (here, Python) for repeatable, testable, large-scale computation.

This reference teaches both using one running problem, the **center-of-gravity (centroid) location model** and its Euclidean refinement, the Weber problem. Each tool is introduced from first principles. The two are then cross-checked against each other.

**Key Points**

- A spreadsheet is best for small models, visibility, and ad hoc what-if analysis. A script is best for scale, repetition, version control, and automated testing.
- Both tools implement the same mathematics, so results from one can validate the other.
- Reliable models separate **inputs**, **calculations**, and **outputs**, and validate data before computing.
- Spreadsheet formulas such as `SUMPRODUCT` and NumPy vectorized expressions are direct translations of the same weighted-sum formulas.
- Always cross-check at least one result between tools and against a hand calculation.

### Prerequisites

Each prerequisite is given with a short refresher.

**Weighted average and center of gravity.** For demand points $(x_i,y_i)$ with weights $w_i$, the center of gravity is

$$\bar x=\frac{\sum_i w_i x_i}{\sum_i w_i},\qquad \bar y=\frac{\sum_i w_i y_i}{\sum_i w_i}$$

In logistics, a typical weight is shipment volume times a per-unit-distance transport rate: $w_i=v_i\,r_i$.

**Euclidean distance.** The straight-line distance from a site $(s_x,s_y)$ to a demand point is $\sqrt{(x_i-s_x)^2+(y_i-s_y)^2}$.

**Weber objective.** The total transport cost of a site is $f(s)=\sum_i w_i\,d_i(s)$, where $d_i(s)$ is the Euclidean distance to demand point $i$. It has no closed-form minimizer, so it is solved iteratively.

**Weiszfeld iteration.** This is the standard fixed-point update for the Weber problem. It replaces the current site with a weighted centroid whose weights are $w_i/d_i$, so nearer customers pull harder:

$$s_{k+1}=\frac{\sum_i (w_i/d_i)\,a_i}{\sum_i (w_i/d_i)}$$

**Basic computing ideas.** A cell stores a value or formula. A variable stores a value under a name. A function maps inputs to an output. If these are unfamiliar, start with those three concepts before continuing.

### Running Example Dataset

Five customers, with coordinates on a planar kilometer grid. Cost is measured in abstract cost units (CU) per tonne-km.

| ID | X (km) | Y (km) | Volume (t) | Rate (CU per t-km) | Weight (volume × rate) |
| --- | --- | --- | --- | --- | --- |
| C1 | 10 | 20 | 120 | 0.50 | 60 |
| C2 | 40 | 10 | 80 | 0.50 | 40 |
| C3 | 30 | 60 | 200 | 0.60 | 120 |
| C4 | 70 | 50 | 150 | 0.60 | 90 |
| C5 | 80 | 15 | 50 | 0.40 | 20 |

Total weight is 330. A hand calculation gives the center of gravity:

$$\bar x=\frac{13700}{330}\approx 41.5152,\qquad \bar y=\frac{13600}{330}\approx 41.2121$$

### Part I: Spreadsheet Foundations

#### Cells, Ranges, and References

A **cell** is addressed by column letter and row number (`B2`). A **range** is a block of cells (`B2:B6`). A formula starts with `=`.

References behave differently when a formula is copied:

| Type | Example | Behavior when copied |
| --- | --- | --- |
| Relative | `B2` | Row and column shift with the new position |
| Absolute | `$K$5` | Never changes |
| Mixed | `$B2` or `B$2` | Only the unanchored part shifts |

Use absolute references for fixed parameters (such as the candidate site location) and relative references for row-by-row calculations.

**Named ranges and Tables.** A named range (such as `Weight` for `F2:F6`) makes formulas readable: `=SUMPRODUCT(Weight,Xkm)/SUM(Weight)`. An Excel Table (for example, named `Sites`) supports structured references such as `Sites[Weight]`, and the references grow automatically as rows are added.

#### Layout Principles

- **One row per demand point, one column per attribute.** Keep this "tidy" table free of merged cells and blank rows.
- **Separate regions** for inputs, parameters, calculations, and results, and label each.
- **Record units** in the headers (`X_km`, `Volume_t`).
- **No hardcoded numbers inside formulas.** Put constants such as Earth's radius in labeled cells.
- **Color convention** (optional but helpful): one color for inputs, another for formulas.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Workbook Layout (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Workbook Layout (svg_diagram)</text>
<rect x="20" y="50" width="250" height="110" fill="none" stroke="#4472c4" stroke-width="2" rx="6" />
<text x="30" y="72" font-size="12" font-weight="bold" font-family="sans-serif" fill="currentColor">Sheet Data: table A1:H6</text>
<text x="30" y="92" font-size="11" font-family="sans-serif" fill="currentColor">A:E inputs (ID, X, Y, Volume, Rate)</text>
<text x="30" y="108" font-size="11" font-family="sans-serif" fill="currentColor">F: Weight = Volume x Rate</text>
<text x="30" y="124" font-size="11" font-family="sans-serif" fill="currentColor">G: Distance to candidate site</text>
<text x="30" y="140" font-size="11" font-family="sans-serif" fill="currentColor">H: Cost = Weight x Distance</text>
<rect x="360" y="50" width="260" height="110" fill="none" stroke="#ed7d31" stroke-width="2" rx="6" />
<text x="370" y="72" font-size="12" font-weight="bold" font-family="sans-serif" fill="currentColor">Parameter block: Data J:K</text>
<text x="370" y="92" font-size="11" font-family="sans-serif" fill="currentColor">K2:K3 center of gravity</text>
<text x="370" y="108" font-size="11" font-family="sans-serif" fill="currentColor">K5:K6 candidate site (Solver cells)</text>
<text x="370" y="124" font-size="11" font-family="sans-serif" fill="currentColor">K8:K9 total cost, two ways</text>
<text x="370" y="140" font-size="11" font-family="sans-serif" fill="currentColor">K10 total weight (check)</text>
<rect x="20" y="200" width="250" height="80" fill="none" stroke="#2e9e5b" stroke-width="2" rx="6" />
<text x="30" y="222" font-size="12" font-weight="bold" font-family="sans-serif" fill="currentColor">Sheet Weiszfeld</text>
<text x="30" y="242" font-size="11" font-family="sans-serif" fill="currentColor">One row per iteration k: X, Y, Cost</text>
<text x="30" y="258" font-size="11" font-family="sans-serif" fill="currentColor">Each row is computed from the row above</text>
<rect x="360" y="200" width="260" height="80" fill="none" stroke="currentColor" stroke-width="2" rx="6" />
<text x="370" y="222" font-size="12" font-weight="bold" font-family="sans-serif" fill="currentColor">Chart: XY scatter</text>
<text x="370" y="242" font-size="11" font-family="sans-serif" fill="currentColor">Demand points, centroid, optimum</text>
<line x1="270" y1="105" x2="358" y2="105" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="145" y1="160" x2="145" y2="198" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="490" y1="160" x2="490" y2="198" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="270" y1="240" x2="358" y2="240" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="360" y1="150" x2="272" y2="212" stroke="currentColor" stroke-width="1.2" stroke-dasharray="4 3" marker-end="url(#arr)" />
</svg>

#### Core Functions for Location Work

| Function | Purpose | Example |
| --- | --- | --- |
| `SUM` | Total of a range | `=SUM(F2:F6)` |
| `SUMPRODUCT` | Sum of element-wise products; also evaluates array expressions natively | `=SUMPRODUCT(F2:F6,B2:B6)` |
| `SQRT`, `ABS`, `SQRT(SUMSQ(...))` | Distances and magnitudes | `=SQRT((B2-$K$5)^2+(C2-$K$6)^2)` |
| `MIN`, `MAX`, `INDEX`, `MATCH` | Find the best candidate and retrieve its row | `=INDEX(A2:A6,MATCH(MIN(H2:H6),H2:H6,0))` |
| `XLOOKUP` | Lookup by key (Microsoft 365 and recent versions; `INDEX`/`MATCH` works everywhere) | `=XLOOKUP("C3",A2:A6,F2:F6)` |
| `SUMIFS` | Conditional totals (such as volume per region) | `=SUMIFS(D2:D6,A2:A6,"C*")` |
| `IF`, `IFERROR` | Guards and flags | `=IF(D2<=0,"CHECK","ok")` |
| `RADIANS`, `SIN`, `COS`, `ASIN` | Great-circle distance | See the haversine section |

#### Center-of-Gravity Formulas

With weights in `F2:F6`, X in `B2:B6`, and Y in `C2:C6`:



```
Weight (row 2, fill down):   =D2*E2
Center of gravity X:         =SUMPRODUCT($F$2:$F$6,B2:B6)/SUM($F$2:$F$6)
Center of gravity Y:         =SUMPRODUCT($F$2:$F$6,C2:C6)/SUM($F$2:$F$6)
```

The Y formula is the X formula copied one column to the right. This works because `$F$2:$F$6` is anchored and `B2:B6` is relative.

#### Evaluating Total Cost

There are two equivalent ways. Use both, since agreement is a built-in check.

**Helper columns (transparent, easy to audit):**



```
Distance (G2, fill down):  =SQRT((B2-$K$5)^2+(C2-$K$6)^2)
Cost (H2, fill down):      =F2*G2
Total cost:                =SUM(H2:H6)
```

**One-cell array form (compact):**



```
=SUMPRODUCT(F2:F6,SQRT((B2:B6-K5)^2+(C2:C6-K6)^2))
```

`SUMPRODUCT` evaluates the array arithmetic inside it directly, so no special array-entry keystroke is needed.

#### Weiszfeld Iteration in a Sheet

On a second sheet, make one row per iteration. Row 2 holds the starting point (iteration 0), and rows 3 onward hold updates:



```
A2: 0                      B2: =Data!K2           C2: =Data!K3
A3: =A2+1
B3: =SUMPRODUCT(Data!$F$2:$F$6*Data!$B$2:$B$6/SQRT((Data!$B$2:$B$6-B2)^2+(Data!$C$2:$C$6-C2)^2+1E-12))
     /SUMPRODUCT(Data!$F$2:$F$6/SQRT((Data!$B$2:$B$6-B2)^2+(Data!$C$2:$C$6-C2)^2+1E-12))
C3: same as B3 with Data!$C$2:$C$6 in the numerator
D2: =SUMPRODUCT(Data!$F$2:$F$6,SQRT((Data!$B$2:$B$6-B2)^2+(Data!$C$2:$C$6-C2)^2))
```

(The formula for B3 is a single line in the sheet; it is wrapped here for readability.)

Fill rows 3 and 4 down for about 100 rows, and copy column D alongside. The small term `1E-12` inside the square root prevents division by zero if an iterate lands on a demand point, at the price of a negligible smoothing bias. A convergence flag helps:



```
E3: =IF(SQRT((B3-B2)^2+(C3-C2)^2)<0.000001,"converged","")
```

Avoid implementing iteration through circular references with "iterative calculation" switched on. It hides convergence problems and is hard to audit.

#### Optimizing with Solver

Spreadsheet Solver add-ins can minimize a cell by changing other cells.

1. Place candidate site coordinates in `K5:K6` as constants (not formulas), starting at the centroid.
2. Set the objective to the total-cost cell, minimize.
3. Set the variable cells to `K5:K6`, and select a nonlinear method (Excel calls it GRG Nonlinear).
4. Add constraints (for example, bounds on the site coordinates) if the site must lie within a region.
5. Solve, and compare the answer with the Weiszfeld sheet.

[Unverified] Menu names, the add-in activation path, and default option settings differ across Excel, LibreOffice, and Google Sheets versions. Solver's nonlinear method assumes a smooth objective. The Weber objective has kinks at demand points, so start from the centroid and confirm the answer against the Weiszfeld iteration.

#### Great-Circle Distance

For latitude/longitude data, planar Euclidean distance is wrong because degrees of longitude shrink toward the poles. The haversine formula gives the great-circle distance in kilometers (mean Earth radius 6371.0088 km, held in a labeled cell, say `$B$8`):



```
=2*$B$8*ASIN(SQRT(SIN(RADIANS(lat2-lat1)/2)^2+COS(RADIANS(lat1))*COS(RADIANS(lat2))*SIN(RADIANS(lon2-lon1)/2)^2))
```

For London (51.5074, -0.1278) and Paris (48.8566, 2.3522) this gives about 343.56 km.

#### Validation, Auditing, and Common Pitfalls

**Validation checks to build into the sheet:**

- Total weight equals the sum of independent totals (`=SUM(F2:F6)` versus the helper total).
- Counts: number of rows with weight greater than 0 equals the number of demand points.
- Data validation rules: coordinates numeric, volumes nonnegative, rates positive.
- The helper-column total and the one-cell total agree to within a small tolerance.

**Common pitfalls:**

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Numbers stored as text | Silently excluded from sums | Check with `=ISNUMBER(cell)`; convert on import |
| Mixed units (m vs km) | Distorted weights and distances | Put units in headers; convert at import |
| Hardcoded constants in formulas | Hidden assumptions | Use labeled parameter cells |
| Display rounding mistaken for stored value | Apparent mismatches | Compare unrounded values |
| Partially filled ranges | Formulas ignore new rows | Use Tables or named dynamic ranges |
| Volatile functions (`OFFSET`, `INDIRECT`) | Slow, hard-to-trace models | Prefer direct references |
| Locale differences | Decimal comma versus decimal point | Standardize CSV format |

Spreadsheets use binary double-precision floating point (about 15 to 16 significant decimal digits), and a worksheet has a finite row limit, so very large demand sets belong in a script.

### Part II: Scripting Foundations

#### Environment Setup

A minimal, reproducible Python environment uses an isolated virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate        # on Windows: .venv\Scripts\activate
pip install numpy pandas scipy matplotlib
pip freeze > requirements.txt
```

Commit `requirements.txt` with the code so another machine can recreate the same environment.

#### Language Essentials

```python
# Variables and basic types
volume = 120            # int
rate = 0.50             # float
name = "C1"             # str

# Collections
coords = [10, 20]                    # list
site = {"id": "C1", "x": 10, "y": 20}  # dict

# Functions
def weight(volume, rate):
    return volume * rate

# Loops and comprehensions
weights = [weight(v, r) for v, r in [(120, 0.5), (80, 0.5)]]

# f-strings for formatted output
print(f"Weight of {name}: {weight(volume, rate):.1f}")
```

Python indexes from zero (the first element is `x[0]`), while spreadsheets count from one.

#### Arrays and Vectorization

NumPy arrays hold numbers in a typed block and apply operations to the whole array at once (**vectorization**). **Broadcasting** automatically expands a smaller array to match a larger one.

```python
import numpy as np
X = np.array([[10, 20], [40, 10], [30, 60]], dtype=float)   # shape (3, 2)
p = np.array([36.8, 50.3])                                   # shape (2,)
d = np.linalg.norm(X - p, axis=1)                            # shape (3,)
```

Here `X - p` subtracts `p` from every row of `X`. `np.linalg.norm(..., axis=1)` computes one distance per row. A vectorized expression is the script equivalent of a `SUMPRODUCT` array expression, and it typically runs much faster than an explicit Python loop on large data.

#### Tabular Data with pandas

`pandas` provides the `DataFrame`, the scripting analogue of a worksheet table.

```python
import pandas as pd
df = pd.read_csv("sites.csv")                  # read a CSV into a table
df["weight"] = df["volume_t"] * df["rate"]     # new column, like filling a formula down
X = df[["x_km", "y_km"]].to_numpy()            # convert columns to a NumPy array
w = df["weight"].to_numpy()
```

The input file for the running example (`sites.csv`):



```
id,x_km,y_km,volume_t,rate
C1,10,20,120,0.50
C2,40,10,80,0.50
C3,30,60,200,0.60
C4,70,50,150,0.60
C5,80,15,50,0.40
```

Save CSV files as UTF-8, use a period as the decimal separator, and check that identifiers with leading zeros are read as text.

#### Reusable Functions

```python
def center_of_gravity(X, w):
    return (w[:, None] * X).sum(axis=0) / w.sum()

def total_cost(p, X, w):
    return float(np.sum(w * np.linalg.norm(X - p, axis=1)))

def weiszfeld(X, w, p0=None, tol=1e-9, max_iter=1000, eps=1e-12):
    p = center_of_gravity(X, w) if p0 is None else np.asarray(p0, float)
    history = [p.copy()]
    for k in range(1, max_iter + 1):
        d = np.maximum(np.linalg.norm(X - p, axis=1), eps)  # guard against zero distance
        c = w / d
        p_new = (c[:, None] * X).sum(axis=0) / c.sum()
        history.append(p_new.copy())
        if np.linalg.norm(p_new - p) < tol:
            return p_new, k, np.array(history)
        p = p_new
    return p, max_iter, np.array(history)
```

Notice that `center_of_gravity` is the vectorized form of the `SUMPRODUCT` ratio. The `weiszfeld` loop body is the vectorized form of the sheet formula in column B.

#### Verification and Testing

Small automated tests protect against regressions:

```python
def test_center_of_gravity_midpoint():
    X = np.array([[0.0, 0.0], [10.0, 0.0]])
    w = np.array([1.0, 1.0])
    assert np.allclose(center_of_gravity(X, w), [5.0, 0.0])

def test_weiszfeld_not_worse_than_centroid():
    X = np.array([[0.0, 0.0], [10.0, 0.0], [5.0, 8.0]])
    w = np.array([1.0, 2.0, 3.0])
    p, _, _ = weiszfeld(X, w)
    assert total_cost(p, X, w) <= total_cost(center_of_gravity(X, w), X, w) + 1e-9
```

Use `np.allclose` or `np.isclose` for floating-point comparisons, never `==`. Also validate inputs (numeric types, no missing values, positive weights) before computing.

#### Plotting

```python
import matplotlib.pyplot as plt
fig, ax = plt.subplots()
ax.scatter(X[:, 0], X[:, 1], s=w, label="Demand (size = weight)")
ax.plot(history[:, 0], history[:, 1], "-o", markersize=3, label="Weiszfeld path")
ax.scatter(*cog, marker="s", label="Center of gravity")
ax.scatter(*p, marker="*", s=150, label="Weber optimum")
ax.set_xlabel("X (km)"); ax.set_ylabel("Y (km)"); ax.legend()
fig.savefig("location.png", dpi=150)
```

#### Reproducibility

- Pin package versions (`requirements.txt`) and record the Python version.
- Seed random generators (`np.random.default_rng(42)`) for any simulation.
- Keep raw data read-only. Write cleaned data and results to separate files.
- Track scripts and data schemas in version control.

### Spreadsheet versus Script

| Concept | Spreadsheet | Python |
| --- | --- | --- |
| Data table | Excel Table or range | `DataFrame` |
| Column formula (fill down) | `=D2*E2` | `df["w"] = df["v"] * df["r"]` |
| Weighted sum | `SUMPRODUCT(w, x)` | `np.sum(w * x)` or `w @ x` |
| Distance array | `SQRT((B2:B6-K5)^2+...)` | `np.linalg.norm(X - p, axis=1)` |
| Iteration | One row per step | `for` loop with a history array |
| Minimize a cell | Solver | `scipy.optimize.minimize` |
| Input validation | Data Validation rules | Assertions, `df.isna()`, schema checks |
| Scale | Bounded by worksheet limits and recalculation time | Bounded by memory |
| Audit trail | Visible formulas | Code review and tests |

### Workflow

```mermaid
flowchart LR
    A["Raw data: CSV or export"] --> B["Clean and validate"]
    B --> C["Compute weights"]
    C --> D["Center of gravity"]
    D --> E["Refine: Weiszfeld or Solver"]
    E --> F["Cross-check sheet vs script"]
    F --> G["Chart and report"]
    F -- "mismatch" --> B
```

### Worked Example

The script combines everything above for the running dataset.

**Example**

```python
import numpy as np
import pandas as pd
from scipy.optimize import minimize

df = pd.read_csv("sites.csv")
df["weight"] = df["volume_t"] * df["rate"]
X = df[["x_km", "y_km"]].to_numpy()
w = df["weight"].to_numpy()

def center_of_gravity(X, w):
    return (w[:, None] * X).sum(axis=0) / w.sum()

def total_cost(p, X, w):
    return float(np.sum(w * np.linalg.norm(X - p, axis=1)))

def weiszfeld(X, w, p0=None, tol=1e-9, max_iter=1000, eps=1e-12):
    p = center_of_gravity(X, w) if p0 is None else np.asarray(p0, float)
    history = [p.copy()]
    for k in range(1, max_iter + 1):
        d = np.maximum(np.linalg.norm(X - p, axis=1), eps)
        c = w / d
        p_new = (c[:, None] * X).sum(axis=0) / c.sum()
        history.append(p_new.copy())
        if np.linalg.norm(p_new - p) < tol:
            return p_new, k, np.array(history)
        p = p_new
    return p, max_iter, np.array(history)

cog = center_of_gravity(X, w)
p, iters, history = weiszfeld(X, w)
res = minimize(total_cost, cog, args=(X, w), method="Nelder-Mead",
               options={"xatol": 1e-8, "fatol": 1e-10})

print(df)
print(f"Total weight:      {w.sum():.1f}")
print(f"Center of gravity: ({cog[0]:.4f}, {cog[1]:.4f})  cost = {total_cost(cog, X, w):.2f}")
print(f"Weiszfeld:         ({p[0]:.4f}, {p[1]:.4f})  cost = {total_cost(p, X, w):.2f}  iterations = {iters}")
print(f"Nelder-Mead:       ({res.x[0]:.4f}, {res.x[1]:.4f})  cost = {res.fun:.2f}")
assert np.allclose(p, res.x, atol=1e-4)   # two independent methods agree
```

**Output**



```
   id  x_km  y_km  volume_t  rate  weight
0  C1    10    20       120   0.5    60.0
1  C2    40    10        80   0.5    40.0
2  C3    30    60       200   0.6   120.0
3  C4    70    50       150   0.6    90.0
4  C5    80    15        50   0.4    20.0
Total weight:      330.0
Center of gravity: (41.5152, 41.2121)  cost = 9787.74
Weiszfeld:         (36.8050, 50.2932)  cost = 9569.59  iterations = 86
Nelder-Mead:       (36.8050, 50.2932)  cost = 9569.59
```

Iteration counts and trailing digits may vary with library versions, tolerances, and platform.

**Spreadsheet cross-check.** The spreadsheet formulas in this reference were recalculated in a spreadsheet engine (LibreOffice) and compared with the script:

| Quantity | Spreadsheet | Script |
| --- | --- | --- |
| Total weight | 330 | 330.0 |
| Center of gravity (X, Y) | (41.51515, 41.21212) | (41.51515, 41.21212) |
| Cost at center of gravity | 9787.74 | 9787.74 |
| Weiszfeld sheet after 86 iterations (X, Y) | (36.80504, 50.29324) | (36.80504, 50.29324) |
| Optimal cost | 9569.5871 | 9569.5871 |
| Haversine London to Paris (km) | 343.5565 | 343.5565 |

The Weber optimum lowers total cost by about 2.2 percent compared with the center of gravity, and it moves the site north and west, toward the heaviest customer, C3.

**Scale illustration.** The same `weiszfeld` function handles data far beyond a typical worksheet:

```python
rng = np.random.default_rng(42)
Xb = rng.uniform(0, 100, (100_000, 2))
wb = rng.uniform(1, 10, 100_000)
pb, kb, _ = weiszfeld(Xb, wb)
print(f"converged in {kb} iterations at ({pb[0]:.2f}, {pb[1]:.2f})")
```



```
converged in 26 iterations at (49.94, 50.08)
```

This output came from one run, and results may vary with library versions. It is consistent with the intuition that uniformly scattered demand has its optimum near the middle of the region.

**Conclusion**

Spreadsheets and scripts express the same weighted-sum mathematics in different forms. A spreadsheet makes every intermediate number visible and is the right tool for small models and stakeholder review. A script scales, repeats, and tests. A disciplined workflow validates the data, computes the center of gravity, refines it with the Weiszfeld iteration or an optimizer, and cross-checks across tools before reporting.

### Checkpoints

1. **Which anchored reference keeps the weights fixed when you copy the center-of-gravity formula one column to the right?**

   `$F$2:$F$6`. The weight range must not shift, while the coordinate range (`B2:B6`) is relative and moves to `C2:C6`.
2. **Why is the Weiszfeld formula placed one row per iteration, with each row referring to the row above?**

   Each iterate depends only on the previous iterate, so the formula in row $k+1$ refers to row $k$. This avoids circular references.
3. **What does `X - p` compute when `X` has shape (n, 2) and `p` has shape (2,)?**

   Broadcasting subtracts `p` from every row of `X`, giving an (n, 2) array of coordinate differences.
4. **Why compare a spreadsheet result against a script result?**

   Independent implementations rarely make the same mistake. Agreement strongly suggests that both the formulas and the code are right, and disagreement points to a data or logic error.

**Related Topics**

- Weber problem solution methods and Weiszfeld convergence behavior
- Excel Solver and SciPy optimizer configuration in detail
- Data cleaning and geocoding for demand points
- Coordinate projection and distance metrics (haversine, rectilinear, road-network)
- Scenario and sensitivity analysis with data tables and parameter sweeps
- Unit testing and continuous integration for analytical models
- Jupyter notebooks and reporting dashboards for location studies