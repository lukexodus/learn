## Recruiting and Onboarding


### Overview

Recruiting and Onboarding covers the end-to-end process of identifying, attracting, evaluating, hiring, and integrating new employees into an organization, forming the entry point into the broader Human Capital Management lifecycle. Within an ERP ecosystem, this domain typically operates through a dedicated Applicant Tracking System (ATS) or a recruiting module embedded within the core HCM suite, with tight downstream integration into the employee master data and organizational management structures covered previously, as well as into payroll, IT provisioning, and (in manufacturing/warehouse contexts) labor capacity planning.

### Core Recruiting Process Components

**1. Requisition Management**

- A **job requisition** formalizes the need to fill a position (see Employee Master Data and Organizational Management for the underlying position concept), typically requiring approval workflow tied to budget authorization and headcount planning.
- Requisitions carry job details: title, job code, compensation range, required qualifications, hiring manager, and target cost center.

**2. Sourcing and Candidate Attraction**

- **Job posting distribution**: Publishing open requisitions to internal career sites, external job boards, and (increasingly) programmatic job advertising platforms.
- **Sourcing channels**: Employee referrals, recruiting agencies, campus recruiting, passive candidate sourcing via professional networks.
- **Employer branding**: Career site content, employee value proposition messaging that influences candidate attraction quality.

**3. Applicant Tracking**

- Candidates apply and progress through a defined **pipeline/stage model** (e.g., Applied → Screened → Interview → Offer → Hired), with the ATS tracking status, notes, and interview feedback at each stage.
- **Resume parsing and matching**: Many ATS platforms use automated parsing to extract structured data (skills, experience, education) from resumes and score/rank candidates against job requirements.

**4. Screening and Assessment**

- Initial screening (recruiter review, phone screen), skills assessments, structured interviews, and background/reference checks are sequenced according to the organization's hiring process.
- Compliance considerations (e.g., background check authorization requirements, assessment validity/non-discrimination standards) vary by jurisdiction and should be validated against current applicable employment law.

**5. Offer Management**

- Offer letter generation, approval routing (often requiring compensation approval above certain thresholds), and offer acceptance tracking.
- Some systems support **offer negotiation workflows**, tracking counter-offers and revised terms before finalization.

**6. Pre-Boarding and Onboarding**

- **Pre-boarding**: Activities occurring between offer acceptance and the employee's start date — background check completion, new hire paperwork, equipment/access provisioning requests.
- **Onboarding**: Structured activities from day one through initial integration — orientation, training assignments, benefits enrollment, IT/systems access, and manager check-in scheduling.

### End-to-End Process Flow

```mermaid
flowchart TD
    A[Position vacancy identified] --> B[Requisition created & approved]
    B --> C[Job posted to internal/external channels]
    C --> D[Candidates apply / are sourced]
    D --> E[Resume screening & parsing]
    E --> F[Recruiter/hiring manager review]
    F --> G[Interview process]
    G --> H{Hiring decision}
    H -->|Reject| I[Candidate notified / talent pool retained]
    H -->|Advance| J[Background check / reference check]
    J --> K[Offer generated & approved]
    K --> L{Offer accepted?}
    L -->|No| I
    L -->|Yes| M[Pre-boarding: paperwork, access provisioning]
    M --> N[Employee master record created]
    N --> O[Day-one onboarding: orientation, systems access, training]
    O --> P[Position status updated to filled]
```

### Integration Architecture

```mermaid
flowchart LR
    A[ATS / Recruiting Module] -->|Hire confirmation| B[HCM: Employee Master Data]
    B --> C[Payroll: Compensation & Tax Setup]
    B --> D[IT Provisioning: Systems Access, Equipment]
    B --> E[Benefits Administration: Eligibility Enrollment]
    B --> F[Time & Attendance: Shift/Schedule Assignment]
    B --> G[Learning Management: Onboarding Training Assignment]
    A -->|Requisition data| H[Financial/Budget System: Headcount Validation]
```

**Key Integration Points**:

- **Requisition-to-budget validation**: Before a requisition is approved, it's often checked against the approved headcount budget in financial planning systems, tying back to organizational management's FTE/position budgeting concepts.
- **Hire-to-employee-master handoff**: Once an offer is accepted, the ATS transmits candidate data to create (or activate, in rehire scenarios) the employee master record, inheriting position, cost center, and reporting line data.
- **Onboarding task orchestration**: Many systems use an onboarding workflow engine that auto-generates task checklists spanning HR, IT, facilities, and the hiring manager, tracked to completion before or shortly after the start date.

### Key Metrics and Funnel Analysis

Recruiting is commonly measured as a conversion funnel:

$$Conversion\ Rate_{stage} = \frac{Candidates\ Advancing\ to\ Next\ Stage}{Candidates\ Entering\ Stage} \times 100$$

Typical funnel stages: Applied → Screened → Interviewed → Offered → Hired, with conversion rate and average time-in-stage tracked at each transition to identify process bottlenecks.

**Key Recruiting KPIs**:

- **Time to Fill**: Days from requisition approval to offer acceptance.
- **Time to Hire**: Days from candidate application to offer acceptance (candidate-centric measure vs. requisition-centric).
- **Cost per Hire**: Total recruiting cost (advertising, agency fees, recruiter time) divided by number of hires.
- **Offer Acceptance Rate**: % of extended offers accepted.
- **Source of Hire Effectiveness**: Conversion and quality metrics segmented by sourcing channel (referral, job board, agency).
- **Quality of Hire**: Often a composite/lagging metric (e.g., new hire performance rating at 90 days, retention at 1 year), harder to measure consistently across organizations.

**Key Onboarding KPIs**:

- **Onboarding Task Completion Rate**: % of onboarding checklist items completed by target dates.
- **Time to Productivity**: Time from start date to reaching expected performance/output levels — particularly relevant in production/warehouse roles where ramp-up affects labor capacity assumptions feeding into workforce planning.
- **New Hire Retention Rate**: % of new hires retained at 90 days / 1 year, often used as a proxy for hiring and onboarding process quality.
- **New Hire Satisfaction/Engagement Scores**: Typically gathered via post-onboarding surveys.

### Example: Warehouse Labor Recruiting Scenario

**Scenario**: A distribution center needs to rapidly hire 20 seasonal warehouse associates ahead of peak season, informed by workforce planning tied to forecasted order volume.

1. Workforce planning (informed by demand forecasts feeding MRP/DRP) identifies a labor capacity gap for the upcoming peak period.
2. Bulk requisitions are created for the Warehouse Associate position, pre-approved against the seasonal labor budget.
3. High-volume sourcing channels are activated (job boards, staffing agencies, employee referral bonuses) given the compressed timeline.
4. A streamlined screening process (often reduced interview stages for high-volume roles) is used to accelerate time to fill.
5. Conditional offers are extended pending background check completion, with pre-boarding paperwork completed digitally to minimize administrative delay before start date.
6. Employee master records are bulk-created with position, cost center (warehouse operations), and shift assignment data.
7. Day-one onboarding includes safety training (critical in warehouse environments with material handling equipment — see Warehouse Automation topic for equipment context) alongside standard orientation.
8. Time and attendance and payroll systems are provisioned in time for the first shift, and the filled positions are reflected in updated labor capacity available for the peak operational period.

### Common Constraints and Edge Cases

- **Compliance and non-discrimination requirements**: Recruiting processes are subject to employment law governing fair hiring practices, which vary substantially by jurisdiction (equal opportunity requirements, background check restrictions, salary history/pay transparency laws) — specific compliance obligations should be verified against current applicable law rather than assumed uniform.
- **High-volume/seasonal hiring surges**: Standard requisition-by-requisition workflows can become a bottleneck at scale, often requiring bulk hiring workflows or pre-approved seasonal headcount pools.
- **Rehire and alumni candidate handling**: Systems must correctly identify returning former employees to avoid duplicate person records and to correctly apply any rehire eligibility rules.
- **Internal mobility complexity**: Internal candidates applying for open positions may require different workflow handling (manager notification, internal transfer approval) than external candidates.
- **Data retention and candidate privacy**: Unsuccessful candidate data retention is subject to privacy regulation (varying by jurisdiction) governing how long applicant data can be retained and for what purposes (e.g., future talent pool consideration) — specific retention period requirements should be confirmed against applicable local law.
- **Onboarding task ownership fragmentation**: Onboarding often spans multiple departments (HR, IT, facilities, hiring manager), and without a coordinated workflow engine, task ownership gaps can delay new hire productivity.

### Related Topics / Next Steps

- Employee Master Data and Organizational Management (prerequisite/complementary topic)
- Payroll Processing and Statutory Compliance
- Benefits Administration and Eligibility Rules
- Workforce Planning and Headcount Budgeting
- Learning Management Systems and Training Assignment
- Time and Attendance Management
- Labor Capacity Integration with Production Planning (MRP/MPS)