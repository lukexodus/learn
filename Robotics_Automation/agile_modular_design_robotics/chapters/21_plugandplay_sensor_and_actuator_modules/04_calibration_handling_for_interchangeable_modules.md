## Calibration Handling for Interchangeable Modules


### Overview

Calibration handling refers to how a modular robotic system stores, applies, and manages the correction data needed to convert a module's raw sensor readings or actuator commands into physically accurate values. In an interchangeable module architecture, calibration is a distinct and often underestimated challenge: because a module can be swapped for a physically different unit at any point in the system's service life, the calibration data must remain correctly associated with the specific physical hardware currently installed — not with the module's position, slot, or type in the abstract. A mismatch here is a particularly insidious class of fault, since the system continues to operate and produce data, but that data is silently inaccurate.

### The Core Challenge: Calibration Follows the Physical Unit

**Key Points**

- Every physical sensor or actuator has manufacturing-level variation — sensor offset, gain, non-linearity, encoder zero-position, thermal drift coefficients — that differs from unit to unit even within the same product/model number, which is precisely why calibration is necessary in the first place.
- If calibration data is associated with a module's *position* in the system (e.g., "Joint 3's calibration") rather than the *specific physical unit* currently occupying that position, swapping in a different physical unit at Joint 3 without updating the associated calibration silently applies the wrong correction data, producing systematically incorrect (but plausible-looking) sensor readings or actuator behavior.
- This risk is unique to, and amplified by, interchangeable module architectures — a fixed, non-modular system calibrated once at final assembly does not face this ongoing re-association problem, since the physical hardware never changes after calibration.

### Where Calibration Data Should Live

#### On-Module Storage (Recommended for Field-Swappable Modules)

**Key Points**

- Storing calibration coefficients directly on the module's own non-volatile memory (the same EEPROM/flash used for self-identification data) ensures the calibration data physically travels with the unit — when the module is swapped, its correct calibration data is inherently present with no host-side lookup or re-association step required.
- This is the most robust approach against the "stale calibration" failure mode described above, since there is no separate host-side record that can fall out of sync with which physical unit is actually installed.
- Tradeoff: requires additional non-volatile memory and read/write logic on every module, and the calibration write process (typically performed once during module manufacturing/factory calibration) must be integrated into that module's own production test flow rather than the final system's assembly flow.

#### Host-Side Storage Keyed by Serial Number

- An alternative approach stores calibration data centrally (on the host controller or a connected database), indexed by the module's unique serial number (obtained via the self-identification mechanism) rather than by module position.
- This avoids requiring non-volatile memory on every module, but introduces a re-association dependency: the host must correctly read the currently-installed module's serial number and look up the matching calibration record *every time* a module is connected — a workflow that must be technically enforced (automated, not just documented as a manual technician step) to avoid the stale-calibration risk if a technician swaps a module without triggering recalibration or record lookup.
- **[Inference]** Host-side keyed storage is more appropriate when calibration data sets are large (e.g., a dense lookup table or a complex multi-parameter model) relative to the on-module memory budget, or when centralized fleet-wide calibration tracking/auditing is a system requirement; on-module storage is generally the more field-service-robust default when feasible.

### Calibration Data Structure and Content

| Calibration Type | Typical Data Stored | Applied To |
| --- | --- | --- |
| Offset/bias correction | Additive constant(s) | Sensors with non-zero output at zero physical input |
| Gain/scale correction | Multiplicative factor(s), sometimes per-range | Sensors with non-unity output-to-input ratio |
| Linearity/polynomial correction | Polynomial coefficients | Sensors with known non-linear response curves |
| Zero-position/reference offset | Angular or positional offset value | Actuators/encoders needing a defined mechanical zero reference |
| Thermal compensation | Temperature coefficient(s) | Sensors/actuators with characterized thermal drift behavior |
| Cross-axis coupling correction | Coupling coefficient matrix | Multi-axis sensors (e.g., 6-axis force/torque) with inter-axis crosstalk |

A generic correction applying offset and gain to a raw sensor reading follows the form:

$$V_{corrected} = G \times (V_{raw} - V_{offset})$$

where $G$ is the calibrated gain coefficient and $V_{offset}$ is the calibrated zero-offset, both determined during the module's factory calibration process and stored alongside its identity data.

For multi-axis sensors with cross-axis coupling, a full correction may require a matrix transformation:

$$\vec{V}_{corrected} = \mathbf{C} \times (\vec{V}_{raw} - \vec{V}_{offset})$$

where $\mathbf{C}$ is a calibration coupling matrix specific to that physical unit, correcting for the fact that a force applied along one axis may produce a small but non-zero (and unit-specific) response on other measured axes.

### Calibration Workflow in a Modular System

```mermaid
flowchart TD
    A[Module manufactured] --> B[Factory calibration test performed]
    B --> C[Calibration coefficients written to on-module NVM]
    C --> D[Module identity + calibration data linked]
    D --> E[Module shipped/stocked as spare]
    E --> F[Module installed in robot - any position]
    F --> G[Host reads identity + calibration via self-ID mechanism]
    G --> H[Host applies correct calibration to raw readings automatically]
    H --> I{Module swapped later?}
    I -- Yes --> F
    I -- No --> J[Continue normal operation]
```

This workflow illustrates why on-module calibration storage integrates cleanly with the self-identification mechanisms: the identification query that retrieves vendor/product/serial data can, in the same read operation, retrieve the calibration record, since both are typically stored in the same onboard non-volatile memory structure.

### Recalibration and Drift Considerations

**Key Points**

- Factory calibration establishes initial accuracy, but many sensor types exhibit drift over time, temperature cycling, or mechanical stress (particularly relevant for force/torque and strain-based sensors in robotics), meaning a purely static, one-time calibration record may not remain accurate indefinitely.
- Systems requiring sustained high accuracy over a module's service life should define a recalibration policy — periodic recalibration against a known reference, either performed by the end user with a calibration fixture or requiring the module to be returned to the manufacturer/service center — and version the stored calibration record with a timestamp or calibration date so the host or a maintenance system can flag calibration data that has exceeded its validity period.
- **[Inference]** The appropriate recalibration interval and method depend entirely on the specific sensor technology's known drift characteristics and the application's accuracy requirements; this should be derived from the sensor's datasheet drift specifications and the system's accuracy tolerance, not assumed generically across all module types in a heterogeneous system.

### Handling Calibration Version Mismatches

- As with the standardized driver interface and self-identification schemes, the calibration data *format* itself should be versioned separately from the module's hardware revision, so that a host built against an older calibration data format can detect (rather than silently misparse) a module reporting a newer calibration format version it does not fully understand.
- **[Inference]** A defensible default behavior for an unrecognized calibration format version is to flag the module as needing attention (rather than either refusing to operate it entirely or, worse, applying no calibration and treating raw readings as if pre-corrected) — but the specific fallback behavior should be chosen based on the criticality of accurate readings from that module type to overall system safety and function.

### Design Recommendations for Interchangeable-Module Calibration

**Key Points**

- Default to on-module calibration storage for any module intended to be field-swappable, since it eliminates the re-association failure mode inherent to host-side, position-keyed calibration records.
- Integrate calibration data retrieval into the same self-identification read sequence used for vendor/product/serial data, rather than as a separate, easily-forgotten step in module integration logic.
- Version the calibration data format explicitly, and define clear, criticality-appropriate fallback behavior for version mismatches or missing calibration data — never silently proceed with uncalibrated raw data under the assumption that calibration succeeded.
- Where drift is a known characteristic of the sensor technology involved, store a calibration timestamp/date alongside the coefficients and define a recalibration policy appropriate to that sensor's characterized drift behavior and the application's accuracy needs.
- Include calibration validation as an explicit step in module hot-swap and cold-boot integration sequences (covered separately), confirming the calibration record loaded corresponds to a supported format and a non-expired validity period before the module is registered as active in the system.

**Next Steps**

- Self-identifying module concepts and the shared onboard NVM structure for identity plus calibration data
- Sensor drift characterization and recalibration interval determination methodologies
- Multi-axis force/torque sensor cross-axis coupling calibration techniques
- Calibration data format versioning and backward-compatibility handling
- Fleet-wide calibration tracking and auditing architectures for host-side keyed storage approaches