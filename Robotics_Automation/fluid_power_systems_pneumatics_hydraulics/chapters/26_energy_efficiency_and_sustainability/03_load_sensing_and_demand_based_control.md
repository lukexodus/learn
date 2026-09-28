## Load Sensing and Demand Based Control


### Overview

Load sensing and demand-based control encompass a family of hydraulic circuit design strategies that continuously match pump output flow and/or pressure to the actual instantaneous demand of the connected actuators, rather than supplying constant maximum flow and pressure regardless of need. These strategies directly target the relief valve dumping and unnecessary pressure-margin losses that represent the largest controllable energy loss category in many fixed-displacement, fixed-pressure hydraulic circuits.

### Fundamental Concept: Demand-Following Supply

**Key Points**

- Rather than a fixed-displacement pump delivering constant flow at a fixed relief-valve-limited pressure regardless of what the circuit's actuators currently require, a demand-based control strategy senses the actual flow and/or pressure requirement of the active actuator(s) and adjusts pump output accordingly.
- This eliminates or substantially reduces the two primary sources of throttling loss in a conventional fixed-displacement circuit: excess flow dumped across the relief valve when actuator demand is less than pump output, and unnecessary pressure margin maintained at all times regardless of the current load's actual pressure requirement.
- Demand-based control is most valuable in circuits with multiple actuators operating at different times or under different load conditions, or in circuits where a single actuator's flow/pressure requirement varies significantly across its operating cycle.

### Load Sensing (LS) Pump Control

**Key Points**

- A load-sensing variable-displacement pump uses a pilot signal, typically derived from the pressure drop across a metering orifice (often within the directional control valve itself) that represents actual load-induced pressure, to continuously adjust pump displacement so that pump output pressure tracks slightly above the actual load pressure requirement (a fixed differential, commonly in the range of 15-25 bar above load pressure, maintained by the LS compensator).
- This means the pump delivers only the flow the actuator is currently accepting, at only the pressure the current load actually requires (plus the small fixed margin), rather than constant maximum flow at constant maximum pressure.
- **Load-sensing compensator mechanism**: The pump's displacement control mechanism (typically integrated with the pump's pressure compensator) responds to the differential between pump outlet pressure and the sensed load-signal pressure, stroking the pump to whatever displacement maintains that target differential — as load pressure rises, the compensator allows pump pressure to rise correspondingly; as actuator flow demand drops, the compensator reduces pump displacement to match.

### Load Sensing Circuit Operation

**Key Points**

- The load-sensing signal line (a dedicated pilot line, distinct from the main working lines) carries the sensed load pressure signal from the actuator's metering point back to the pump's compensator, typically routed through a shuttle valve arrangement in multi-actuator circuits to select and transmit the highest current load-pressure signal among all active actuators.
- In a multi-actuator load-sensing circuit, the pump responds to whichever actuator currently demands the highest pressure, while flow dividers or the inherent characteristics of the metering orifices at each valve section allow proportional flow sharing among simultaneously operating actuators.
- **Standby/idle condition**: When no actuator is being commanded (all directional valves centered), the load-sensing signal drops to a minimal or zero value, causing the pump to destroke to a minimal standby flow/pressure condition, substantially reducing idle power consumption compared to a fixed-displacement pump that continues dumping full flow across the relief valve during idle periods.

### Load Sensing System Diagram

```mermaid
flowchart TD
    A[Load-Sensing Variable Displacement Pump] --> B[Main System Pressure Line]
    B --> C[Directional Control Valve with Metering Orifice]
    C --> D[Actuator]
    D --> E[Load Pressure Sensed at Metering Point]
    E --> F[LS Signal Line - Shuttle Valve if Multiple Actuators]
    F --> G[Pump Compensator]
    G -->|Adjusts Displacement to Maintain Fixed Margin Above LS Signal| A

    H[Actuator Demand Increases] --> E
    I[Actuator Demand Decreases] --> E
    E -->|Signal Change| G
```

### Pressure Compensation vs. Load Sensing: Distinguishing the Concepts

**Key Points**

- A **pressure-compensated (PC)** pump alone limits maximum system pressure by destroking as pressure approaches a fixed compensator setting, preventing relief valve dumping when demand is low, but still operates at a fixed maximum pressure setting regardless of the actual load's true pressure requirement.
- A **load-sensing (LS)** pump adds the load-signal feedback on top of pressure compensation, allowing the pump to operate at a pressure that tracks the actual current load requirement (plus margin) rather than a single fixed maximum setting, capturing additional energy savings when the actual load pressure is well below the system's maximum rated pressure.
- [Inference] The energy efficiency benefit of load sensing over pressure compensation alone is most pronounced in applications where actual operating pressure varies significantly below the system's maximum rated pressure across the duty cycle, since a pure pressure-compensated (non-load-sensing) system still operates at its fixed maximum pressure setting even when the actual load requires much less, generating throttling loss across the valve metering that a load-sensing system would avoid by tracking the lower actual requirement.

### Flow Sharing and Priority in Multi-Actuator Load Sensing Circuits

**Key Points**

- **Proportional flow sharing**: Standard load-sensing circuits with multiple simultaneously operated actuators tend to share available pump flow proportionally based on each valve section's metering orifice sizing, which can result in a lower-pressure-demand actuator receiving reduced flow if pump capacity is fully committed to a higher-pressure-demand actuator elsewhere in the circuit — a phenomenon sometimes addressed through additional flow-sharing (LUDV or similar) valve technology in more advanced circuit designs.
- **Priority flow allocation**: Some load-sensing circuit designs incorporate priority valves ensuring a specific critical function (such as steering in a mobile hydraulic application) receives guaranteed flow ahead of other, lower-priority functions when total demand exceeds available pump capacity.

### Electronic Load Sensing and Electrohydraulic Control

**Key Points**

- Modern systems increasingly implement load-sensing-equivalent functionality electronically, using pressure transducers and flow/position sensors feeding a control system (rather than purely hydro-mechanical pilot signal lines) that commands an electrohydraulically actuated variable-displacement pump to track demand.
- Electronic implementations offer additional flexibility — programmable response characteristics, more sophisticated multi-actuator flow allocation algorithms, and integration with broader machine control systems — compared to purely hydro-mechanical load-sensing circuits, though at the cost of additional system complexity and dependence on the electronic control system's reliability.
- [Inference] The choice between hydro-mechanical and electronic load-sensing implementation is generally driven by the broader machine's existing control architecture and the specific flexibility/complexity trade-off the application demands, rather than one approach being universally superior; purely hydro-mechanical systems offer simplicity and independence from electronic control system availability, while electronic systems offer greater tuning flexibility and integration capability.

### Energy Savings Compared to Conventional Circuits

**Key Points**

- Compared to a fixed-displacement pump circuit relying on relief valve dumping for flow control, load-sensing circuits eliminate the throttling loss associated with excess flow disposal, since the pump only produces the flow currently being used.
- Compared to a fixed-pressure, pressure-compensated (non-load-sensing) circuit, a true load-sensing circuit additionally reduces the throttling loss associated with operating at a fixed maximum pressure when actual load pressure is lower, by tracking the actual load pressure plus a small margin instead.
- [Inference] Reported energy savings from converting a conventional fixed-displacement circuit to load-sensing control vary substantially by application, duty cycle, and the specific baseline circuit being compared against; a circuit with highly variable actuator demand and significant idle/dwell time will generally see more substantial savings than a circuit already operating near-continuously at close to maximum flow and pressure, where the opportunity for reduced throttling loss is inherently smaller.

### Design and Application Considerations

**Key Points**

- Load-sensing pumps and their associated valve technology (load-sensing-compatible directional control valves with integrated metering orifices and LS signal porting) carry higher initial component cost than simple fixed-displacement pump and standard directional valve combinations, consistent with the general lifecycle cost trade-off between higher initial investment and reduced ongoing energy cost.
- Load-sensing circuits require correctly matched components throughout — the pump's compensator response characteristics, the LS signal line routing and shuttle valve arrangement, and the metering valve design at each actuator — making load-sensing circuit design a more specialized engineering task than simple fixed-displacement circuit design.
- System response dynamics (how quickly the pump compensator responds to a sudden demand change) should be evaluated against the application's actual dynamic requirements, since compensator response characteristics affect achievable actuator acceleration and control smoothness, particularly relevant in applications requiring precise or rapid actuator response.

### Conclusion

Load sensing and demand-based control represent a sophisticated evolution beyond simple pressure compensation, continuously matching hydraulic pump output flow and pressure to actual real-time actuator demand rather than operating at a fixed maximum flow or pressure regardless of need. By eliminating both relief-valve-dumping losses and unnecessary pressure-margin throttling losses, load-sensing circuits deliver substantial energy efficiency improvements in applications with variable, multi-actuator, or intermittent demand profiles, at the cost of higher initial component investment and increased circuit design complexity compared to conventional fixed-displacement approaches.

**Related Topics**

- Sources of energy loss in fluid power systems
- Variable speed drive pumps and compressors
- Lifecycle cost considerations in design
- Pressure-compensated flow control valves
- Directional control valve technology and metering characteristics
- Electrohydraulic control systems