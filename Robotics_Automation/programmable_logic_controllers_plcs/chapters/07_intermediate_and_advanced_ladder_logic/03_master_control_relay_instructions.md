## Master Control Relay Instructions

### Overview

The Master Control Relay (MCR) instruction is a program-control element in ladder logic used to conditionally enable or disable a block of subsequent rungs as a group, based on a single governing condition. It functions as a zone-based enable/disable mechanism, historically modeled on the physical master control relay used in hardwired relay control panels, where a single master relay's contacts were wired in series with the power feed to an entire bank of downstream relay circuits, allowing that whole bank to be de-energized by a single control action (commonly a hardwired emergency stop).

### Basic MCR Behavior

**Structure**

An MCR zone is defined by a pair of instructions: a **Start MCR** rung and an **End MCR** rung, with the rungs to be conditionally controlled placed between them.



```
—| |———————————————————(MCR)—
 MCR_EnableCondition

  ... (zone rungs — conditionally enabled) ...

—————————————————————————(MCR)—
   (End/unconditional MCR rung)
```

- When `MCR_EnableCondition` is `TRUE`, all rungs within the zone execute normally, exactly as if the MCR instruction were not present.
- When `MCR_EnableCondition` is `FALSE`, all non-retentive coils within the zone are forced to their de-energized (`FALSE`) state for that scan, regardless of their own rung logic — the rungs within the zone are still scanned (unlike a Jump, which skips evaluation entirely), but their outputs are overridden to `FALSE`.

### MCR vs. Jump: A Critical Distinction

**Key Points**

- This is the single most important distinction to understand about MCR: rungs inside a disabled MCR zone are still logically evaluated every scan (their internal calculations, timers, and comparisons still execute), but their non-retentive coil outputs are forced `FALSE` regardless of the rung's computed logical result — a fundamentally different mechanism from a Jump instruction, which skips evaluation of the bypassed rungs entirely, leaving their coils in whatever state they last held.
- Because of this, timers within a disabled MCR zone generally continue to have their instructions "seen" by the scan, but most platforms specify that a timer's enable input, if driven by logic within the disabled zone, will effectively be forced false along with everything else in the zone, causing the timer to reset (for a TON) or otherwise behave as if disabled — the exact interaction between MCR zones and timer/counter accumulation should be verified against platform-specific documentation, as behavior can differ. [Inference — verify against target platform's MCR-timer interaction documentation]

### Retentive Outputs Within an MCR Zone

**Key Points**

- Retentive instructions — including Set (S) coils, Reset (R) coils, and retentive timers (TONR) — are generally **not** forced to a default state by a disabled MCR zone; they retain whatever state their internal retentive memory held, since forcing them false would contradict the fundamental purpose of a retentive/latched output.
- This means an MCR zone does not provide a complete guarantee that all outputs within it will be safely de-energized when disabled — a Set-latched coil inside a disabled MCR zone remains latched in whatever state it was in, and would require an explicit Reset instruction (which may itself be inside or outside the zone) to clear it.
- This behavior has direct safety implications: MCR is explicitly **not** a substitute for a certified, hardwired emergency-stop or safety-rated shutdown circuit, precisely because retentive and latched outputs are not guaranteed to be cleared by a disabled MCR zone, and many platforms' documentation explicitly warns against relying on MCR as a primary safety mechanism. [Inference — general industry safety guidance; consult platform-specific safety documentation and applicable machinery safety standards for authoritative guidance]

### Typical Application

Zone-based control disable, where an entire section of a program corresponding to a particular machine module, operating mode, or optional equipment subsystem should be wholesale disabled under certain conditions, without needing to add an individual enable condition (an additional series contact) to every single rung within that section.

**Example**



```
—| |———————————————————(MCR)—
 StationInAutoMode

  —| |———————————————————(  )—
   ConveyorRunPermissive       ConveyorMotor

  —| |———[TON: IN=PartPresent, PT=T#2s]———
   PhotoEye

  —|TON.Q|———————————————————(  )—
                                  PartAtStation

—————————————————————————(MCR)—
```

When `StationInAutoMode` is `FALSE`, both `ConveyorMotor` and `PartAtStation` are forced `FALSE`, without requiring `StationInAutoMode` to be individually added as a series contact on each of those two rungs.

### Nested MCR Zones

**Key Points**

- Many platforms support nesting one MCR zone within another, where an inner zone's outputs are forced false if *either* its own enable condition or any enclosing outer zone's enable condition is false.
- Nesting depth limits and specific rules for zone overlap (e.g., whether zones may partially overlap or must be strictly nested) are platform-specific; some editors enforce strict nesting structurally, disallowing improperly overlapping MCR pairs at the editor level. [Unverified — vendor-specific behavior]

### Diagram: MCR Zone Output Forcing

```mermaid
flowchart TD
    A[MCR Enable Condition] --> B{Condition TRUE?}
    B -->|Yes| C[Zone Rungs Evaluated Normally]
    B -->|No| D[Zone Rungs Still Evaluated]
    D --> E[Non-Retentive Coils Forced FALSE]
    D --> F[Retentive/Latched Coils Retain State - NOT Forced]
    C --> G[Coils Reflect Actual Rung Logic]
```

### Comparison: MCR vs. Jump vs. Subroutine

| Aspect | MCR | Jump (JMP/LBL) | Subroutine (JSR/RET) |
| --- | --- | --- | --- |
| Zone rungs evaluated? | Yes, always | No, skipped entirely when active | Yes, when called |
| Effect on non-retentive coils when disabled | Forced FALSE | Retain last state (not re-evaluated) | Not applicable |
| Effect on retentive/latched coils when disabled | NOT forced; retains latched state | Retain last state | Not applicable |
| Primary purpose | Group enable/disable of a zone | Conditional skip of a section | Modular, reusable, callable logic |
| Suitable as a safety shutdown mechanism | No — not a substitute for certified safety circuits | No | No |

### Common Errors and Pitfalls

**Key Points**

- **Assuming MCR guarantees a fully de-energized zone**: The presence of any Set-latched coil, retentive timer, or other retentive element within an MCR zone means the zone is not unconditionally forced to an "all outputs off" state — this is a frequent and safety-relevant misunderstanding.
- **Using MCR as a safety shutdown substitute**: Relying on an MCR zone in place of a hardwired or safety-rated shutdown circuit for genuine safety-critical stop functions is a serious design error; MCR is a program-organization convenience, not a certified safety function. [Inference — safety compliance caveat, consult applicable machinery safety standards]
- **Unexpected timer/counter behavior within a disabled zone**: Assuming a timer inside a disabled MCR zone behaves identically to one outside a zone (i.e., that its accumulation continues or resets in a predictable, platform-consistent way) without verifying the specific platform's documented MCR-timer interaction.
- **Improperly matched or overlapping MCR pairs**: Failing to properly pair each Start MCR with a corresponding End MCR, or improperly overlapping nested zones, can produce a compile error or unintended zone boundaries.

**Next Steps**

- Jump, Label, and Subroutine Instructions
- Safety Relays and Certified Safety Shutdown Circuits
- Retentive Memory and RETAIN Variable Configuration
- Latching and Unlatching (Set/Reset) Instructions
- Program Organizational Units (POUs) and Task Configuration
- Fault Handling and Diagnostic Program Structuring