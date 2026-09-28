## Internal Talent Marketplaces and Redeployment


### Conceptual Foundation

An internal talent marketplace (ITM) is a structured system, typically technology-enabled, that matches employees with internal opportunities, projects, stretch assignments, mentoring relationships, or open roles based on documented skills, stated interests, and career goals, functioning as an organized alternative to the traditional model where internal mobility depends primarily on an employee's personal network or a manager's individual willingness to release talent. Redeployment refers specifically to the practice of reassigning existing employees to different roles or functions, typically in response to a skill-demand shift, surplus in one area, or shortage in another, as identified through strategic workforce planning. The internal talent marketplace is the primary technological and process infrastructure that operationalizes redeployment at scale, transforming what is otherwise an ad hoc, relationship-dependent process into a systematic, data-driven one.

**Key Points**

- The internal talent marketplace directly operationalizes the "Build" quadrant of the build-buy-borrow-bridge framework discussed under strategic workforce planning, specifically by making existing internal capability visible and matchable against internal demand, rather than defaulting to external hiring when a need arises.
- A structural precondition for an effective internal talent marketplace is the same skills taxonomy infrastructure discussed under learning experience platforms and strategic workforce planning; a marketplace cannot meaningfully match supply to demand without a shared, consistent vocabulary describing both employee capability and opportunity requirements.
- Internal talent marketplaces address a well-documented organizational failure mode: valuable internal capability remaining invisible and underutilized because it exists outside an employee's current formal role or the awareness of managers outside their immediate team, a problem sometimes referred to as "hoarding" of talent within siloed teams.

### Core System Components

```mermaid
flowchart TD
    A[Internal Talent Marketplace] --> B[Employee Profile Layer]
    A --> C[Opportunity Listing Layer]
    A --> D[Matching Engine]
    A --> E[Governance and Approval Workflow]

    B --> B1[Documented skills, interests, career goals, availability]
    C --> C1[Open roles, projects, stretch assignments, mentoring opportunities, gigs]
    D --> D1[Rule-based or algorithmic matching against skills taxonomy]
    E --> E1[Manager release approval, budget/headcount rules, transition logistics]
```

**Key Points**

- The employee profile layer depends on accurate, current skills self-assessment and, ideally, manager or peer validation, connecting directly to the assessment methodologies discussed under measuring durable skills and the skills inventory maintenance discussed under strategic workforce planning.
- The matching engine can range from simple rule-based filtering (matching stated skill tags against opportunity requirements) to more sophisticated recommendation approaches analogous to the personalization mechanisms discussed under learning experience platforms, though the core functional requirement, a consistent skills taxonomy linking both sides of the match, remains the same regardless of matching sophistication.
- The governance and approval workflow is frequently the most organizationally sensitive component, since it directly addresses the tension between an employee's individual mobility interest and a current manager's operational need to retain that employee's capacity, discussed further below.

### Marketplace Opportunity Types

| Opportunity Type | Duration | Relationship to Prior Curriculum Items |
| --- | --- | --- |
| Full role transfer | Permanent | Formal redeployment addressing a documented supply-demand gap |
| Project-based gig/secondment | Fixed-term, typically weeks to months | Functions similarly to a formalized stretch assignment, but sourced through marketplace matching rather than manager-initiated assignment |
| Job rotation placement | Fixed-term, typically months | Directly corresponds to job rotation as previously discussed, but discoverable and self-initiated through the marketplace rather than centrally assigned |
| Mentoring/coaching connection | Ongoing relationship | Connects to mentoring and coaching structures, sourced through marketplace matching rather than informal network-based pairing |
| Shadowing/short-term exposure | Days to weeks | Low-commitment exploratory opportunity, often used to validate interest before committing to a longer redeployment or rotation |

### Manager Release Dynamics and Governance Tension

**Key Points**

- A persistent and well-documented implementation challenge is the structural tension between organizational-level benefit (redeploying talent to its highest-value use) and individual manager incentive (retaining a known, productive team member, sometimes referred to informally as "talent hoarding"), since a manager who releases a strong performer bears an immediate, visible cost (reduced team capacity) for a benefit that accrues primarily to the broader organization rather than to their own team's metrics.
- Effective governance design addresses this tension through several mechanisms: organizational policy explicitly limiting a manager's ability to block a release beyond a defined, reasonable notice or transition period; leadership-level performance metrics that credit managers for developing and releasing talent into other valuable internal opportunities, rather than solely rewarding team retention; and transparent escalation pathways when a release request and a business-critical retention need genuinely conflict.
- [Inference] Without explicit governance addressing this tension, internal talent marketplaces frequently underperform their intended function even when the underlying technology and matching capability are well designed, since the human governance layer, not the matching algorithm, is typically the binding constraint on actual mobility outcomes; this is a widely observed pattern in marketplace implementation experience rather than a universal law, but is a common enough failure mode to warrant deliberate governance design attention from the outset.

```mermaid
flowchart LR
    A[Employee Expresses Interest in Opportunity] --> B{Current Manager Response}
    B -->|Supports release| C[Smooth Transition per Governance Policy]
    B -->|Resists release| D{Escalation Pathway}
    D -->|Policy-defined notice period honored| C
    D -->|Genuine business-critical conflict| E[Leadership Adjudication]
    E --> C
```

### Redeployment as a Response to Workforce Planning Gaps

**Key Points**

- Redeployment is the most direct organizational response to a distribution gap identified through strategic workforce planning (adequate aggregate capability, misallocated across the organization), and can also address certain skill/quality gaps when combined with a reskilling pathway (e.g., redeploying an employee from a declining function into a growing function, supported by targeted upskilling for the specific competency gap between the two roles).
- Redeployment is frequently a lower-cost and faster-to-implement action-planning response than external hiring, particularly relevant in resource-constrained public-sector contexts where hiring process timelines may be lengthy and budget constraints may limit new position creation, consistent with the "Build" strategy emphasis discussed under strategic workforce planning.
- Redeployment paired with reskilling functions as an alternative to the "Bridge" strategy (workforce reduction) in situations where an organizational function is declining in demand but the affected employees possess transferable capability or genuine reskilling potential for a growing function elsewhere in the organization, representing a materially different, and often more favorable, outcome than involuntary separation.

### Employee Experience and Career Development Considerations

**Key Points**

- Internal talent marketplaces provide employees with increased visibility into internal opportunities beyond their current team or department, directly supporting the T-shaped professional development model discussed earlier in this curriculum by making horizontal-breadth-building opportunities (rotations, cross-functional gigs) more discoverable than they would be through informal network-based awareness alone.
- Marketplace participation should be explicitly voluntary and employee-initiated wherever possible (as distinct from involuntary redeployment driven purely by organizational need), since employee-initiated mobility tends to be associated with materially different motivation and adjustment outcomes than involuntary reassignment, though genuine organizational necessity (such as addressing a surplus in a declining function) may sometimes require a more directive redeployment approach paired with the change management and communication principles discussed under change management for AI-specific rollouts.
- Providing exploratory, low-commitment opportunity types (shadowing, short gigs) alongside full redeployment options allows employees to validate genuine interest and fit before committing to a more significant transition, reducing the risk of redeployment into a role that does not ultimately suit the employee's actual working preferences.

### Implementation Considerations

| Consideration | Description |
| --- | --- |
| Skills taxonomy foundation | Marketplace effectiveness is bounded by the quality and consistency of the underlying skills taxonomy; premature marketplace deployment without this foundation typically produces poor match quality |
| Manager incentive alignment | Governance and manager performance metrics must be explicitly designed to support, rather than undermine, mobility, given the release-tension dynamic discussed above |
| Technology scale appropriateness | [Inference] Smaller organizations, including many individual LGU offices, may not require a full commercial marketplace platform; a lighter-weight implementation (a maintained skills spreadsheet or database combined with a defined, manual matching and approval process) can serve the same core function at lower cost, similar to the resource-constrained deployment pattern discussed for learning experience platforms |
| Transition support | Redeployed employees typically benefit from structured onboarding support in their new role, connecting to buddy systems and peer learning structures discussed earlier in this curriculum |
| Measurement | Marketplace and redeployment effectiveness should be tracked through metrics such as internal fill rate (percentage of open opportunities filled internally versus externally), time-to-fill, and post-redeployment retention and performance, feeding back into the broader strategic workforce planning cycle |

**Related Topics**

- Skills Taxonomy Design as Foundational Infrastructure for Matching Systems
- Manager Incentive Design to Support Internal Mobility
- Build-Buy-Borrow-Bridge Framework Application to Redeployment Decisions
- Transition Support and Onboarding for Redeployed Employees
- Measuring Internal Fill Rate and Marketplace Effectiveness
- Voluntary vs. Involuntary Redeployment: Change Management Considerations