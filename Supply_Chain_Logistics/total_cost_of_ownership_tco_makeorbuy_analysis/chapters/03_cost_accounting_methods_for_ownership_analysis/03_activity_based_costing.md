## Activity Based Costing

### Overview

Activity-Based Costing (ABC) is the refinement of overhead allocation, first flagged in Item "Overhead, Cost Pools, and Allocation Bases," that assigns indirect costs to cost objects based on the specific activities that consume resources, rather than broad volume-based allocation bases. ABC directly applies the activity-based cost driver category introduced in Item "Cost Drivers and Cost Objects," formalizing it into a complete costing methodology.

### Definition

**Activity-Based Costing (ABC)**: A costing methodology that assigns overhead and indirect costs to cost objects based on the actual activities that drive resource consumption, using multiple activity-specific cost pools and drivers rather than a single volume-based allocation base (e.g., direct labor hours or headcount).

### Core Premise

Traditional single-base allocation (Item "Overhead, Cost Pools, and Allocation Bases") assumes overhead consumption correlates with one volume measure across all cost objects. ABC rejects this assumption, recognizing that different cost objects consume different overhead-generating activities in different proportions — a cost object requiring frequent configuration changes but low transaction volume, for example, would be under-allocated overhead cost by a purely volume-based method and over-allocated by ABC's activity-specific treatment, or vice versa depending on which activities actually dominate its resource consumption.

### ABC Implementation Steps

1. **Identify activities** that consume organizational resources (e.g., "process a support ticket," "deploy a system update," "onboard a new user")
2. **Assign costs to activity cost pools** based on resources consumed by each activity (staff time, tools, systems used for that activity)
3. **Select an activity cost driver** for each activity pool — the measurable factor that best explains variation in that activity's cost
4. **Calculate an activity rate** for each pool
5. **Assign costs to cost objects** based on each object's actual consumption of each activity

$$\text{Activity Rate} = \frac{\text{Total Cost of Activity Pool}}{\text{Total Activity Driver Volume}}$$



$$\text{Cost Assigned to Object}_i = \sum_{\text{activities}} (\text{Activity Rate} \times \text{Driver Units Consumed by Object}_i)$$

### ABC vs. Traditional Allocation: Structural Comparison

| Dimension | Traditional (Volume-Based) Allocation | Activity-Based Costing |
| --- | --- | --- |
| Number of cost pools | Typically one or a few broad pools | Many activity-specific pools |
| Allocation basis | Single volume measure (e.g., headcount, direct labor hours) | Multiple activity-specific drivers |
| Accuracy for diverse cost objects | Lower — assumes uniform overhead consumption pattern | Higher — reflects actual activity consumption differences |
| Implementation cost | Lower — less data tracking required | Higher — requires detailed activity and driver tracking |
| Best suited for | Homogeneous cost objects, low overhead relative to direct costs | Diverse cost objects, high overhead relative to direct costs |

### Worked Example: ABC Applied to Technical Support Cost Allocation

An organization's shared technical support team costs $300,000/year, supporting three internal systems. Traditional allocation might use "number of users" as a single base. ABC instead decomposes support cost into activities:

| Activity | Activity Pool Cost | Activity Driver | Total Driver Volume | Activity Rate |
| --- | --- | --- | --- | --- |
| Password resets | $40,000 | Number of reset requests | 4,000 requests | $10/request |
| Bug troubleshooting | $180,000 | Number of tickets requiring investigation | 1,200 tickets | $150/ticket |
| New user onboarding | $80,000 | Number of new users onboarded | 400 users | $200/user |

If System A generated 1,500 password resets, 600 troubleshooting tickets, and 150 onboarded users in the period:

$$\text{System A Allocated Support Cost} = (1{,}500 \times \$10) + (600 \times \$150) + (150 \times \$200) = \$15{,}000 + \$90{,}000 + \$30{,}000 = \$135{,}000$$

A traditional single-base allocation using only total user count might have assigned System A a substantially different amount, depending on whether System A's user base share matches its actual activity-consumption share — ABC's activity-level detail reveals that System A's cost driver is disproportionately troubleshooting tickets rather than raw user count, information a single-base method would obscure.

### When ABC Is Worth the Effort

Directly paralleling the cost-benefit framework established in Item "When TCO Analysis Is Worth the Effort," ABC implementation itself carries a cost (data tracking, system instrumentation, ongoing maintenance of activity data) that must be justified by the decision-quality improvement it provides.

**ABC is generally justified when**:

- Overhead is large relative to direct costs
- Cost objects (systems, products, departments) consume overhead-generating activities in significantly different proportions
- Decisions based on the resulting cost figures (pricing, make-or-buy, resource allocation) are high-stakes enough to justify the additional accuracy

**ABC is generally not justified when**:

- Overhead is small relative to direct costs, limiting the potential accuracy gain
- Cost objects are relatively homogeneous in how they consume overhead
- The organization lacks the data infrastructure to track activity-level consumption without disproportionate effort

### Illustrative Diagram: ABC Cost Flow (svg_diagram)

```mermaid
flowchart TD
    A[Total Overhead Cost] --> B[Activity Pool: Password Resets]
    A --> C[Activity Pool: Bug Troubleshooting]
    A --> D[Activity Pool: New User Onboarding]
    B --> E{Driver: Number of Reset Requests}
    C --> F{Driver: Number of Tickets}
    D --> G{Driver: Number of New Users}
    E --> H[System A]
    F --> H
    G --> H
    E --> I[System B]
    F --> I
    G --> I
    H --> J[System A Total Allocated Cost]
    I --> K[System B Total Allocated Cost]
```

### Relevance to TCO and Make-or-Buy Analysis

ABC improves the accuracy of the "fully-loaded" cost figure for an internally-supported system, which is directly relevant when that figure is compared against a vendor's all-inclusive quoted price in a make-or-buy analysis. However, consistent with the absorption-vs-variable costing distinction (Item "Absorption vs Variable Costing"), the ABC-derived fully-loaded cost should still be filtered through the avoidability and relevance tests (Items "Avoidable vs Unavoidable Costs" and "Relevant vs Irrelevant Costs") before being used in a specific decision — ABC improves the *accuracy of cost attribution*, but does not by itself determine which portion of that attributed cost is actually avoidable or relevant to a particular decision.

**Key Points**

- ABC assigns overhead to cost objects using multiple activity-specific cost pools and drivers, rather than a single volume-based allocation base
- ABC produces more accurate cost attribution for diverse cost objects that consume different overhead-generating activities disproportionately, at the cost of greater data-tracking effort
- ABC is most justified when overhead is large relative to direct costs and cost objects vary significantly in their activity consumption patterns
- An ABC-derived fully-loaded cost still requires avoidability and relevance filtering before being used in a specific make-or-buy or discontinuation decision

**Related Topics**

- Overhead, Cost Pools, and Allocation Bases
- Cost Drivers and Cost Objects
- Absorption vs Variable Costing
- Avoidable vs Unavoidable Costs
- When TCO Analysis Is Worth the Effort
- Departmental Chargeback Models for Shared IT Services