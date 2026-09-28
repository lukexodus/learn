## Estimating Labor, Overhead, and Facility Costs


### Overview

Labor, overhead, and facility costs typically represent the largest and most persistent components of a Total Cost of Ownership (TCO) model, particularly for the "make" (build/insource) side of a Make-or-Buy comparison, where these costs are borne directly rather than bundled into a vendor's price. Unlike direct acquisition costs (hardware, software licenses), these categories require deliberate cost-accounting methodology to estimate accurately, because they are frequently under-allocated, hidden in general ledger accounts that span multiple cost objects, or entirely absent from budget line items that only capture out-of-pocket cash spend.

**Key Points**

- Labor cost must be estimated using a fully loaded rate, not base salary alone.
- Overhead cost is allocated indirect cost, requiring an explicit allocation methodology (activity-based costing or simplified overhead multipliers).
- Facility cost includes both direct occupancy cost and shared infrastructure cost, which must be apportioned to the specific asset or system under evaluation.
- Underestimating these three categories is one of the most common causes of TCO models that understate the true cost of the "make" option relative to "buy."

### Estimating Labor Cost

#### Fully Loaded Labor Rate

Base salary alone systematically understates true labor cost. The fully loaded rate incorporates all employer costs associated with employing a person, not just cash wages.

$$R_{loaded} = \frac{S_{base} + B_{benefits} + T_{payroll\ tax} + O_{overhead\ allocation}}{H_{productive\ hours}}$$

Where:

- $S_{base}$ = annual base salary
- $B_{benefits}$ = annual cost of benefits (health insurance, retirement match, paid leave)
- $T_{payroll\ tax}$ = employer-side payroll taxes and statutory contributions
- $O_{overhead\ allocation}$ = allocated share of indirect overhead (see Overhead section below)
- $H_{productive\ hours}$ = actual annual productive hours, not nominal hours (i.e., 2,080 nominal hours minus holidays, PTO, training, and average non-billable time)

[Inference] As a general industry rule of thumb, total loaded cost commonly runs 1.25×–1.5× base salary before overhead allocation is even included, though this ratio varies significantly by jurisdiction, benefits structure, and employment classification, and should be validated against the organization's own HR/finance figures rather than assumed.

#### Components of Labor Cost

| Component | Description | Typical Data Source |
| --- | --- | --- |
| Base salary/wages | Direct cash compensation | HR/payroll system |
| Employer payroll taxes | Social security, unemployment insurance, statutory contributions | Payroll/finance system |
| Benefits | Health insurance, retirement matching, life/disability insurance | HR/benefits administration |
| Paid leave | Vacation, sick leave, holidays (reduces productive hours, not cash cost directly) | HR system |
| Training and development | Onboarding, certification, ongoing skills training | L&D budget |
| Recruiting/turnover cost | Amortized cost of hiring and replacing staff | HR/recruiting records |

#### Estimating Labor Hours

Labor hours consumed by a system or process are typically derived from time studies, activity sampling, or interview/survey data (each a distinct data-collection technique). A concise refresher: time studies measure precise task duration through direct or logged observation, while activity sampling estimates the proportional allocation of time across activity categories via randomized instantaneous observations.

**Example**

Estimating annual labor cost for an internally administered system requiring 0.4 FTE of ongoing support:

| Input | Value |
| --- | --- |
| Base salary (admin) | $75,000 |
| Benefits (28% of base) | $21,000 |
| Payroll tax (8% of base) | $6,000 |
| Overhead allocation (see below) | $18,000 |
| **Total loaded annual cost (1.0 FTE)** | **$120,000** |
| FTE allocation to this system | 0.4 |
| **Annual labor cost attributed** | **$48,000** |

### Estimating Overhead Cost

#### Definition

Overhead is indirect cost that cannot be traced directly to a single product, project, or system, but must be allocated across the cost objects that consume it — management salaries, HR and finance department costs, IT infrastructure shared across multiple systems, general liability insurance, and corporate administrative functions.

#### Allocation Methodologies

**1. Simplified overhead multiplier (rate-based allocation)**

A single blended overhead rate is applied as a percentage of direct labor cost. Commonly used when precision is not critical or activity-based data is unavailable.

$$C_{overhead} = C_{direct\ labor} \times M_{overhead}$$

Where $M_{overhead}$ is an organization-wide or departmental overhead multiplier (e.g., 0.35–0.60 of direct labor cost). [Unverified] The specific multiplier is highly organization-dependent and should be obtained from the finance/cost-accounting function rather than assumed generically.

**2. Activity-Based Costing (ABC)**

Overhead is allocated based on actual consumption of cost drivers (e.g., square footage occupied, number of IT tickets generated, headcount supported) rather than a flat percentage of labor. This produces more accurate allocation but requires more granular data collection.

$$C_{overhead,\ ABC} = \sum_{i=1}^{n} \left( \text{Cost Driver Rate}_i \times \text{Consumption}_i \right)$$

**Example**: If facilities overhead is allocated at $12/square foot/year and a project team occupies 400 sq ft, the ABC-allocated facilities overhead is $4,800/year — a direct input to the facility cost category described below, cross-referenced here as one of the ABC cost drivers.

#### Overhead Categories Commonly Relevant to TCO

- IT infrastructure and helpdesk support (shared services)
- HR, finance, legal, and procurement department costs
- Corporate insurance and compliance functions
- Executive/management overhead
- Software licensing for common enterprise tools (email, collaboration platforms) not specific to the system under evaluation

### Estimating Facility Cost

#### Direct Occupancy Cost

Costs directly attributable to physical space used by staff or equipment associated with the system or process under evaluation.

| Cost element | Description |
| --- | --- |
| Rent/lease or amortized real-estate cost | Cost per square foot × space occupied |
| Utilities | Electricity, heating/cooling, water |
| Physical security | Badge systems, security staff, monitoring |
| Facilities maintenance | Janitorial, repairs, groundskeeping |
| Data center/server room space | Specialized environmental controls, power redundancy, cooling — often a materially larger per-square-foot cost than office space |

#### Apportionment to the System Under Evaluation

Facility cost is rarely tracked at the level of an individual system; it must be apportioned using a reasonable allocation basis:

$$C_{facility,\ allocated} = C_{facility,\ total} \times \frac{\text{Space or Resource Consumed by System}}{\text{Total Space or Resource in Facility}}$$

Common allocation bases include square footage occupied, headcount supported, or (for data center space) rack units or power draw (kW) consumed.

**Example**

A server room hosting an internally built application consumes 2 of 40 total rack units in a data center with an annual operating cost of $300,000 (power, cooling, physical security, maintenance):

$$C_{facility,\ allocated} = 300{,}000 \times \frac{2}{40} = \$15{,}000/\text{year}$$

This figure is added to the "make" scenario's TCO as a facility line item that a cloud-hosted "buy" alternative would not incur directly (though it may appear implicitly in the vendor's subscription price).

### Consolidated Estimation Workflow

```mermaid
flowchart TD
    A[Collect base compensation data from HR/payroll] --> B[Add benefits, payroll tax to compute loaded rate]
    B --> C[Estimate labor hours via time study, activity sampling, or interviews]
    C --> D[Compute direct labor cost = loaded rate x hours]
    D --> E[Determine overhead allocation method: flat multiplier or ABC]
    E --> F[Apply overhead allocation to direct labor cost]
    G[Determine facility cost pool and allocation basis] --> H[Apportion facility cost to system under evaluation]
    F --> I[Sum: Direct Labor + Overhead + Facility]
    H --> I
    I --> J[Labor/Overhead/Facility total feeds into TCO cost model]
```

### Diagram: Cost Layer Composition

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="sans-serif">
<text x="320" y="28" font-size="16" font-weight="bold" text-anchor="middle">Labor, Overhead, and Facility Cost Layers (svg_diagram)</text>

<rect x="120" y="260" width="400" height="50" fill="#a8d5ba" stroke="#333" />
<text x="320" y="290" font-size="14" text-anchor="middle">Base Salary / Wages</text>

<rect x="120" y="205" width="400" height="50" fill="#8fc1e3" stroke="#333" />
<text x="320" y="235" font-size="14" text-anchor="middle">Benefits + Payroll Taxes</text>

<rect x="120" y="150" width="400" height="50" fill="#f4c86b" stroke="#333" />
<text x="320" y="180" font-size="14" text-anchor="middle">Overhead Allocation (Flat % or ABC)</text>

<rect x="120" y="95" width="400" height="50" fill="#e39ea0" stroke="#333" />
<text x="320" y="125" font-size="14" text-anchor="middle">Facility Cost Allocation</text>

<rect x="120" y="40" width="400" height="45" fill="#c3a6d9" stroke="#333" />
<text x="320" y="68" font-size="14" font-weight="bold" text-anchor="middle">= Fully Loaded System Cost</text>

<line x1="320" y1="260" x2="320" y2="85" stroke="#555" stroke-width="1.5" stroke-dasharray="4,3" />
<polygon points="315,90 325,90 320,80" fill="#555" />

<text x="320" y="340" font-size="12" text-anchor="middle" fill="#555">Each layer stacks additively into the TCO labor/overhead/facility cost line</text>

</svg>

### Common Pitfalls

- Using base salary alone as the labor cost input, which [Inference] can understate true labor cost by a substantial margin once benefits, payroll tax, and overhead are included.
- Applying a flat overhead multiplier uniformly across dissimilar cost objects (e.g., applying an office-based overhead rate to data-center-hosted infrastructure) without adjusting for the actual cost driver.
- Failing to allocate facility cost at all for internally hosted systems, producing an artificially favorable "make" TCO relative to a "buy" alternative whose facility costs are bundled into the vendor price.
- Double-counting overhead by including both a flat overhead multiplier and itemized shared-service costs (e.g., separately adding IT helpdesk cost that is already embedded in the overhead rate).
- Using nominal annual hours (e.g., 2,080) rather than productive hours when computing the loaded hourly rate, which understates the true per-hour cost.
- Omitting recruiting, onboarding, and turnover cost from the labor cost estimate for roles with high attrition.

**Next Steps / Related Topics**

- Interviews, Surveys, and Workshops
- Time Studies and Activity Sampling
- Activity-Based Costing (ABC) Methodology
- Cost Breakdown Structure (CBS) Development
- Building the Baseline (Status-Quo) Cost Model
- Data Center and Cloud Infrastructure Cost Comparison
- Contingency and Risk Loading in TCO Models