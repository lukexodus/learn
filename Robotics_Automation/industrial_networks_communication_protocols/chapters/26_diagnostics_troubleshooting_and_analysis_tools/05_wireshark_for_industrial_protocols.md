## Wireshark for Industrial Protocols

### Overview

Wireshark is the most widely used open-source packet analysis tool, and its extensible dissector architecture has made it a de facto standard for Ethernet-based industrial protocol troubleshooting and security analysis — the specific tool most commonly meant when the general protocol analyzer discipline introduced under Protocol Analyzers and Bus Monitors is applied in practice. Its combination of broad industrial protocol dissector support, a mature filtering language, and zero licensing cost has made it a staple in both ICS troubleshooting and the passive reconnaissance phase of security assessments.

### Wireshark Architecture Relevant to ICS Use

**Key Points**

- **Capture engine**: Wireshark relies on an underlying packet-capture library (libpcap on Linux/macOS, Npcap on Windows) to receive raw frames from a network interface — typically connected to a SPAN/mirror port for passive capture, consistent with the passive-first methodology established under Protocol Analyzers and Bus Monitors and Security Auditing and Penetration Testing in ICS Environments.
- **Dissector framework**: Each supported protocol has a dissector — a module that parses raw bytes into structured, named fields. Wireshark ships with built-in dissectors for several industrial protocols and supports additional ones via plugins, with the dissector determining how much protocol-specific detail is visible versus raw hex.
- **Display filter engine**: Wireshark's filter syntax allows precise isolation of specific protocol fields and values (e.g., filtering to only Modbus exception responses), distinct from capture filters (applied during capture itself, using a different and more limited syntax based on BPF).

### Built-In and Plugin-Based Industrial Protocol Dissectors

| Protocol | Wireshark Support | Notes |
| --- | --- | --- |
| Modbus/TCP | Built-in dissector | Decodes function codes, unit ID, register/coil addresses, exception codes |
| DNP3 | Built-in dissector | Decodes application layer objects, function codes, internal indication (IIN) flags |
| EtherNet/IP (CIP) | Built-in dissector | Decodes encapsulation header, CIP services, class/instance/attribute paths |
| PROFINET | Built-in dissector | Decodes cyclic real-time data and context/alarm frames |
| IEC 61850 (GOOSE/MMS/SV) | Built-in dissector | Decodes GOOSE dataset values, MMS services, Sampled Values |
| S7comm (Siemens) | Community/plugin dissector | Decodes Siemens S7 PLC communication, widely used though not always part of every default build |
| BACnet | Built-in dissector | Building automation protocol, occasionally relevant in facility/OT-adjacent environments |

[Unverified] Exact built-in dissector availability varies by Wireshark version and build; some industrial protocol dissectors are included by default in current releases while others require separately maintained plugins — practitioners should verify current dissector availability against the specific Wireshark version deployed rather than assume universal built-in support, particularly for less mainstream or vendor-specific protocols.

### Practical Capture Setup for ICS Networks

```mermaid
flowchart TD
    A[Identify Target Traffic Segment] --> B[Configure SPAN/Mirror Port on Switch]
    B --> C[Connect Capture Laptop to Mirror Port]
    C --> D[Verify Capture Interface Receives Expected Traffic]
    D --> E[Apply Capture Filter to Limit Scope if Needed]
    E --> F[Start Capture]
    F --> G[Apply Display Filters for Protocol-Specific Analysis]
    G --> H[Export/Save Capture for Documentation]
```

- **SPAN/mirror port configuration**: As established under Security Auditing and Penetration Testing in ICS Environments, passive capture via a switch's mirror port avoids introducing any additional traffic onto the live network — the preferred approach for capturing on production ICS segments.
- **Capture filter scoping**: On a busy segment, applying a capture filter (e.g., limiting to a specific host pair or port) before capture begins reduces file size and avoids inadvertently capturing unrelated or sensitive traffic beyond the scope of the investigation — an important practical and data-minimization consideration.
- **Minimizing capture duration and scope**: Consistent with the "smallest, least disruptive test" principle from Structured Troubleshooting Methodology, capture sessions should be scoped to the minimum time and traffic needed to diagnose the issue at hand, rather than broad, prolonged captures that generate excessive data and potential sensitive-information exposure.

### Useful Display Filter Examples for Industrial Protocols

**Key Points**

- `modbus` — isolates all Modbus traffic in a mixed capture, a common first step when troubleshooting on a segment carrying multiple protocols.
- `modbus.func_code == 3` — isolates Modbus Read Holding Registers requests specifically, useful when investigating a specific polling operation.
- `modbus.exception_code` — isolates frames containing a Modbus exception response, immediately surfacing error conditions without manually scanning every frame, directly supporting the exception/error-response analysis technique described under Protocol Analyzers and Bus Monitors.
- `dnp3.al.func` — filters DNP3 traffic by application-layer function code.
- `cip.service` — filters EtherNet/IP traffic by CIP service code.
- `ip.addr == <device-IP> && tcp.port == 502` — isolates all Modbus/TCP traffic to/from a specific device, a typical starting filter when investigating a single suspect PLC or HMI.

**Example**

Investigating intermittent Modbus timeouts (continuing the scenario introduced under Protocol Analyzers and Bus Monitors), an analyst applies the filter `ip.addr == 192.168.10.20 && modbus` to isolate traffic to/from the affected PLC, then adds `modbus.exception_code` as a secondary check to quickly confirm whether any exception responses are present — in this case finding none, which (as in the referenced worked example) redirects investigation toward a lower OSI layer rather than a protocol-configuration issue.

### Statistical and Visualization Tools Within Wireshark

**Key Points**

- **Conversations view**: Summarizes all communicating host pairs, protocols, and traffic volume — a quick way to confirm which devices are actually communicating on a segment, complementing the asset-communication baselining discussed under NetFlow, sFlow, and IPFIX, though at a much more granular, packet-level detail than flow-based tools typically provide.
- **I/O graphs**: Visualizes traffic volume or a specific filtered metric (e.g., Modbus exception frequency) over the capture's time span, useful for correlating a protocol-level anomaly against a specific time window — directly supporting the timing-correlation techniques described under Protocol Analyzers and Bus Monitors.
- **Expert Information**: Wireshark's built-in analysis that flags protocol anomalies, malformed packets, or retransmissions automatically, which can quickly surface issues the analyst might otherwise need to find manually frame-by-frame.
- **Follow TCP Stream**: For TCP-based industrial protocols (Modbus/TCP, DNP3 over TCP, EtherNet/IP), reconstructs the full bidirectional conversation in sequence — useful for understanding a complete request/response exchange in context rather than examining individual frames in isolation.

### Security and Operational Considerations

**Key Points**

- **No native encryption support needed for legacy protocols**: Because most legacy industrial protocols (Modbus, classic DNP3, EtherNet/IP) transmit in cleartext, Wireshark decodes them directly without any additional configuration — convenient for troubleshooting, but a reminder of the protocol-level security weakness also relevant to the security assessment context discussed under Security Auditing and Penetration Testing in ICS Environments.
- **TLS-secured variants**: Newer secure variants of some industrial protocols (e.g., DNP3 Secure Authentication, MQTT over TLS as used in some IIoT contexts) require the appropriate decryption keys configured within Wireshark to decode payload content — without them, Wireshark can still show transport-layer metadata but not the encrypted application payload.
- **Capture file handling and sensitivity**: As noted under Protocol Analyzers and Bus Monitors, saved capture files (.pcap/.pcapng) can contain process data, configuration details, and potentially credentials — captures should be stored, shared, and eventually deleted according to the same access-control discipline applied to other sensitive diagnostic and configuration data.
- **Resource consumption on constrained capture hardware**: Extended captures on high-volume segments can consume significant memory and disk space; using capture filters and ring-buffer file rotation (splitting a long capture into multiple bounded files) helps manage resource use during extended diagnostic sessions.

### Extending Wireshark for Proprietary or Unsupported Protocols

**Key Points**

- **Lua-based custom dissectors**: Wireshark supports custom dissectors written in Lua, allowing an organization to build decode support for a proprietary or vendor-specific protocol not covered by any built-in or community dissector — a relevant option for facilities with legacy or custom industrial protocols lacking mainstream tool support.
- **Community and vendor-contributed plugins**: Beyond the built-in dissector set, a broader ecosystem of community- and vendor-maintained dissector plugins exists for additional industrial and automation protocols; verifying a plugin's currency and accuracy against known-good reference traffic (as cautioned under Protocol Analyzers and Bus Monitors) remains good practice before relying on it for a critical investigation.

### Worked Example: Using Wireshark During a Segmentation Validation Check

**Example**

Continuing the segmentation validation scenario introduced under Security Auditing and Penetration Testing in ICS Environments, an auditor uses Wireshark on a SPAN port mirroring the Level 3 historian switch:

1. **Broad capture**: An initial unfiltered capture confirms general traffic patterns on the segment.
2. **Protocol isolation**: Applying the filter `modbus` unexpectedly reveals Modbus/TCP traffic sourced from an enterprise-subnet IP address communicating directly with a Level 2 HMI — traffic that, per the documented architecture, should not be traversing this segment at all.
3. **Conversation confirmation**: Using the Conversations view confirms this is a sustained, repeated communication pattern rather than a single anomalous packet, ruling out a one-off testing artifact and indicating a genuine, ongoing segmentation gap.
4. **Documentation**: The capture (appropriately scoped and access-controlled per the sensitivity considerations above) is retained as supporting evidence for the audit finding, directly feeding into the firewall rule remediation described in the original worked example under Security Auditing and Penetration Testing in ICS Environments.

### Conclusion

Wireshark's extensible dissector framework, mature filtering and statistical tools, and broad built-in support for industrial protocols make it the most commonly deployed protocol analysis tool for both operational troubleshooting and security assessment in ICS environments. Used predominantly through passive SPAN-port capture, with careful attention to capture scope and the sensitivity of resulting trace files, Wireshark bridges the gap between raw network traffic and the protocol-specific detail — function codes, addresses, exception responses — needed to drive the structured troubleshooting and security auditing methodologies established throughout this material.

**Next Steps / Related Topics**

- Protocol Analyzers and Bus Monitors (the general discipline Wireshark implements for Ethernet-based protocols)
- Structured Troubleshooting Methodology (the framework Wireshark findings feed into)
- Security Auditing and Penetration Testing in ICS Environments (passive capture methodology overlap)
- Oscilloscope Analysis of Serial and CAN Signals (complementary electrical-layer tooling for non-Ethernet protocols)
- Modbus, DNP3, and EtherNet/IP protocol deep-dives covering function codes and addressing structures
- Writing custom Lua dissectors for proprietary industrial protocols