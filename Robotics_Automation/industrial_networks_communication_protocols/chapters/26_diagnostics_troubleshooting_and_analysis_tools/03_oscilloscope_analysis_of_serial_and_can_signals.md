## Oscilloscope Analysis of Serial and CAN Signals

### Overview

While most network troubleshooting in this chapter addresses Ethernet-based infrastructure, many industrial control systems still rely heavily on serial communication (RS-232, RS-485) and Controller Area Network (CAN) bus for device-level and field-level connectivity — particularly for legacy PLCs, sensors, motor drives, and vehicle/mobile equipment control systems. When protocol-level diagnostics (covered elsewhere in this chapter) and physical-layer cable testing (covered under Physical Layer Troubleshooting and Cable Testers) don't fully explain a fault, an oscilloscope provides direct visibility into the actual electrical signal — revealing voltage-level, timing, and signal-integrity issues invisible to any higher-layer diagnostic tool.

### Why Oscilloscope Analysis Matters for Serial/CAN Troubleshooting

**Key Points**

- **Below the protocol layer**: Protocol analyzers and packet captures (covered elsewhere in this chapter) interpret data *after* it has been successfully received and decoded; an oscilloscope examines the raw electrical waveform itself, revealing issues — marginal voltage levels, excessive noise, poor edge transitions — that cause intermittent decode failures without a protocol analyzer ever showing a clear root cause.
- **Diagnosing "it mostly works" faults**: Intermittent CAN bus errors or serial communication drops that don't correlate cleanly with any single device or cable segment are a classic case where oscilloscope analysis can reveal a marginal electrical condition (e.g., bus loading issues, termination problems, ground potential differences) that purely digital/protocol-level tools cannot diagnose.
- **Multi-drop bus complexity**: Unlike point-to-point Ethernet links, RS-485 and CAN are multi-drop bus topologies where multiple devices share the same physical medium — a fault introduced by any single device (a failing transceiver, incorrect termination) can degrade communication for every device on the bus, making electrical-level analysis valuable for isolating which specific node is responsible.

### RS-232 Signal Analysis

**Key Points**

- **Signal characteristics**: RS-232 uses single-ended, voltage-based signaling referenced to a common ground, typically with logic levels around ±3V to ±15V (mark/space), making it straightforward to probe directly with a standard oscilloscope.
- **Common oscilloscope checks**:
  - **Voltage levels**: Confirming transmitted signal swings reach valid logic levels — a marginal transmitter or excessive cable length/capacitance can cause voltage levels to degrade below reliable threshold, especially toward the higher baud rates or longer cable runs that push against RS-232's design limitations (traditionally specified for relatively short distances, around 15 meters at standard rates).
  - **Rise/fall time**: Slow edge transitions, often caused by excessive cable capacitance on longer runs, can cause bit errors at higher baud rates even when voltage levels appear nominally correct.
  - **Start/stop bit timing**: Verifying actual bit timing against the configured baud rate, revealing clock drift or mismatched baud rate configuration between communicating devices.
- **Common root causes revealed**: Cable runs exceeding practical distance/capacitance limits for the configured baud rate, a failing or marginal UART/transceiver chip, or ground potential differences between devices on different power circuits (a particular risk in industrial environments with significant equipment grounding, where RS-232's single-ended, ground-referenced design is especially vulnerable).

### RS-485 Signal Analysis

**Key Points**

- **Differential signaling**: Unlike RS-232, RS-485 uses differential signaling (A/B or D+/D− pair), where the signal is the *voltage difference* between two conductors rather than a voltage relative to ground — providing substantially better noise immunity, which is precisely why RS-485 (rather than RS-232) is the common choice for longer industrial field-bus runs.
- **Key oscilloscope technique — differential measurement**: Properly analyzing RS-485 requires a differential probe (or two single-ended probes used in math/difference mode) measuring the A-minus-B voltage, since probing either conductor alone relative to ground can show a seemingly valid signal that doesn't reflect what the actual differential receiver sees.
- **Common checks**:
  - **Differential voltage swing**: Confirming the A/B voltage difference reaches a valid level (typically requiring at least a few hundred millivolts of difference for reliable detection, per the RS-485 standard) at every node on the bus, since voltage can attenuate across a long multi-drop run.
  - **Termination verification**: Observing signal reflections (visible as ringing or overshoot on the waveform) that indicate missing or incorrect termination resistance at the bus ends — a very common RS-485 field fault, since proper termination (typically 120Ω resistors at both physical ends of the bus, and only the ends) is often misconfigured during installation or modified during later additions to the bus.
  - **Bus loading issues**: Excessive reflection or signal degradation when too many devices are connected, or when stub lengths (short branches off the main bus run) exceed recommended limits — visible as distorted waveform edges that an oscilloscope can reveal even when protocol-level symptoms are merely "intermittent errors" with no clear pattern.
- **Common root causes revealed**: Missing/incorrect termination (by far one of the most frequent RS-485 field issues), excessive bus length or node count beyond specification, ground loop interference, or a failing transceiver on one specific node degrading signal quality for the entire bus.

### CAN Bus Signal Analysis

**Key Points**

- **Differential signaling with recessive/dominant states**: CAN uses differential CAN_H/CAN_L signaling, where a "recessive" bus state (logical 1) has both lines near a common voltage (typically around 2.5V on each, near-zero differential), and a "dominant" state (logical 0) pulls CAN_H higher and CAN_L lower, creating a differential voltage — any node can drive the bus dominant, which is fundamental to CAN's bitwise arbitration mechanism.
- **Key oscilloscope checks**:
  - **Dominant/recessive voltage levels**: Confirming both the recessive baseline voltage and the dominant differential swing meet specification at each node — degraded dominant-state voltage often indicates a bus loading or termination issue.
  - **Termination verification**: Like RS-485, CAN bus requires termination (typically 120Ω) at each physical end of the bus; missing or duplicate termination resistors are a frequent and easily oscilloscope-visible root cause of bus errors, often appearing as excessive ringing on signal edges.
  - **Bit timing and edge quality**: Examining individual bit edges for excessive ringing, slow transitions, or timing that doesn't align with the configured bus bit rate — contributing factors to the CRC/stuff-bit errors that would otherwise only be visible indirectly through elevated error-frame counts reported by a CAN-aware protocol analyzer.
  - **Common-mode noise**: Since CAN's noise immunity relies on the differential nature of the signal, examining both CAN_H and CAN_L relative to ground (in addition to the differential measurement) can reveal common-mode noise from nearby EMI sources that, if severe enough, can still degrade differential signal integrity.
- **Common root causes revealed**: Missing/incorrect/duplicate bus termination, a faulting transceiver on one specific node degrading the entire bus (requiring systematic node-by-node isolation, since a single bad node can cause bus-wide symptoms), ground potential differences across a distributed bus spanning multiple pieces of equipment, or EMI coupling from nearby high-power industrial equipment.

### Using an Oscilloscope to Isolate a Faulty Node on a Shared Bus

```mermaid
flowchart TD
    A[Bus-Wide Intermittent Errors Reported] --> B[Measure Differential Signal at Bus Midpoint]
    B --> C{Signal Quality Degraded Bus-Wide?}
    C -->|Yes - consistent degradation everywhere| D[Check Termination at Both Bus Ends]
    C -->|No - degradation near one specific node| E[Isolate Suspect Node]
    D --> F{Termination Correct?}
    F -->|No| G[Correct Termination - Resolve]
    F -->|Yes| H[Check for Excessive Node Count / Stub Length]
    E --> I[Disconnect Suspect Node, Re-test Bus]
    I --> J{Bus Signal Quality Restored?}
    J -->|Yes| K[Faulty Node Confirmed - Replace/Repair]
    J -->|No| B
```

- This process mirrors the structured troubleshooting methodology established earlier in this chapter — form a specific theory (e.g., "Node 4's transceiver is degrading the bus"), test it with the smallest disruptive action possible (temporarily isolating that single node), and verify the result before concluding.
- **Caution on live bus disconnection**: Removing a node from an active CAN or RS-485 bus during troubleshooting is itself a disruptive action with potential process-safety implications if the bus carries control-relevant data — this step should follow the same change-control consideration discussed under Structured Troubleshooting Methodology, scheduled during an appropriate window rather than performed casually on a live production bus.

### Oscilloscope Selection Considerations for Field Use

| Consideration | Relevance to Serial/CAN Troubleshooting |
| --- | --- |
| Bandwidth | Should comfortably exceed the signal's fundamental frequency and harmonics; most serial/CAN work is well within the range of common handheld/portable scopes (tens of MHz range is typically ample) |
| Differential probe capability | Essential for accurate RS-485/CAN measurement; single-ended probing alone can mislead |
| Portability and battery operation | Field troubleshooting in industrial environments often requires a portable, battery-powered scope rather than a bench instrument tied to a lab |
| Isolated/floating inputs | Important safety consideration when probing signals referenced to different ground potentials across distributed industrial equipment, reducing ground-loop risk to both the technician and the equipment |
| Protocol decode overlay | Many modern oscilloscopes offer built-in CAN/RS-232/RS-485 protocol decode, overlaying decoded bus traffic directly on the waveform — bridging electrical-layer and protocol-layer analysis in a single tool |

[Unverified] Specific oscilloscope models and their protocol-decode feature sets vary significantly across manufacturers and price points; selection should be validated against the specific protocols and bus speeds in use at a given facility rather than assumed from general specifications alone.

### Worked Example: Diagnosing Intermittent CAN Bus Errors

**Example**

A facility reports intermittent communication errors on a CAN bus connecting several motor drive controllers, with no clear pattern of which device is affected.

1. **Initial check**: Protocol-level diagnostics (via the CAN-aware tooling discussed elsewhere in this chapter) show elevated error-frame counts bus-wide, but no single node consistently correlates with the errors — consistent with a shared bus-level issue rather than a single failing end device.
2. **Oscilloscope measurement**: Differential voltage measurement at the bus midpoint reveals excessive ringing on signal edges during dominant-to-recessive transitions, a classic termination-related signature.
3. **Theory testing**: Physical inspection locates two termination resistors at one end of the bus (rather than the correct single 120Ω termination) — likely added incorrectly during a later equipment addition without reviewing the original bus design.
4. **Resolution**: The duplicate termination is removed, restoring correct bus-end termination; a follow-up oscilloscope measurement confirms the ringing is eliminated and signal edges show clean, well-defined transitions.
5. **Verification**: Protocol-level error-frame counts return to baseline over an extended observation period, confirming resolution — and the finding (duplicate termination from an undocumented prior modification) is documented, reinforcing the configuration management discipline covered under Configuration Management and Backup, extended here to field-bus physical configuration rather than just network device settings.

### Conclusion

Oscilloscope analysis provides the deepest level of diagnostic visibility available for serial (RS-232, RS-485) and CAN bus communication — revealing voltage-level, timing, and signal-integrity conditions that protocol-level tools can only observe indirectly through elevated error counts. Particularly for RS-485 and CAN's shared, multi-drop bus topologies, correct use of differential measurement technique and systematic node-isolation methodology — applying the same structured troubleshooting discipline established earlier in this chapter — allows technicians to pinpoint termination faults, failing transceivers, and EMI-related signal degradation that would otherwise remain frustratingly intermittent and hard to diagnose through protocol analysis alone.

**Next Steps / Related Topics**

- Structured Troubleshooting Methodology (the systematic framework applied to electrical-layer isolation)
- Physical Layer Troubleshooting and Cable Testers (complementary techniques for Ethernet-based physical layer)
- Packet Capture and Protocol Analysis Tools
- RS-485 and CAN bus termination and topology design best practices
- EMI mitigation and grounding practices for industrial field-bus wiring
- Predictive Maintenance for Network Infrastructure (trend-based monitoring of bus error-frame rates)