## Setup Reduction and SMED

### Definition and Origin

**Key Points**

- SMED (Single-Minute Exchange of Die) is a methodology for reducing changeover/setup time to single-digit minutes (under 10 minutes), developed by Shigeo Shingo at Toyota in the 1950s–1970s.
- Setup reduction directly increases effective capacity at constrained (bottleneck) work centers without capital investment, and reduces the economic incentive for large batch sizes.
- Reduced setup time enables smaller lot sizes, which lowers WIP inventory and shortens manufacturing lead time — a direct lever in MRP lot-sizing policy decisions.

### The Core Problem SMED Solves

Traditional batch-and-queue manufacturing uses large lot sizes to amortize long setup times across more units, since the Economic Order Quantity (EOQ) formula inherently trades off setup cost against holding cost:

$$EOQ = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is setup cost per changeover, and $H$ is annual holding cost per unit. As $S$ decreases through SMED, the optimal batch size $EOQ$ decreases proportionally to $\sqrt{S}$, allowing smaller, more frequent runs — directly supporting pull-based and JIT scheduling within an ERP/MRP environment.

### The Three-Stage SMED Methodology

#### Stage 1: Separate Internal and External Setup

- **Internal setup (IED)**: Operations that can only be performed while the machine is stopped (e.g., removing a die).
- **External setup (OED)**: Operations that can be performed while the machine is still running the previous job (e.g., staging tools, pre-heating a mold, retrieving the next die from storage).
- [Inference] Simply separating these — with no other change — is commonly reported to reduce setup time by 30–50%, since analysis of real changeovers frequently reveals that tasks performed as internal work could have safely been done externally.

#### Stage 2: Convert Internal Setup to External Setup

Redesign the process so operations previously requiring machine stoppage can be done externally:

- Pre-assemble fixtures or tooling into standardized holders before the machine stops.
- Pre-heat dies/molds to operating temperature externally.
- Use standardized fixture heights/interfaces so no on-machine adjustment is needed.

#### Stage 3: Streamline All Remaining Setup Operations

Reduce the time of both remaining internal and external elements:

- Eliminate adjustment entirely through standardized settings (e.g., fixed stops, numbered/color-coded positions) rather than trial-and-error calibration.
- Replace bolts/screws with quick-release clamps, cam-locks, or one-turn fasteners (bolts are frequently cited as the single largest source of adjustment delay in changeover studies).
- Enable parallel operations — two technicians working simultaneously on opposite sides of the machine.
- Use functional standardization (standardize only the dimensions that must interface with the fixture) rather than full standardization (which is costlier and often unnecessary).

```mermaid
flowchart TD
    A[Traditional Setup - All Internal] --> B[Stage 1: Separate Internal vs External]
    B --> C[Stage 2: Convert Internal to External]
    C --> D[Stage 3: Streamline Remaining Operations]
    D --> E[Single-Minute Changeover Achieved]
```

### Implementation Procedure

1. **Observe and document** the current changeover using video recording and a detailed time-and-motion study; record every micro-step with elapsed time.
2. **Classify** each step as internal or external using the Stage 1 framework.
3. **Relocate** external-eligible steps to occur before machine stoppage or after restart.
4. **Redesign** fixtures, tooling, and fasteners to reduce remaining internal time (Stage 3).
5. **Standardize** the new procedure with a written/visual work instruction (often a single-page setup checklist or photo-based standard work).
6. **Retrain and time-trial** the new procedure; iterate.

### Quantitative Example

**Example**

A stamping press changeover initially takes 90 minutes, fully performed with the machine stopped.

| Step | Original Time (min) | Classification | Action |
| --- | --- | --- | --- |
| Retrieve new die from storage | 12 | External | Move before shutdown |
| Remove old die, mount new die | 25 | Internal | Retain, reduce via quick-clamps |
| Adjust die height/alignment | 20 | Internal | Eliminate via fixed locating pins |
| Retrieve and stage new tooling | 8 | External | Move before shutdown |
| Test run and fine-tune | 15 | Internal | Reduce via standardized settings |
| Cleanup of old die area | 10 | External | Move after restart |

After applying SMED: External steps (12 + 8 + 10 = 30 min) are moved outside the stoppage window. Internal steps are reduced through quick-clamps (25 → 8 min) and fixed locating pins eliminating adjustment (20 → 3 min), with test-run time cut via standardized settings (15 → 5 min).

$$\text{New Internal Time} = 8 + 3 + 5 = 16 \text{ minutes (down from 90)}$$

This represents an 82% reduction in machine downtime per changeover.

### Impact on Capacity and MRP Parameters

- **Effective capacity gain**: Reduced setup time directly increases the available production hours at a work center within the CRP capacity calculation, potentially converting a bottleneck into a non-bottleneck (see Bottleneck Identification and Management).
- **Lot-sizing rule updates**: ERP lot-sizing parameters (Fixed Order Quantity, Period Order Quantity, or Lot-for-Lot) should be revisited after SMED implementation, since the setup cost input to EOQ-based rules has changed.
- **Master data maintenance**: Standard setup times stored in the routing/work-center master data must be updated after SMED implementation, or CRP and finite scheduling will continue to plan against stale, inflated setup durations.

### Common Pitfalls

- Treating SMED as a one-time event rather than a continuous improvement cycle (kaizen); setup times tend to creep back up without standardized work discipline.
- Focusing only on the machine operator's actions while ignoring material handling, quality-check, and administrative (paperwork/system transaction) delays that also occur during changeover.
- Over-investing in full standardization of fixtures/parts across all products when functional standardization of only the interface points achieves most of the benefit at lower cost.

### Related Topics

- Bottleneck Identification and Management
- Economic Order Quantity (EOQ) and Lot-Sizing Policies
- Just-in-Time (JIT) and Pull-Based Scheduling
- Overall Equipment Effectiveness (OEE) Measurement
- Total Productive Maintenance (TPM)
- Kaizen and Continuous Improvement Methodologies
- Standardized Work Instructions in ERP Shop-Floor Control