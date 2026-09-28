## Reading and Writing REPs

### Overview

REP stands for ROS Enhancement Proposal, the formal mechanism used by the ROS community to document design decisions, propose standards, and record conventions that span the ecosystem. REPs are analogous to Python's PEPs (Python Enhancement Proposals) and serve as the authoritative reference for naming conventions, package structure, coordinate frame conventions, and other cross-cutting concerns that individual package documentation does not cover. Understanding how to read REPs is essential for any developer who needs to conform to ecosystem-wide standards; understanding how to write one is necessary for contributing changes that affect multiple packages or the tooling itself.

### The Role of REPs in the ROS Ecosystem

REPs originated in ROS 1 and continue to inform ROS 2, though not every ROS 1 REP has a ROS 2 equivalent, and some REPs have been superseded or folded into ROS 2 Enhancement Proposals or design documents on the official ROS 2 design site. A REP typically documents one of the following:

- **Conventions**: naming schemes for topics, coordinate frames, or packages (e.g., REP 103 for standard units and coordinate conventions, REP 105 for coordinate frame naming).
- **Package/API standards**: how packages should be structured, versioned, or how metadata should be declared (e.g., REP 127, REP 140, REP 149 for `package.xml` format specifications).
- **Process**: how the REP process itself works, and how decisions are made within the community (REP 1 and REP 2 fill this role, similar to PEP 1 in Python).

[Inference] Because ROS 2 development shifted much of its design discussion to GitHub-based design documents and the `ros2/design` repository, the REP process is less actively used for new proposals in ROS 2 than it was in ROS 1, though foundational REPs (coordinate frames, units) remain normatively binding for both.

### Anatomy of a REP

A REP is a plain-text or reStructuredText document with a mandatory header block (comparable to PEP headers) followed by a body. The header typically includes:

| Field | Description |
| --- | --- |
| `REP` | The REP number |
| `Title` | Short descriptive title |
| `Author` | Name(s) and contact email(s) |
| `Status` | `Draft`, `Active`, `Accepted`, `Deferred`, `Rejected`, `Withdrawn`, `Final`, or `Replaced` |
| `Type` | `Standards Track`, `Informational`, or `Process` |
| `Content-Type` | Usually `text/x-rst` |
| `Created` | Date of creation |
| `Post-History` | Dates the REP was posted to mailing lists for discussion |

The body follows a conventional structure:

1. **Abstract** — a short summary of what the REP proposes.
2. **Motivation** — why the current state is inadequate.
3. **Rationale** — why the proposed solution was chosen over alternatives.
4. **Specification** — the actual technical content being standardized.
5. **Backwards Compatibility** — impact on existing systems.
6. **Reference Implementation** — optional, a working example or pointer to code that satisfies the REP.
7. **Copyright** — REPs are placed in the public domain or under a permissive license.

### Reading REPs Effectively

When consulting a REP to conform to a convention, the following approach is recommended:

**Key Points**

- Always check the `Status` field first. A `Draft` REP is not binding; only `Active`, `Accepted`, or `Final` REPs represent settled community consensus.
- Cross-reference the `Replaces` and `Replaced-By` fields (when present) to ensure you are reading the current version of a convention, since some REPs supersede earlier ones.
- Read the **Specification** section carefully rather than skimming the **Abstract** — the abstract is a summary and can omit edge cases that matter for correct implementation.
- Check the REP's discussion history (`Post-History`, or linked mailing list threads) if the specification seems ambiguous; the rationale behind a convention often clarifies intended behavior in edge cases.

**Example**

A developer implementing a new sensor driver package who needs to know how to name the frame_id for a sensor's TF frame would consult REP 103 (units and coordinate conventions) and REP 105 (coordinate frames for mobile platforms) rather than inventing a convention. REP 105 specifies frames such as `map`, `odom`, and `base_link`, and a compliant driver publishing a laser scan should use a `frame_id` consistent with that hierarchy (e.g., `base_laser` or `laser_link`), not an arbitrary string like `sensor1`.

### Writing a REP

Writing a new REP is appropriate when a proposed change affects multiple packages, requires community-wide agreement, or introduces a new convention that other developers will need to follow (as opposed to an implementation detail internal to a single package, which belongs in that package's own documentation).

The general process is as follows:

```mermaid
flowchart TD
    A[Idea or Problem Identified] --> B[Discuss informally on mailing list / Discourse]
    B --> C{Consensus that a REP is warranted?}
    C -- No --> D[Resolve as issue/PR in relevant repo]
    C -- Yes --> E[Draft REP using template]
    E --> F[Assign REP number via REP editor]
    F --> G[Submit as Draft, Post-History updated]
    G --> H[Community review and revision]
    H --> I{Editor/BDFL-equivalent decision}
    I -- Rejected --> J[Status: Rejected]
    I -- Accepted --> K[Status: Accepted]
    K --> L[Reference implementation merged]
    L --> M[Status: Final]
```

**Steps**

1. **Socialize the idea first.** Before drafting formal text, raise the proposal on the appropriate community channel (historically the `ros-users` mailing list; more recently ROS Discourse) to gauge whether a REP is the right vehicle, or whether the change can be resolved as a normal pull request.
2. **Use the REP template.** REP 1 and REP 2 describe the process and provide the canonical header format; new REPs should copy the structure of an existing accepted REP for consistency.
3. **Request a REP number.** Numbers are assigned by a REP editor to avoid collisions; a REP should not self-assign a number.
4. **Write the Specification section precisely.** Since REPs are meant to be implemented by independent developers without direct coordination, ambiguity in this section is the most common source of downstream incompatibility. [Inference] Precise, testable specification language (e.g., exact string formats, explicit units, explicit coordinate handedness) reduces the likelihood of divergent implementations more than prose description alone.
5. **Submit for review.** Post to the community discussion channel and record the date in `Post-History`. Iterate based on feedback.
6. **Provide a reference implementation where feasible.** REPs describing wire formats, file formats, or APIs are strengthened considerably by an accompanying implementation that demonstrates the specification is realizable.

### Where REPs Live

Historically, ROS 1 REPs were hosted in a dedicated `rep` repository (`ros-infrastructure/rep` on GitHub) and rendered on the ROS wiki. [Unverified] The exact current hosting location and whether new REPs are still being actively accepted may have changed since ROS 2's design discussions consolidated around GitHub-based repositories such as `ros2/design`; developers should check the current `ros-infrastructure` GitHub organization for the authoritative, up-to-date index rather than relying on a cached list.

### Common Pitfalls

- **Treating a Draft REP as binding.** A `Draft` status REP may change substantially or be withdrawn; building a package around it without expecting change is risky.
- **Confusing package-level design docs with REPs.** A design decision internal to one package (e.g., internal API naming) does not need a REP; REPs are reserved for cross-cutting, ecosystem-wide concerns.
- **Skipping the discussion/socialization step.** Submitting a fully drafted REP without prior community discussion often results in significant rework, since fundamental disagreements are better surfaced early.
- **Ignoring backwards compatibility.** A REP that changes an existing convention (e.g., altering a coordinate frame naming rule) must explicitly address how existing deployments are affected; omitting this section invites rejection.

**Related Topics**

- REP 103: Standard Units of Measure and Coordinate Conventions
- REP 105: Coordinate Frames for Mobile Platforms
- REP 149: Package Manifest Format Three Specification (`package.xml` format 3)
- The `ros2/design` repository and ROS 2 design documents
- Contributing to `ros-infrastructure` repositories
- ROS Discourse as the modern successor to the `ros-users` mailing list
- Semantic versioning conventions for ROS 2 packages (REP 0127-adjacent tooling discussions)