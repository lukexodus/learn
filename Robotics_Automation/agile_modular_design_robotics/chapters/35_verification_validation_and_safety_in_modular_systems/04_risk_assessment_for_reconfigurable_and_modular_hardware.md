## Risk Assessment for Reconfigurable and Modular Hardware


### Overview

Risk assessment for reconfigurable and modular hardware addresses a problem that standard risk assessment methodology, developed largely for fixed-configuration systems, does not natively handle: when a robot's physical hardware can be reconfigured — different end-effectors swapped, sensor payloads added or removed, chassis modules exchanged — the hazard profile itself changes with each configuration, meaning a single, static risk assessment performed once at design time is structurally insufficient. This topic extends the hazard identification and risk acceptability concepts introduced under safety case development specifically into the combinatorial configuration space also addressed by continuous regression testing across modular configurations, applying that same "don't assume one configuration represents them all" discipline to safety risk rather than functional regression.

### Why Fixed-Configuration Risk Assessment Fails for Modular Hardware

A conventional risk assessment (per the FMEA/FTA/HAZOP techniques introduced under safety case development) implicitly assumes a fixed system boundary and fixed component set. Reconfigurable hardware violates this assumption directly: swapping a parallel gripper for a suction gripper changes the pinch-point hazards present, swapping a 2D LiDAR for a stereo camera changes the sensing-blind-spot hazards present, and neither change is captured by a risk assessment performed against only one of these configurations.

```mermaid
flowchart TD
    A[Fixed-Configuration Risk Assessment] --> B[Assumes Single, Static Hazard Set]
    B --> C[Valid for Configuration Assessed]
    B --> D[Silently Invalid for Other Deployed Configurations]
    E[Reconfigurable Hardware Risk Assessment] --> F[Explicit Per-Configuration Hazard Analysis]
    F --> G[Configuration-Specific Hazard Set]
    F --> H[Shared Hazard Set Across Configurations]
```

### Decomposing Hazards by Origin: Shared vs. Configuration-Specific

The foundational analytical move for modular hardware risk assessment is separating hazards into those that originate from **shared, non-reconfigurable components** (a chassis's drive motors, a shared compute module) from those that originate from **configuration-specific components** (the currently-mounted end-effector, the currently-installed sensor suite).

```mermaid
flowchart TD
    A[Complete Hazard Set for a Given Configuration] --> B[Shared-Component Hazards]
    A --> C[Configuration-Specific Hazards]
    B --> D[Assessed Once, Applies to Every Configuration]
    C --> E[Assessed Per Configuration Module]
    C --> F[Assessed for Configuration-Specific Interaction Effects]
```

This decomposition mirrors the shared-vs-configuration-specific structure used for regression test coverage, but applied to safety analysis: shared-component hazards need only be assessed once and carry forward to every configuration (analogous to a configuration-agnostic unit test), while configuration-specific hazards must be reassessed for each new module introduced into the matrix — and critically, a third category, **interaction hazards**, must be assessed for each new *combination*, since a hazard may arise only from how a specific end-effector and a specific sensor suite interact (e.g., a gripper's operating envelope creating a blind spot for a specific camera's field of view) rather than from either module alone.

### Interaction Hazard Analysis

Interaction hazards are the most structurally difficult category, since they cannot be identified by analyzing any single module in isolation — they emerge specifically from composition, requiring a HAZOP-style deviation analysis applied at the level of the combined configuration rather than at the level of individual components.

```python
# Example: structured interaction hazard record
interaction_hazard = {
    "configuration_pair": ("stereo_camera_v4", "suction_gripper_v2"),
    "hazard_description": (
        "Suction gripper's extended reach envelope occludes stereo "
        "camera's lower field of view during pick operations, creating "
        "a blind zone for ground-level obstacle detection"
    ),
    "severity": "S2",  # per applicable risk framework
    "likelihood_without_mitigation": "frequent",
    "mitigation": "Software-enforced reduced-speed zone when gripper "
                  "is in extended position and camera FOV is occluded",
    "residual_risk_acceptable": True,
    "verification_evidence": "HIL_test_case_ID_4471"
}
```

Recording the `configuration_pair` explicitly, rather than treating the hazard as a property of either module alone, is the structural discipline that prevents this category of hazard from falling through the gaps of a per-module-only assessment process — it is filed against the *combination*, and must be re-evaluated (not assumed to still hold) whenever either module in the pair is independently revised.

### Risk Assessment Matrix Across the Configuration Space

Extending the configuration matrix concept introduced under continuous regression testing, a modular hardware risk assessment maintains an explicit matrix of assessed hazards against supported configurations, rather than relying on informal judgment about which past assessment "probably still applies":

| Configuration | Shared-Component Hazards | Config-Specific Hazards Assessed | Interaction Hazards Assessed | Assessment Status |
| --- | --- | --- | --- | --- |
| standard-lidar-parallel-gripper | ✓ (inherited) | ✓ | ✓ | Current |
| stereo-vision-suction-gripper | ✓ (inherited) | ✓ | ✓ | Current |
| legacy-lidar-rev1-compute | ✓ (inherited) | ✓ | Pending re-verification | Flagged |
| experimental-multi-sensor | ✓ (inherited) | Partial | Not yet assessed | Blocked from primary-tier deployment |

The `legacy-lidar-rev1-compute` row illustrates a realistic operational state: shared and config-specific hazards remain valid, but an interaction hazard assessment requires re-verification — perhaps because a shared component was updated — and this status is tracked explicitly rather than silently assumed still valid, connecting directly to the safety case re-validation triggers described under safety case development.

### Reconfiguration-Time Risk: The Act of Changing Configuration Itself

Beyond assessing risk for each static configuration, modular hardware introduces a distinct hazard category: **risk during the reconfiguration process itself** — a robot mid-swap between end-effectors, or briefly running with a sensor suite the software has not yet recognized, occupies a transient state that a purely static per-configuration analysis does not cover.

```mermaid
flowchart TD
    A[Configuration Change Initiated] --> B[Robot in Transient/Undefined State]
    B --> C{Reconfiguration-Aware Safe State Defined?}
    C -- No --> D[Undefined Behavior Risk During Transition]
    C -- Yes --> E[Robot Enters Explicit Reconfiguration-Safe Mode]
    E --> F[Non-Reconfiguring Subsystems Continue Safely]
    E --> G[Configuration Detection/Validation Before Resuming Normal Operation]
    G --> H{New Configuration Recognized and Assessed?}
    H -- Yes --> I[Resume Normal Operation Under New Configuration's Risk Profile]
    H -- No --> J[Remain in Safe Mode, Alert Operator - Unrecognized Configuration]
```

The `H -- No` branch is a critical safety property specific to reconfigurable hardware: a robot that detects an unrecognized or unassessed hardware combination must not silently proceed under the risk assumptions of whatever configuration it was last validated against, since those assumptions may not hold for hardware the system cannot positively identify — this connects to the compatibility matrix concept described under rollback and versioning strategies, here applied to hardware identity rather than software version.

### Automated Configuration Detection and Risk Profile Selection

Given the safety stakes of applying the wrong risk profile to a given hardware configuration, mature modular systems implement automated configuration detection rather than relying on operator-reported configuration state, which is subject to human error:

```python
class ConfigurationRiskManager:
    def on_hardware_reconfiguration_detected(self, detected_modules):
        config_id = self.identify_configuration(detected_modules)
        if config_id is None:
            self.enter_unrecognized_configuration_safe_mode()
            self.alert_operator("Unrecognized hardware configuration detected")
            return
        risk_profile = self.risk_assessment_matrix.get(config_id)
        if risk_profile is None or risk_profile.status != "current":
            self.enter_unassessed_configuration_safe_mode()
            self.alert_operator(f"Configuration {config_id} lacks current risk assessment")
            return
        self.apply_risk_profile(risk_profile)
        self.resume_normal_operation()
```

Requiring the risk profile's status to be explicitly `"current"` — not merely present in the matrix at all — enforces the re-verification discipline from the matrix table above at the point of actual operational consequence, rather than leaving matrix currency as a purely administrative bookkeeping concern disconnected from runtime behavior.

### Severity and Likelihood Reassessment Across Configurations

The formal risk equation introduced under safety case development, $R = S \times L$, must be reassessed per configuration rather than assumed constant, since both severity and likelihood terms can shift meaningfully with hardware changes:

$$R_{config} = S_{config} \times L_{config}$$

A change in end-effector can alter $S$ directly (a suction gripper failure mode differs in severity from a parallel gripper's pinch hazard), while a change in sensor suite can alter $L$ (a lower-resolution sensor suite may increase the likelihood of an undetected obstacle, even though the collision severity itself is unchanged) — treating $R_{config}$ as a single value carried across all configurations conflates these genuinely distinct risk profiles into one, obscuring exactly the configuration-dependent variation this analysis exists to surface.

### Integration With the Broader Verification Stack

Risk assessment findings for modular hardware feed directly into the tiered testing strategy established under continuous regression testing across modular configurations: a configuration's assigned risk tier should inform, not merely coexist alongside, its regression test tier assignment — a configuration carrying elevated identified risk (e.g., a novel interaction hazard not yet fully mitigated) warrants primary-tier testing cadence regardless of its actual fleet deployment volume, since testing prioritization purely by deployment popularity would systematically under-test exactly the newer, less-understood, and potentially higher-risk configurations.

### Common Pitfalls

- **Assessing risk once against a reference configuration and assuming coverage for all variants**: this is the foundational failure mode the entire topic addresses — a risk assessment performed against one configuration provides no formal assurance about hazards specific to, or arising from interactions unique to, other supported configurations.
- **Analyzing modules only in isolation, missing interaction hazards**: a rigorous per-module hazard analysis that never considers configuration *combinations* will systematically miss hazards that only emerge from composition, such as sensor occlusion by a specific end-effector's operating envelope.
- **No defined safe behavior for unrecognized hardware configurations**: allowing the system to proceed under a default or previously-cached risk profile when it cannot positively identify its current hardware configuration risks applying stale or simply incorrect risk assumptions to genuinely novel hardware.
- **Treating reconfiguration-time transient risk as out of scope**: focusing risk assessment exclusively on steady-state operation within a recognized configuration, while neglecting the transient period during the reconfiguration process itself, leaves an operationally real hazard window entirely unaddressed.

**Related Topics:**

- Configuration matrix design shared between regression testing and risk assessment
- Interaction hazard identification via HAZOP applied to module combinations
- Automated hardware configuration detection and unrecognized-configuration safe modes
- Severity and likelihood reassessment across a modular hardware configuration space
- Reconfiguration-time transient risk and safe-state transition design
- Risk-tier-informed prioritization of regression and HIL testing cadence