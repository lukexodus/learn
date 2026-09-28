## Pilot Operated Check Valves

### Overview

A pilot-operated check valve functions as a standard check valve — freely permitting forward flow while blocking reverse flow — but adds an external pilot port that allows an external pressure signal to force the valve open in the reverse direction on command, even without forward-direction flow pressure. Refresher: simple check valves provide unconditional, permanent one-way flow blocking that cannot be overridden; pilot-operated check valves specifically add this override capability, making them the preferred solution wherever occasional controlled reverse flow is needed alongside a normally-blocked reverse path.

---

### Fundamental Operating Principle

**Key Points**

- In the absence of a pilot signal, a pilot-operated check valve behaves exactly like a simple check valve: forward flow passes freely (once cracking pressure is overcome), while reverse flow is blocked by the poppet seated against its seat.
- When adequate pilot pressure is applied to the external pilot port, an internal pilot piston mechanically forces the main poppet off its seat, allowing reverse flow to pass even though there is no forward-direction pressure differential driving that flow — the pilot signal essentially unlocks the check function on command.
- Removing the pilot signal allows the main poppet to reseat (assisted by spring force and/or reverse flow pressure), restoring the normal check (blocking) function.
- The pilot piston area relative to the main poppet area (the **pilot ratio**) determines how much pilot pressure is required to open the valve against a given reverse-side (load-holding) pressure — this ratio is a key specification affecting the valve's practical performance in a given circuit.

```mermaid
flowchart TD
    Forward[Forward Flow] --> MainPoppet[Main Poppet - Normal Check Function]
    MainPoppet --> PassForward[Flow Passes Forward Freely]
    Reverse[Reverse Flow Attempt - No Pilot] --> MainPoppet
    MainPoppet -.No Pilot Signal.-> Blocked[Blocked - Normal Check Behavior]
    PilotSignal[External Pilot Pressure Applied] --> PilotPiston[Pilot Piston]
    PilotPiston -->|Mechanically Forces Open| MainPoppet
    MainPoppet -->|Pilot Present| ReverseFlow[Reverse Flow Now Permitted]
```

---

### Load-Holding Function

**Key Points**

- The primary application of pilot-operated check valves is **positive load holding**: installed at a cylinder's port(s), the valve blocks reverse flow (preventing the cylinder from retracting or extending under external load force) whenever the directional control valve is centered or the pilot signal is absent, providing essentially zero-leakage holding — refresher, poppet-based sealing provides genuinely tight shutoff, in contrast to the small inherent leakage of spool-valve-only holding arrangements.
- This makes pilot-operated check valves the preferred solution wherever a cylinder or motor circuit must hold position securely against an external load (gravity, external force) for extended periods without drift, a requirement that a standard directional control valve's spool alone (even in closed center configuration) cannot fully guarantee due to inherent spool leakage.
- When the directional control valve is shifted to move the actuator in the direction that would require releasing the held load, supply pressure is typically also routed (via the circuit design) to the pilot port of the opposing pilot-operated check valve, unlocking it in coordination with the commanded motion — this ensures the load is only released when actively commanded to move, not merely when the directional valve happens to center.

```mermaid
flowchart LR
    Cylinder[Vertically Mounted Cylinder] --> POCV[Pilot-Operated Check Valve at Port]
    POCV -->|No Pilot: Blocks Reverse Flow| Hold[Load Held in Position - Zero Leakage]
    DCV[Directional Control Valve Commands Motion] -->|Supplies Opposite Port + Pilot Signal| POCV
    POCV -->|Pilot Present: Opens| Release[Controlled Release/Motion Permitted]
```

---

### Single vs. Dual Pilot-Operated Check Valve Circuits

**Key Points**

- **Single pilot-operated check valve**: Installed on one port of a cylinder (typically the port that must hold against an overrunning or holding load), with pilot pressure derived from the opposite port's supply line.
- **Dual pilot-operated check valve (double pilot check)**: Installed on both ports of a double-acting cylinder, providing load-holding capability in both directions — useful where the cylinder must be securely held regardless of which direction the external force might act, or where both extend and retract positions require positive holding.
- Dual pilot check circuits require careful pilot ratio and circuit design consideration, since each valve's pilot signal typically comes from the opposite line, and simultaneous interaction between both valves' opening behavior must be coordinated correctly to avoid uncontrolled release or valve instability.

---

### Pilot Ratio and Sizing Considerations

**Key Points**

- The pilot ratio (relationship between pilot piston area and main poppet/seat area) determines the pilot pressure required to open the valve against a given load-holding pressure on the opposite (blocked) side; a higher pilot ratio means less pilot pressure is needed to open against a given held pressure, but very high ratios can contribute to valve instability in some circuit configurations.
- Selecting an appropriate pilot ratio requires balancing the available pilot pressure (from the circuit's supply) against the expected load-holding pressure the valve must be able to release when commanded — insufficient pilot ratio may mean the available pilot pressure cannot reliably open the valve against a heavy held load, while excessive ratio can introduce control sensitivity or instability issues.
- [Inference] Specific guidance on pilot ratio selection for a given application's load and pressure range is typically provided by the valve manufacturer and should be consulted for critical load-holding applications, since incorrect selection can result in either unreliable release or uncontrolled/abrupt release behavior.

---

### Combination with Counterbalance/Brake Valves

**Key Points**

- Refresher: counterbalance valves and brake valves provide controlled, metered back-pressure during overrunning-load motion (dynamic control), while pilot-operated check valves provide genuinely zero-leakage static holding when stopped — these two functions address different aspects of overrunning-load management and are frequently combined in the same circuit.
- A common circuit design uses a pilot-operated check valve for absolute static load holding when the actuator is stopped, combined with a counterbalance or brake valve to provide smooth, controlled dynamic lowering/deceleration when motion is commanded — addressing both the "must not drift when stopped" requirement and the "must move smoothly and safely when commanded" requirement together.

---

### Installation Considerations

**Key Points**

- Pilot-operated check valves are typically mounted directly at or very close to the cylinder port they protect, minimizing trapped volume between the valve and the actuator and reducing the risk of unwanted compliance or delayed response in the load-holding function.
- Pilot line routing and length should be considered, since the pilot signal itself takes some time to build pressure and act on the pilot piston — refresher, valve response time and switching characteristics apply here as well, with pilot line characteristics affecting how quickly the valve responds to a release command.
- Correct pilot source connection (typically from the opposite cylinder port's supply line, via the directional control valve) must be verified during circuit design and installation to ensure the valve releases in proper coordination with commanded motion rather than prematurely or not at all.

---

### Selection Considerations

**Key Points**

- Any application requiring genuinely zero-leakage, secure load holding — particularly safety-critical vertical lifting, clamping, or load-suspension applications — should specify pilot-operated check valves rather than relying on directional control valve spool closure alone.
- Applications requiring holding in only one direction can use a single pilot-operated check valve; applications requiring secure holding in both directions require a dual (double) pilot check circuit.
- Where both static holding and smooth dynamic overrunning-load control are needed, pilot-operated check valves should be combined with counterbalance or brake valves rather than expecting either single valve type to fully address both requirements.
- Pilot ratio selection should be verified against the application's actual expected load-holding pressure and available pilot pressure, particularly for critical or heavy-load applications, ideally with manufacturer application support for pilot ratio and circuit design confirmation.

---

**Related Topics**

- Simple check valves
- Counterbalance valves
- Brake valves
- Valve response time and switching characteristics
- Poppet versus spool valve design
- Safety-critical load-holding circuit design standards