## Migrating Legacy S5 and S7-300/400 Programs


### Overview

Many installed Siemens automation systems still run on **SIMATIC S5** (AG-95U, AG-115U, AG-135U, AG-155U; STEP 5 programming language) or **SIMATIC S7-300/S7-400** (programmed in STEP 7 Classic V5.x). Both families have reached or are approaching the end of their product lifecycle. Migration means moving the application to a current platform, typically **SIMATIC S7-1500** (or S7-1200 for small systems) programmed in **TIA Portal**, and often modernizing I/O (PROFIBUS to PROFINET) and HMI (WinCC Classic/ProTool to WinCC Unified or Comfort/Advanced).

Lifecycle dates, spare-part availability, and product phase-out announcements change over time. Verify current status in the Siemens Industry Online Support (SIOS) product lifecycle information before planning.

**Key Points**

- S5 to S7 migration is a language, hardware, and I/O conversion. S7-300/400 to S7-1500 is primarily a project, library, and addressing conversion within the same instruction family.
- Automated conversion tools cover a portion of the code. Manual rework, testing, and validation typically account for the majority of effort.
- Migration is a good moment to clean up architecture, document the process, and improve cybersecurity.
- Downtime constraints often decide between a "big bang" cutover and a phased approach.

### Migration Paths

| Source | Target | Typical Approach |
| --- | --- | --- |
| S5 (STEP 5) | S7-300/400 (STEP 7 Classic) | S5/S7 converter, then manual rework |
| S5 (STEP 5) | S7-1500 (TIA Portal) | Convert to STEP 7 Classic first, then migrate; or re-engineer from functional description |
| S7-300 (STEP 7 V5.x) | S7-1500 (TIA Portal) | TIA Portal project migration, hardware replacement |
| S7-400 (STEP 7 V5.x) | S7-1500 / S7-1500H / S7-1500R/H | TIA Portal project migration; consider redundancy needs |
| S7-300/400 (small) | S7-1200 | Only if program size, communication, and performance fit |
| Any | Third-party or soft PLC | Full re-engineering; not covered by Siemens converters |

```mermaid
flowchart TD
    A["S5 (STEP 5)"] -->|"S5/S7 Converter"| B["S7-300/400 (STEP 7 V5.x)"]
    B -->|"TIA Portal project migration"| C["S7-1500 (TIA Portal)"]
    A -->|"Re-engineer from functional spec"| C
    B -->|"Small systems"| D["S7-1200 (TIA Portal)"]
    C --> E["Validation and cutover"]
    D --> E
```

### Migration Strategy and Planning

#### Phases

1. **Assessment and inventory**: hardware, software, I/O counts, communication, HMI, drives, special modules, documentation state.
2. **Strategy selection**: like-for-like, optimized, or full re-engineering.
3. **Preparation**: back up the original system, obtain missing source code, and archive documentation.
4. **Conversion**: automated conversion where possible.
5. **Manual rework**: fix unsupported instructions, timing-critical code, and addressing.
6. **Simulation and offline testing**: PLCSIM / PLCSIM Advanced.
7. **Factory acceptance test (FAT)** and, where possible, parallel operation.
8. **Cutover and commissioning**.
9. **Documentation and handover**.

#### Strategy Options

| Strategy | Description | Pros | Cons |
| --- | --- | --- | --- |
| Like-for-like | Convert with minimal logic changes | Fastest, lowest functional risk | Carries technical debt forward |
| Optimized | Convert, then refactor into structured blocks and UDTs | Better maintainability | More testing needed |
| Re-engineering | Rebuild from a functional specification | Cleanest result | Highest cost and risk; needs full process knowledge |

#### Inventory Checklist

- CPU type, firmware, memory size, and cycle time load
- Number and type of I/O modules (digital, analog, special function such as counters, positioning, closed-loop control)
- Fieldbus: PROFIBUS DP, MPI, Industrial Ethernet, PROFINET, AS-Interface, third-party gateways
- Global data (GD) communication, S7 connections, PUT/GET, FETCH/WRITE
- HMI/SCADA: ProTool, WinCC flexible, WinCC V7, third-party
- Drives and motion: MICROMASTER, MASTERDRIVES, SIMODRIVE, FM 350/351/353/354/355 modules
- Know-how protection, passwords, and missing source code
- Safety systems: F-CPUs and S7 Distributed Safety
- Redundant systems: S7-400H, S7-400FH
- Documentation state: as-built drawings, I/O lists, symbol tables, comments

### S5 Migration

#### S5 to S7 Concepts

STEP 5 programs are organized into block types that map roughly to STEP 7 blocks:

| STEP 5 | STEP 7 | Notes |
| --- | --- | --- |
| OB (Organization Block) | OB | Interrupt and cycle OBs differ; OB1 remains the main cycle |
| PB (Program Block) | FC | Function without memory |
| FB (Function Block) | FB | Requires instance DB in STEP 7 |
| SB (Sequence Block) | FC / FB | Typically re-implemented |
| DB (Data Block) | DB | Addressing and data types differ |
| DX (Extended Data Block) | DB | Merged into the DB model |

Instruction sets differ. STEP 5 has a stack-oriented ACCU-based model with two accumulators; STEP 7 (S7-300/400) also has ACCU1/ACCU2 (ACCU3/ACCU4 on S7-400), a status word, and address registers AR1/AR2.

#### S5/S7 Converter

The Siemens **S5/S7 Converter** (part of the STEP 7 option package) translates STEP 5 programs (.S5D files) into STEP 7 projects. Its conversion characteristics:

- Converts STL (statement list) code to STEP 7 STL. Ladder and function block diagram representations are generated from STL only where the resulting logic is representable.
- Maps STEP 5 operands (e.g., `E`, `A`, `M`, `T`, `Z`) to STEP 7 equivalents (`I`, `Q`, `M`, `T`, `C`).
- Flags unsupported or hardware-specific instructions (such as direct peripheral access tied to specific I/O addressing, and certain system-specific special functions) for manual rework.
- Produces conversion logs listing warnings and errors.

Conversion is version-dependent; verify the converter's availability and compatibility with your STEP 7 and TIA Portal version.

**Operand mapping examples**

| STEP 5 (German) | STEP 5 (International) | STEP 7 |
| --- | --- | --- |
| E 0.0 | I 0.0 | I 0.0 |
| A 4.0 | Q 4.0 | Q 4.0 |
| M 10.0 | F 10.0 | M 10.0 |
| T 1 | T 1 | T 1 |
| Z 1 | C 1 | C 1 |

The STEP 5 timer and counter models differ from STEP 7 in details such as time base and value format (BCD versus S5TIME). Retest all timer- and counter-dependent logic.

#### Typical S5 Manual Rework Items

- **Timer semantics**: S5 timers (`SI`, `SV`, `SE`, `SS`, `SA`) map to STEP 7 timer types (S_PULSE, S_PEXT, S_ODT, S_ODTS, S_OFFDT). Verify the time base and value loading.
- **Word and byte ordering**: STEP 5 word and double-word addressing may use a different byte order than S7 (which is big-endian in memory). Check any code that manipulates bytes within words.
- **Direct I/O access**: STEP 5 `L PY`/`T PY` and page-addressing (paged I/O via IM) must be re-mapped to S7 peripheral addressing (`PIB`, `PQB`) or replaced with process image access.
- **Interrupt handling**: Time-controlled and hardware interrupt OBs (OB 2 to OB 13 in S5 versus OB 10 to OB 40 in S7) need re-assigning.
- **Analog value handling**: Scaling, range, and format of analog modules differ; retest analog scaling logic.
- **Data block formats**: DX block addressing and dynamic DB creation (`G DB`, `GX`) have different semantics.
- **Special function modules**: Positioning, counting, and PID modules need functional equivalents (technology objects, integrated technology functions, or FM/TM modules).
- **Communication**: S5 SINEC L1 / H1 protocols and CP modules (CP 523, CP 143) map to PROFIBUS/Industrial Ethernet CPs and S7 or Open User Communication.

**Example: STEP 5 STL versus converted STEP 7 STL (illustrative)**

```plaintext
// STEP 5 (international mnemonics, illustrative)
      A     I 1.0
      A     I 1.1
      =     Q 4.0

// STEP 7 STL after conversion
      A     I 1.0
      A     I 1.1
      =     Q 4.0
```

Simple bit logic converts one-to-one. The challenge lies in hardware-dependent and accumulator/register-manipulating code.

### S7-300/400 to S7-1500 Migration

#### What Changes

| Aspect | S7-300/400 (STEP 7 V5.x) | S7-1500 (TIA Portal) |
| --- | --- | --- |
| Engineering tool | SIMATIC Manager, HW Config, NetPro | TIA Portal (unified project) |
| Addressing | Absolute and symbolic (global symbol table) | Symbolic, with optimized block access by default |
| Memory model | Standard (non-optimized) DBs | Optimized DBs by default; standard access also available |
| Languages | LAD, FBD, STL, SCL, GRAPH, S7-PLCSIM | LAD, FBD, STL (limited), SCL, GRAPH |
| Timers/counters | Address-based (T1, C1) | IEC timers/counters as instance DBs; legacy S7 timers available |
| Communication | MPI, PROFIBUS, S7 connections via NetPro | PROFINET, PROFIBUS via CM, S7 connections, OPC UA, Open User Comm |
| Security | Password protection, limited network security | Protection levels, secure communication, certificates, user management |
| Diagnostics | Diagnostic buffer, SFCs | Diagnostic buffer, web server, system diagnostics integrated |

#### TIA Portal Project Migration

TIA Portal can migrate STEP 7 V5.x projects into a TIA Portal project.

**Procedure**

1. In STEP 7 V5.x, ensure the project is consistent: **compile all blocks**, **check block consistency**, and resolve errors.
2. Remove or document unsupported hardware and unusual configurations.
3. Optionally, create an **archive** (`.zip`) of the original project.
4. In TIA Portal: **Project → Migrate project** and select the STEP 7 V5.x project.
5. Choose the migration scope: entire project or selected stations.
6. Review the **migration log** and check warnings.
7. Replace unsupported or obsolete hardware with equivalents (see the hardware mapping).
8. Replace the CPU: change the migrated CPU (for example, S7-300) to the target S7-1500 CPU.
9. Recompile and resolve errors.

The set of supported V5.x source versions is limited and depends on the TIA Portal version. Consult the TIA Portal documentation for supported source versions; older projects may need an intermediate upgrade step.

#### Common Migration Issues

- **Unsupported blocks and system functions**: Some legacy system functions (SFCs/SFBs) have no direct equivalent. Examples of areas requiring replacement: certain communication SFCs (`SFC 65-69` X_SEND/X_RCV family), old `SFB 12/13` BSEND/BRCV variants, and some diagnostic SFCs. Replace them with S7-1500 instruction equivalents.
- **STL usage**: S7-1500 supports STL but with restrictions. Some STL constructs, especially direct manipulation of address registers or accumulators, may not compile or may behave differently. Consider re-implementing in SCL or LAD.
- **Absolute addressing and indirect addressing**: Pointer-based (`P#`) and register-indirect addressing (`AR1`, `AR2`) conflict with optimized block access. Rework using ARRAY indexing, `PEEK/POKE`, or `ANY`/`VARIANT` data types.
- **`ANY` pointer usage**: S7-1500 uses `VARIANT` for generic parameter passing. Migration converts many `ANY` parameters, but manual verification is required.
- **Timers**: Legacy S5 timers (`S_ODT`) remain supported, but IEC timers (`TON`, `TOF`, `TP`) are the recommended standard.
- **Data type differences**: `DATE_AND_TIME` (DT) versus `DTL`, `S5TIME` retained, `STRING` length handling, and 64-bit types (`LREAL`, `LINT`) are new.
- **Retentive memory behavior**: Retentivity is configured differently (in DB and tag table settings rather than by CPU-wide memory areas).
- **Cycle and interrupt OB behavior**: OB priorities, cyclic interrupt OB numbering, and startup OB behavior vary; verify them.
- **Startup behavior and OB 100**: S7-1500 startup OBs differ (`OB 100` cold restart; no warm restart on S7-1500). Review initialization logic.

**Example: replacing a legacy indirect-addressing loop with SCL array indexing**

Legacy STL (pointer-based; illustrative):

```plaintext
      L     P#DBX 0.0
      LAR1
      L     10
next: T     #counter
      L     DBB [AR1,P#0.0]
      +     1
      T     DBB [AR1,P#0.0]
      +AR1  P#1.0
      L     #counter
      LOOP  next
```

Migrated SCL:

```pascal
FOR #i := 0 TO 9 DO
    "Data_DB".values[#i] := "Data_DB".values[#i] + 1;
END_FOR;
```

Here `"Data_DB".values` is an `ARRAY[0..9] OF Byte` in an optimized DB. Array indexing is safer, bounds-checked at runtime when enabled, and independent of physical byte layout.

**Example: replacing a legacy timer with an IEC timer**

```pascal
"TON_Instance"(IN := "StartButton",
               PT := T#5S,
               Q  => "DelayedOutput",
               ET => "ElapsedTime");
```

#### Hardware Mapping

| Legacy Component | Typical Replacement | Notes |
| --- | --- | --- |
| S7-300 CPU 315-2 DP | S7-1500 CPU (for example 1511/1513/1515) | Review memory, cycle time, and communication needs |
| S7-400 CPU 414/416 | S7-1500 CPU (1516/1517/1518) or S7-1500R/H | S7-400H redundancy maps to S7-1500R/H |
| S7-300 signal modules | S7-1500 modules, or ET 200MP / ET 200SP | Reuse existing S7-300 modules through an ET 200M interface where feasible |
| MPI | PROFINET / Ethernet | MPI is not available on S7-1500 |
| PROFIBUS DP master | CM 1542-5 (PROFIBUS) for S7-1500, or PROFINET-to-PROFIBUS gateway (IE/PB Link) | Keep existing PROFIBUS devices without rewiring |
| CP 343-1 / CP 443-1 | Integrated PROFINET interface, or CM 1543-1 |  |
| FM/CP special modules | Technology modules (TM), integrated technology objects | Evaluate functional equivalence |

Reusing the S7-300 I/O modules via an **ET 200M** distributed I/O station on PROFINET is a common intermediate step. It keeps the field wiring untouched while replacing the CPU.

```mermaid
flowchart LR
    subgraph OLD["Legacy System"]
        C1["S7-300 CPU"] --- I1["S7-300 I/O modules"]
        C1 --- MPI["MPI / PROFIBUS DP"]
    end
    subgraph NEW["Migrated System"]
        C2["S7-1500 CPU"] -->|"PROFINET"| ET["ET 200M with reused S7-300 modules"]
        C2 -->|"PROFINET"| ET2["ET 200SP (new I/O)"]
        C2 -->|"CM 1542-5 or IE/PB Link"| PB["Existing PROFIBUS devices"]
    end
    OLD -->|"Migration"| NEW
```

### Code Modernization During Migration

Optional but valuable refactoring steps after functional equivalence is proven:

- Replace global M-flags and absolute addresses with **tags** and **UDTs** (PLC data types).
- Convert repeated logic to **FBs with multi-instances**.
- Apply a naming convention (for example, prefixes for I/O, alarms, and states).
- Move to **optimized block access** for performance and memory efficiency, but check external access requirements (HMI, PUT/GET, third-party drivers).
- Replace address-based communication with **symbolic** and **OPC UA** access.
- Introduce structured programming with libraries (Library Types and Master Copies in TIA Portal).
- Use **version control** integration (for example, TIA Portal Multiuser Engineering, or external tools such as Git with export/import of XML/SimaticML [Inference: tooling support varies by TIA Portal version]).

**Caution**: Enabling optimized block access changes the internal layout of DBs. It breaks any external system reading DBs by absolute address (for example, S7comm-based third-party tools, older HMIs, or PUT/GET partners). Plan those interfaces first.

### HMI and Communication Migration

#### HMI

| Legacy | Target | Approach |
| --- | --- | --- |
| ProTool / ProTool/Pro | WinCC in TIA Portal | Migration tool available for many panels and versions; rework screens |
| WinCC flexible | WinCC Comfort/Advanced/Unified in TIA Portal | Project migration; verify tag connections and scripting |
| WinCC V7 (SCADA) | WinCC V8 / WinCC Unified / WinCC OA | Depends on scale; verify licensing and archive conversion |

Tag connections change when PLC symbols and DB access change. Always re-verify HMI-to-PLC tag bindings after migrating PLC code.

#### Communication

| Legacy | Modern Approach |
| --- | --- |
| MPI (programming, HMI) | Industrial Ethernet (PROFINET) |
| PROFIBUS DP | Keep via CM 1542-5 or migrate devices to PROFINET |
| S7 connections (NetPro) | S7 connections in TIA Portal (with PUT/GET enabled if needed), or OPC UA |
| Global Data (GD) communication | Replace with S7 connections, I-Device, or OPC UA |
| FETCH/WRITE (CP-based) | Open User Communication (TCP) or PUT/GET |
| Third-party ISO-on-TCP drivers | Requires PUT/GET permission; consider OPC UA for security |

### Safety and Redundancy Systems

- **S7 Distributed Safety** and **S7 F Systems** programs need a safety-aware migration. Safety programs are checked by checksum (collective signature) and require **re-validation and re-acceptance** after any change.
- Migrating fail-safe programs to **S7-1500F** uses the F-Library in TIA Portal (STEP 7 Safety). Do not assume automatic equivalence; verify with the certification and safety-lifecycle process (IEC 61508 / IEC 62061 / ISO 13849, depending on application).
- **S7-400H** redundant systems map to **S7-1500R/H**. Redundancy concepts (synchronization, switchover behavior) differ; retest the failover scenarios thoroughly.

### Testing and Validation

#### Test Levels

| Level | Tool | Purpose |
| --- | --- | --- |
| Unit testing | PLCSIM, PLCSIM Advanced, Test Suite | Validate individual blocks |
| Integration testing | PLCSIM Advanced with virtual networking, hardware-in-the-loop | Communication and I/O simulation |
| FAT | Test rig with real CPU and I/O | Functional acceptance |
| SAT / commissioning | On-site | Final verification with real process |
| Parallel run / shadow mode | Both PLCs read the same inputs, only one drives outputs | Compare behavior without process risk |

#### Regression Approach

1. Record **reference I/O behavior** of the legacy system (input traces, output responses, state transitions).
2. Replay input traces against the migrated program in simulation.
3. Compare outputs and internal states automatically where possible.
4. Explicitly test edge cases: startup, power failure, module failure, communication loss, and emergency stop.
5. Verify timing-critical functions (cycle time, interrupt latencies, high-speed counters).

**Example: cycle-time margin check**

$$\text{Margin} = \frac{T_{allowed} - T_{cycle,max}}{T_{allowed}} \times 100\%$$

Compare the maximum cycle time recorded in the migrated CPU against the process requirement (for example, if $T_{allowed} = 20$ ms and $T_{cycle,max} = 8$ ms, then $\text{Margin} = 60\%$). Measured values depend on program size and configuration.

### Cutover Planning

#### Cutover Strategies

| Strategy | Description | Downtime | Risk |
| --- | --- | --- | --- |
| Big bang | Replace controller in one shutdown window | Shortest and concentrated | Higher, limited rollback time |
| Phased (by line/area) | Migrate sections sequentially | Distributed | Requires interoperability between old and new |
| Parallel (shadow) | New system runs beside old; switch after validation | Minimal | Requires duplicated wiring or I/O splitting |
| Rewire-free (ET 200M reuse) | Keep field wiring, replace controller and interface | Short | Depends on module compatibility |

#### Cutover Checklist

- Verified backup of the legacy program, hardware configuration, and parameters (including offline copies of the CPU content and any memory card)
- Documented rollback plan, tested where possible
- Confirmed device names and IP addressing for the new network
- Verified PROFINET device name assignment and topology
- Verified HMI connectivity
- Verified access protection and passwords in the new CPU
- Verified retentive data, recipes, and calibration values transferred
- Trained operators and maintenance personnel
- Spare-parts plan for the new platform

### Cybersecurity During Migration

Legacy systems often lack modern protection. Migration is the opportunity to:

- Set the CPU **protection level** and use strong access passwords.
- Keep **PUT/GET access disabled** unless required.
- Use **secure communication** (TLS) where supported.
- Segment the network (cell protection concept) and use firewalls, for example with SCALANCE S.
- Disable unused services (web server, OPC UA, unused ports).
- Manage user accounts and roles (TIA Portal, WinCC User Administration).
- Follow **IEC 62443** guidance.

Exact security features depend on the CPU model and firmware version.

### Risk Register (Typical)

| Risk | Impact | Mitigation |
| --- | --- | --- |
| Missing source code or documentation | High | Upload from CPU, reverse-engineer, verify against process |
| Know-how protected blocks | High | Request keys from the original vendor; else re-engineer |
| Unsupported instructions | Medium | Identify early via conversion logs; plan manual rewrite |
| Timing differences | Medium | Measure cycle times, use cyclic OBs for time-critical logic |
| Hidden dependencies (HMI, drives, third parties) | High | Complete interface inventory |
| Safety re-certification | High | Involve safety engineer early |
| Extended downtime | High | Rehearse cutover, prepare rollback |

### Recommended Tools and Resources

| Tool | Use |
| --- | --- |
| TIA Portal (STEP 7 Professional) | Target engineering and project migration |
| STEP 7 V5.x / SIMATIC Manager | Source project handling |
| S5/S7 Converter | STEP 5 to STEP 7 conversion |
| PLCSIM / PLCSIM Advanced | Offline and virtual testing |
| SIMATIC Migration Tool / Migration Guides | Vendor documentation on migration steps [Unverified: exact tool names and packages change between releases] |
| PRONETA | PROFINET network verification |
| Wireshark | Protocol analysis |
| SIOS (Siemens Industry Online Support) | Manuals, FAQs, lifecycle data, migration application examples |

### Summary

**Conclusion**

Migrating legacy S5 and S7-300/400 programs succeeds when it is treated as a structured project: a complete inventory, a defined strategy (like-for-like, optimized, or re-engineered), tool-assisted conversion followed by deliberate manual rework, simulation-based regression testing, and a rehearsed cutover with a rollback plan. Special attention to indirect addressing, timers, communication, safety, and HMI dependencies avoids the most frequent failures.

**Related Topics**

- TIA Portal project structure, libraries, and version control
- Optimized versus standard block access and external data access
- SCL refactoring of STL code
- PROFIBUS-to-PROFINET migration and IE/PB Link gateways
- ET 200M reuse of S7-300 I/O modules
- S7-400H to S7-1500R/H redundancy migration
- Migrating S7 Distributed Safety to S7-1500F
- WinCC flexible and WinCC V7 to WinCC Unified migration
- PLCSIM Advanced regression testing and test automation
- Cybersecurity hardening per IEC 62443 for migrated systems