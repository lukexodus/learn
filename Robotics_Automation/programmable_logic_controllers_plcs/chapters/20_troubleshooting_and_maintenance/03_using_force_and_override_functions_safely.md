## Using Force and Override Functions Safely

### Overview

Force and override functions are PLC programming software features that allow a technician to manually set an I/O point or internal value to a specific state, independent of the actual program logic or physical field condition. These functions are powerful diagnostic and troubleshooting tools, but they bypass the normal logic that keeps a system operating safely and correctly, making them one of the highest-risk activities routinely performed on a live control system. Their use requires a clear understanding of the mechanism, disciplined procedure, and constant awareness that a force remains active until explicitly removed.

### Forces vs. Overrides — Terminology

Terminology varies somewhat by PLC platform, but two related concepts are typically distinguished:

- **I/O Force**: Overrides the actual physical state of an input or output at the hardware interface level. A forced input will report the forced value to the program regardless of the actual field signal; a forced output will drive the physical output regardless of what the program logic calculates.
- **Value Override / Data Override**: Manually setting an internal tag, timer preset, or other program variable to a specific value, without necessarily forcing physical I/O.

Some platforms distinguish further between "forcing" (persists through subsequent scans until removed) and simply "writing" a value once (which the next scan cycle may immediately overwrite if the logic recalculates it) — this distinction is platform-specific and should be confirmed in the specific PLC programming software's documentation before relying on the difference. [Unverified] exact terminology and behavioral distinctions without confirming against the specific platform in use, since implementation details vary meaningfully between manufacturers.

### Why Forcing Is High-Risk

```mermaid
flowchart TD
    A[Force Applied] --> B[Program logic no longer<br/>reflects true field state]
    B --> C[Safety interlocks dependent<br/>on that point may be defeated]
    B --> D[Downstream logic makes decisions<br/>based on false information]
    B --> E[Force may remain active<br/>after troubleshooting is 'complete']
    E --> F[Future operator/technician<br/>unaware force is present]
    F --> G[Unexpected or<br/>hazardous behavior]
```

**Key Points**

- Forcing an input can cause the program to behave as though a safety condition is satisfied when it is not (e.g., forcing a guard-closed input ON while the guard is physically open)
- Forcing an output can cause physical equipment to actuate independent of any safety interlock or process condition that would normally prevent it
- A force left active after the immediate troubleshooting task is complete is a well-documented root cause of subsequent incidents, since the system no longer behaves as its logic and safety design intend, and this condition is not always visually obvious without checking the FORCE status indicator

### When Forcing Is Appropriate

Forcing is a legitimate and often necessary diagnostic technique when used deliberately and temporarily:

- Isolating whether a fault lies in the field device/wiring or in the PLC program logic, by forcing an input to a known state and observing whether downstream logic behaves as expected
- Testing an output's physical wiring and field device response during commissioning or troubleshooting, per the point-to-point and I/O verification procedures
- Temporarily bypassing a known-faulty sensor to allow continued limited operation while awaiting a replacement part — this specific use case carries elevated risk and should only be performed following a documented management-of-change and risk assessment process, since it deliberately operates the system with a safety or process input not reflecting reality

### Pre-Force Risk Assessment

Before applying any force, a deliberate risk assessment step should precede the technical action:

- **Key Points**
  - Identify every downstream consequence of the forced value: what logic reads this point, what physical equipment could actuate, and what safety functions depend on it
  - Confirm whether the point is part of a safety-rated circuit (safety PLC, safety relay, or a point feeding an emergency stop or interlock function) — forcing safety-rated I/O is frequently prohibited by the safety system's certification and by site safety procedures, since doing so can invalidate the safety function's certified behavior
  - Determine whether personnel are in a position where the forced condition could result in unexpected equipment motion or energy release, and ensure appropriate lockout/tagout or physical barriers are in place if so
  - Confirm authorization: many facilities require supervisor or engineering sign-off before forcing I/O on a production system, distinct from forcing during a controlled commissioning activity

### Safe Forcing Procedure

```mermaid
flowchart TD
    A[1. Define specific<br/>diagnostic objective] --> B[2. Identify all points<br/>to be forced and consequences]
    B --> C[3. Confirm point is not<br/>safety-rated / obtain authorization]
    C --> D[4. Communicate to all affected<br/>personnel before forcing]
    D --> E[5. Apply force,<br/>document time and value]
    E --> F[6. Observe and record<br/>required diagnostic result]
    F --> G[7. Remove force<br/>immediately after use]
    G --> H[8. Verify FORCE indicator<br/>is clear / no forces active]
    H --> I[9. Confirm normal<br/>logic operation restored]
```

#### Step-by-Step Guidance

1. **Define a specific objective**: Know exactly what question the force is intended to answer before applying it, rather than forcing values exploratively
2. **Identify consequences**: Trace every place the forced tag is referenced (using the cross-reference tool covered under diagnostic tools) to understand full downstream impact
3. **Confirm authorization and safety status**: Verify the point is not part of a safety-rated function; obtain any required sign-off
4. **Communicate before forcing**: Notify operators and any personnel who could be affected by the resulting equipment behavior, particularly critical for output forces that cause physical motion
5. **Apply the force and document it**: Record what was forced, to what value, by whom, and at what time — many facilities require a logbook entry or electronic change record for this step
6. **Observe and record the result**: Capture the diagnostic information the force was intended to reveal
7. **Remove the force immediately after use**: Do not leave a force active "just in case it's needed again" — remove it as soon as the diagnostic objective is met
8. **Verify no forces remain active**: Check the processor's FORCE status indicator and, where available, use the programming software's "list all active forces" function to confirm a clean state
9. **Confirm normal operation is restored**: Verify the system behaves correctly under actual field conditions before considering the troubleshooting task complete

### Platform Safeguards

Many PLC platforms provide built-in safeguards around forcing, though specific implementation varies by manufacturer and model:

- A distinct FORCE status indicator (covered under diagnostic tools and status indicators) that remains active as a visual warning as long as any force is present
- Some platforms require a distinct "enable forces" action separate from applying an individual force value, adding a deliberate extra step before any force can take effect
- Password/permission levels within the programming software may restrict forcing capability to authorized user roles rather than all users with program access
- Some safety-rated PLC platforms explicitly prohibit forcing of I/O points configured within the safety-rated portion of the program, enforcing this restriction at the platform level rather than relying solely on procedural discipline [Inference: the specific enforcement mechanism and whether it can be circumvented depends on the specific safety PLC platform and its certification, and should be confirmed against that platform's safety manual]

### Documentation and Audit Trail

- A force log — separate from or integrated with the general fault-finding documentation — should record every instance of forcing on a production system, supporting later investigation if an incident occurs and forcing history needs to be reviewed
- Some programming environments maintain forces as part of the online program state, visible to any user who opens the project while forces are active, but this should not be relied upon as the sole record given that this state does not persist a change history log by default
- Regulatory or quality-system requirements (particularly in validated industries under GAMP 5 or similar frameworks) may impose specific record-keeping requirements around any manual override of a validated system, since forcing can be considered outside the validated operating envelope

### Forcing in Safety-Instrumented Systems (SIS)

Forcing (often termed "bypassing" in this specific context) within a Safety Instrumented System governed by IEC 61511 carries additional formal requirements:

- Bypasses of safety instrumented functions typically require a documented management of change process, time-limited authorization, and often a compensating measure (alternative protection) while the bypass is active
- Extended or forgotten bypasses on safety systems are a recognized contributing factor in major industrial incidents documented in process safety literature, reinforcing why formal, time-bound bypass management procedures exist specifically for these systems

### Common Pitfalls

- **Leaving a force active after troubleshooting concludes**, creating latent hazardous conditions invisible without specifically checking force status
- **Forcing safety-rated I/O** without recognizing the point's safety function, defeating a protective system without a compensating measure
- **Forcing without communicating to operators**, resulting in unexpected equipment motion that surprises personnel nearby
- **Forcing multiple points simultaneously** to "get the system running," compounding the number of bypassed logic conditions and making the eventual return-to-normal state harder to fully verify
- **No documented record of applied forces**, leaving no audit trail if an incident investigation later needs to determine whether a force contributed to a fault

### Next Steps

- Systematic Fault-Finding Methodology
- Diagnostic Tools and Status Indicators
- Functional Safety and Safety Instrumented Systems (SIS)
- Change Management and Configuration Control for Industrial Control Systems
- Lockout/Tagout (LOTO) Procedures for Commissioning Activities
- Loop Checking and Point-to-Point Testing