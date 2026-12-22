## Safety Microcontrollers and Lockstep Cores


### Overview

A **safety microcontroller** is an MCU (or microprocessor/SoC) designed so that random hardware faults are detected, and acted on, within a bounded time. It is developed under a functional safety process and shipped with the evidence needed to use it in a safety function: a safety manual, a Failure Modes, Effects, and Diagnostic Analysis (FMEDA), and a safety case contribution. It typically integrates redundancy (for example, **lockstep cores**), error-detecting memory, hardware monitors, built-in self-test (BIST), and a fault collection and reaction unit.

**Lockstep** is a hardware redundancy technique in which two identical CPU cores execute the same instruction stream in parallel, and a comparator checks their outputs every cycle. Any divergence is treated as a fault and triggers a reaction (interrupt, reset, or safe-state output). It gives high diagnostic coverage against random faults in the CPU without requiring software to run periodic CPU tests.

In Cyber-Physical Systems (CPS) and Industry 4.0, safety MCUs sit inside safety PLCs, safe I/O modules, servo and variable-frequency drives (Safe Torque Off), robot controllers, light curtains, and automated guided vehicles. They are the hardware foundation for the safety functions that protect people and equipment.

**Key Points**

- Functional safety standards address **random hardware failures** (quantified by metrics) and **systematic failures** (addressed by process rigor). Lockstep addresses the former, not the latter.
- Lockstep detects faults in the CPU core. It does not protect memory, buses, peripherals, clocks, power, or software, so those need their own mechanisms.
- A safety MCU is a building block. The system integrator still owns the safety analysis, and the MCU's claimed diagnostic coverage holds only when its safety manual's assumptions of use are followed.
- Specific numbers below (diagnostic coverage, metric thresholds, cycle delays) are illustrative or standard-defined. Always confirm device behavior against the vendor's current datasheet, safety manual, and FMEDA.

---

### Part 1: Functional Safety Foundations

#### 1.1 Relevant Standards

| Standard | Domain | Safety Level Scale |
| --- | --- | --- |
| IEC 61508 | Generic functional safety for electrical, electronic, and programmable electronic systems | SIL 1 to SIL 4 |
| ISO 26262 | Road vehicles | ASIL A to ASIL D (plus QM) |
| ISO 13849-1 | Safety of machinery, safety-related control parts | Performance Level a to e |
| IEC 62061 | Safety of machinery, functional safety of control systems | SIL 1 to SIL 3 |
| IEC 61511 | Process industry | SIL 1 to SIL 4 |
| IEC 61800-5-2 | Adjustable-speed electrical power drives, safety functions | SIL 1 to SIL 3 |
| IEC 62304 / IEC 60601 | Medical device software / equipment | Software safety classes |
| EN 50128 / EN 50129 | Railway | SIL 0 to SIL 4 |

Many safety MCUs are developed to IEC 61508 or ISO 26262 and then reused in machinery under IEC 62061 or ISO 13849.

#### 1.2 Fault Classification

| Category | Description | Example |
| --- | --- | --- |
| **Systematic fault** | Deterministic cause in specification, design, software, or process | Software bug, incorrect requirement, design flaw in the silicon |
| **Random hardware fault** | Arises randomly during operation, governed by failure rates | Stuck-at fault, bit flip, latch-up, wear-out |
| **Permanent** | Persists until repaired | Metal migration, gate-oxide breakdown |
| **Transient (soft error)** | Temporary corruption, hardware remains functional | Single-event upset (SEU) from radiation, EMI-induced glitch |
| **Common cause failure (CCF)** | A single cause affects multiple redundant channels | Shared clock glitch, power-supply dip, systematic design flaw |

#### 1.3 Failure Rate Categories

For a component or function, the total failure rate $\lambda$ is partitioned as:

$$\lambda = \lambda_S + \lambda_{DD} + \lambda_{DU}$$

where $\lambda_S$ are safe failures, $\lambda_{DD}$ are dangerous failures detected by diagnostics, and $\lambda_{DU}$ are dangerous failures that remain undetected. The dangerous total is $\lambda_D = \lambda_{DD} + \lambda_{DU}$.

**Diagnostic Coverage (DC):**

$$DC = \frac{\lambda_{DD}}{\lambda_{D}}$$

**Safe Failure Fraction (SFF):**

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_D}$$

#### 1.4 Metrics and Targets

**IEC 61508 (high demand or continuous mode), target probability of dangerous failure per hour (PFH):**

| SIL | PFH range (per hour) |
| --- | --- |
| SIL 1 | $\geq 10^{-6}$ to $< 10^{-5}$ |
| SIL 2 | $\geq 10^{-7}$ to $< 10^{-6}$ |
| SIL 3 | $\geq 10^{-8}$ to $< 10^{-7}$ |
| SIL 4 | $\geq 10^{-9}$ to $< 10^{-8}$ |

**Architectural constraints (IEC 61508, Route 1H, Type B elements, such as complex MCUs):** maximum SIL depends on SFF and the **Hardware Fault Tolerance (HFT)**. An HFT of $N$ means $N+1$ faults could cause loss of the safety function.

| SFF | HFT = 0 | HFT = 1 | HFT = 2 |
| --- | --- | --- | --- |
| < 60% | Not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 2 | SIL 3 | SIL 4 |
| $\geq$ 99% | SIL 3 | SIL 4 | SIL 4 |

Lockstep or dual-channel designs with high diagnostic coverage are a primary way to reach high SFF for a complex, Type B processor. Route 2H, which uses field-failure data, is an alternative but is less commonly used for MCUs.

**ISO 26262 hardware architectural metrics (targets from the standard, Part 5):**

| ASIL | Single-Point Fault Metric (SPFM) | Latent Fault Metric (LFM) | PMHF target (per hour) |
| --- | --- | --- | --- |
| ASIL B | $\geq 90\%$ | $\geq 60\%$ | $< 10^{-7}$ |
| ASIL C | $\geq 97\%$ | $\geq 80\%$ | $< 10^{-7}$ |
| ASIL D | $\geq 99\%$ | $\geq 90\%$ | $< 10^{-8}$ |

$$SPFM = 1 - \frac{\sum (\lambda_{SPF} + \lambda_{RF})}{\sum \lambda}$$

where $\lambda_{SPF}$ is single-point fault rate and $\lambda_{RF}$ is residual fault rate. PMHF is the Probabilistic Metric for random Hardware Failures.

**Timing concepts:**

- **Fault Tolerant Time Interval (FTTI, ISO 26262) / Process Safety Time (IEC 61508):** the time from fault occurrence to hazard.
- **Diagnostic test interval:** how often a diagnostic runs.
- **Fault reaction time:** time to reach the safe state.

A requirement of the form

$$T_{diagnostic} + T_{reaction} \leq FTTI$$

must hold for every safety mechanism. This is why continuous hardware monitors (lockstep comparators, ECC) are preferred over periodic software tests for fast-acting hazards.

#### 1.5 Safety Architectures

Notation $MooN$ ("M out of N") means M channels must be healthy for the function to be available or correct, out of N channels. A "D" suffix means diagnostics are used to determine which channel failed.

| Architecture | Description | Typical Use |
| --- | --- | --- |
| **1oo1** | Single channel, diagnostics only | Low-SIL; relies on on-chip diagnostic coverage |
| **1oo1D** | Single channel with strong internal diagnostics (for example, lockstep plus ECC plus monitors) | Safety MCU running one application |
| **1oo2** | Two channels; either can trigger safe state | Two independent MCUs with cross-checking |
| **1oo2D** | 1oo2 with diagnostics and cross-comparison | Safety PLCs, safe drives |
| **2oo2** | Both channels must agree to act (high availability requirement for actuation, not typical for safety trip) | Specialized |
| **2oo3** | Triple modular redundancy with voting | High availability and safety (aerospace, nuclear, rail) |

**Simplified average probability of failure on demand (low-demand mode), ignoring repair time and detected failures:**

$$PFD_{avg}^{1oo1} \approx \frac{\lambda_{DU} T_1}{2}$$



$$PFD_{avg}^{1oo2} \approx \frac{\left((1-\beta)\,\lambda_{DU}\,T_1\right)^2}{3} + \beta\,\lambda_{DU}\,\frac{T_1}{2}$$

where $T_1$ is the proof-test interval and $\beta$ is the common cause factor. The $\beta$ term often dominates, so independence between channels (separate power, clocks, diverse hardware or software) matters as much as duplication itself. The full expressions in IEC 61508-6 include additional terms.

---

### Part 2: Lockstep Cores

#### 2.1 Operating Principle

In a lockstep configuration, two cores receive the same inputs (instruction fetches, load data, interrupts). One core, the **primary** (leading), drives the system bus and peripherals. The other, the **checker** (trailing or shadow), does not drive outputs. A **comparator** checks the outputs of both cores (addresses, write data, control signals, and sometimes selected internal signals) every cycle. A mismatch raises an error signal to a fault handling unit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 410" width="700" height="410" role="img" aria-label="Lockstep core architecture with delay and comparator">
<title>Lockstep Dual-Core Architecture (svg_diagram)</title>
<rect x="0" y="0" width="700" height="410" fill="#ffffff" />
<text x="350" y="22" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Lockstep Dual-Core Architecture (svg_diagram)</text>
<text x="305" y="46" font-family="sans-serif" font-size="11" text-anchor="middle">To bus: ECC SRAM / flash, peripherals</text>
<line x1="305" y1="90" x2="305" y2="52" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="20" y="140" width="110" height="140" fill="#e8f0fe" stroke="#1a4a8a" stroke-width="1.5" />
<text x="75" y="200" font-family="sans-serif" font-size="12" text-anchor="middle">Shared inputs</text>
<text x="75" y="216" font-family="sans-serif" font-size="11" text-anchor="middle">bus read data,</text>
<text x="75" y="230" font-family="sans-serif" font-size="11" text-anchor="middle">interrupts</text>
<rect x="230" y="90" width="150" height="70" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="1.5" />
<text x="305" y="120" font-family="sans-serif" font-size="13" text-anchor="middle" font-weight="bold">Primary CPU</text>
<text x="305" y="138" font-family="sans-serif" font-size="11" text-anchor="middle">(leading, drives bus)</text>
<rect x="230" y="260" width="150" height="70" fill="#fff4e0" stroke="#b36b00" stroke-width="1.5" />
<text x="305" y="290" font-family="sans-serif" font-size="13" text-anchor="middle" font-weight="bold">Checker CPU</text>
<text x="305" y="308" font-family="sans-serif" font-size="11" text-anchor="middle">(trailing, outputs unused)</text>
<rect x="150" y="255" width="60" height="50" fill="#f3e8fd" stroke="#6a2c91" stroke-width="1.5" />
<text x="180" y="277" font-family="sans-serif" font-size="11" text-anchor="middle">Input</text>
<text x="180" y="291" font-family="sans-serif" font-size="11" text-anchor="middle">delay</text>
<rect x="400" y="110" width="70" height="30" fill="#f3e8fd" stroke="#6a2c91" stroke-width="1.5" />
<text x="435" y="129" font-family="sans-serif" font-size="11" text-anchor="middle">Out delay</text>
<rect x="520" y="170" width="130" height="70" fill="#fde8e8" stroke="#a11d1d" stroke-width="1.5" />
<text x="585" y="200" font-family="sans-serif" font-size="13" text-anchor="middle" font-weight="bold">Comparator</text>
<text x="585" y="218" font-family="sans-serif" font-size="11" text-anchor="middle">mismatch = error</text>
<rect x="520" y="300" width="130" height="50" fill="#fde8e8" stroke="#a11d1d" stroke-width="1.5" />
<text x="585" y="322" font-family="sans-serif" font-size="12" text-anchor="middle">Error signaling</text>
<text x="585" y="338" font-family="sans-serif" font-size="11" text-anchor="middle">(ESM / FCCU)</text>
<text x="585" y="392" font-family="sans-serif" font-size="12" text-anchor="middle">Reset / safe-state pin</text>
<polyline points="130,170 180,170 180,125 230,125" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="130,270 150,270" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="210,280 220,280 220,295 230,295" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="380,125 400,125" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="470,125 495,125 495,190 520,190" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<polyline points="380,295 450,295 450,220 520,220" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="585" y1="240" x2="585" y2="300" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="585" y1="350" x2="585" y2="376" stroke="#333" stroke-width="1.5" marker-end="url(#arr)" />
</svg>

#### 2.2 Time Diversity (Delayed Lockstep)

Many designs deliberately delay the checker by a fixed number of clock cycles (commonly on the order of 1 to 2 cycles in some families; device-specific). The primary's outputs are delayed by the same amount before reaching the comparator so the two streams align.

**Why:** a transient disturbance (clock glitch, voltage droop, EMI spike, particle strike) that affects both cores in the same clock cycle would corrupt them identically and go undetected. With a delay, the same disturbance hits the two cores at different points in their execution, producing a mismatch.

Some implementations add **physical diversity** as well: the cores are placed apart on the die, or one is rotated or mirrored in layout, to reduce shared-cause physical effects.

#### 2.3 What the Comparator Checks

- Typically compares bus interface outputs (address, data, control, sometimes transfer size and privilege signals).
- Some implementations also compare selected internal state (for example, program counter or register file write ports). The scope varies by device.
- Faults that never propagate to a compared output within the diagnostic window are masked. Such faults can remain latent until a second fault occurs, so the **latent fault metric** and periodic self-tests matter.

#### 2.4 Coverage and Limitations

| Aspect | Lockstep Behavior |
| --- | --- |
| Permanent faults in CPU logic | Detected when they produce a differing output |
| Transient faults in CPU logic/flops | Detected if they propagate to a compared output |
| CPU systematic design defects | **Not** detected, since both cores share the same design (mitigated by diverse design or a separate processing channel) |
| Common-cause faults (shared clock, reset, power) | Partially mitigated by time delay; not eliminated |
| Faults in memories | Not covered (use ECC/parity) |
| Faults in shared peripherals and interconnect | Not covered (use bus protection, end-to-end checks, redundant peripherals) |
| Faults in the comparator | Latent unless the comparator has a self-test (check at startup and periodically) |
| Software defects | Not covered |

**Important:** diagnostic coverage claimed for lockstep is typically high for the CPU sub-block (for example, in the "high" category of 90% to 99% or more in standard tables). It does not apply to the whole chip. The FMEDA determines the chip-level result.

#### 2.5 Lockstep Variants

| Variant | Description |
| --- | --- |
| **Fixed dual-core lockstep (DCLS)** | Two cores permanently paired. Comparator always active. |
| **Split-lock** | The pair can run as two independent cores (performance mode) or locked (safety mode). Selected at boot or by configuration. Arm's Cortex-R52 is an example of a core with this capability. |
| **Checker core, asymmetric** | A smaller shadow core checks a larger core (for example, a "checker core" in some multicore safety MCUs). [Unverified] specific families; verify with vendor documentation. |
| **Triple Core Lockstep (TCLS)** | Three cores with a voter that masks a single failure, allowing continued operation (fail-operational). Uncommon on commodity MCUs. |
| **Loosely coupled / software lockstep** | Two cores run the same software independently, and software or a hardware comparator checks results at checkpoints. Lower cost, higher latency, weaker coverage against transients. |

**Families commonly associated with lockstep (verify current parts and variants in vendor documentation):**

- Texas Instruments Hercules (TMS570, RM4x), with dual Arm Cortex-R cores in lockstep.
- Infineon AURIX (TC2xx, TC3xx), with TriCore cores plus checker cores on designated cores.
- NXP S32K3 and S32 families, with Cortex-M7 lockstep options on some variants.
- Renesas RH850 and related automotive and industrial families, with dual-core lockstep on some parts.
- STMicroelectronics SPC5 family.
- Arm Cortex-R5, Cortex-R52, and Cortex-R52+ cores, which offer lockstep or split-lock capability.

#### 2.6 Fault Response

When the comparator flags a mismatch:

1. The error is captured by a fault collection unit (names vary: Error Signaling Module, ESM; Fault Collection and Control Unit, FCCU; Safety Management Unit, SMU; and so on).
2. The unit can raise a non-maskable interrupt, assert a dedicated error pin, issue a reset, or escalate through a configurable sequence.
3. The system enters the **safe state**, typically by de-energizing outputs, which are designed to default to a safe condition when the MCU fails or is reset.

**Design choice:** after a mismatch the CPU state can no longer be trusted. The usual reaction is a reset (clearing the corrupted state) plus latching of a fault record, not simply continuing execution.

---

### Part 3: Complementary Safety Mechanisms

A safety MCU is a collection of mechanisms. Lockstep covers only the CPU.

| Block | Safety Mechanism | Purpose |
| --- | --- | --- |
| CPU | Lockstep, CPU BIST (logic BIST, LBIST), software self-tests (for example, Software-Based Self-Test routines) | Detect random CPU faults |
| SRAM | SECDED ECC (single-error correct, double-error detect), address-included ECC, memory BIST (MBIST), periodic scrubbing | Detect and correct bit flips and stuck bits |
| Flash / NVM | ECC, CRC over contents at boot and periodically | Detect corruption and aging |
| Buses / interconnect | Parity or ECC on bus signals, end-to-end protection, address and data checks | Detect transfer faults |
| Memory protection | Memory Protection Unit (MPU), memory management unit (MMU), bus masters access control | Freedom from interference between software components |
| Clock | Clock monitor with independent reference oscillator, PLL loss-of-lock detection, frequency window check | Detect clock drift, stop, or glitch |
| Power | Independent voltage monitors (over/under-voltage) with separate reference, brown-out detect | Detect supply faults |
| Reset | Independent reset path, reset source logging | Reliable, diagnosable resets |
| Watchdog | Window watchdog, question-and-answer (Q&A) watchdog, often with an independent clock | Detect software hang and timing errors |
| I/O | Readback of outputs, redundant inputs, test pulses, dual-channel ADC with cross-check | Detect I/O faults |
| Peripherals | Redundant peripheral instances, CRC/parity on communication, protocol-level diagnostics | Detect peripheral faults |
| Temperature | On-die sensor with threshold monitor | Detect over-temperature |
| Debug and test | Lock or authenticate debug ports in production | Prevent unintended changes |
| Fault aggregation | ESM/FCCU/SMU with configurable reactions, error pin | Central fault handling |
| Configuration | Register protection, CRC on configuration registers, periodic readback | Detect corrupted configuration |

**ECC detail:** a SECDED code on a 32-bit word typically adds 7 check bits, so single-bit errors are corrected transparently and double-bit errors raise an uncorrectable error. Including the address in the ECC calculation detects addressing faults (data from a wrong location).

$$\text{check bits } r \text{ satisfy } 2^{r-1} \geq m + r \quad \text{(Hamming SECDED, } m \text{ data bits)}$$

For $m = 32$, $r = 7$ satisfies the inequality ($2^6 = 64 \geq 39$), while $r = 6$ does not ($2^5 = 32 < 38$).

---

### Part 4: Fault Handling Flow

```mermaid
flowchart TD
    A["Fault source: lockstep, ECC, clock, voltage, watchdog"] --> B["Fault collection unit latches error"]
    B --> C{"Fault class"}
    C -- "Correctable" --> D["Log event and continue"]
    C -- "Recoverable transient" --> E["Interrupt handler or controlled reset"]
    C -- "Uncorrectable or permanent" --> F["Assert error pin and de-energize outputs"]
    E --> G{"Self-test after reset passes?"}
    G -- "Yes" --> H["Resume with fault counter incremented"]
    G -- "No" --> F
    F --> I["Latch safe state and record fault in non-volatile log"]
    D --> J{"Correctable rate above threshold?"}
    J -- "Yes" --> E
    J -- "No" --> K["Normal operation"]
    H --> L{"Retry limit exceeded?"}
    L -- "Yes" --> I
    L -- "No" --> K
```

---

### Part 5: Startup and Runtime Self-Tests

Latent faults must be found before they combine with a second fault. A typical safety MCU strategy uses both startup and periodic diagnostics.

**Typical startup sequence:**

1. Power-on reset and reset-cause check.
2. Hardware self-tests started by the boot logic (LBIST, MBIST), where supported.
3. Comparator self-test (inject a deliberate mismatch and verify the error path responds).
4. Clock and voltage monitor self-tests.
5. Watchdog self-test (verify it can actually reset the device).
6. Flash CRC verification and configuration register check.
7. RAM initialization (required before use when ECC is enabled) and, if needed, a software RAM test.
8. Fault collection unit configuration and lock.
9. Transition to application only if all tests pass, otherwise remain in a safe state.

**Example: startup orchestration (hardware-access functions are placeholders for device-specific code):**

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum {
    SAFE_OK = 0,
    SAFE_ERR_LBIST,
    SAFE_ERR_MBIST,
    SAFE_ERR_COMPARATOR,
    SAFE_ERR_CLOCK_MON,
    SAFE_ERR_VOLT_MON,
    SAFE_ERR_WDG,
    SAFE_ERR_FLASH_CRC,
    SAFE_ERR_RAM
} safe_status_t;

/* Placeholders: implemented per device using the vendor safety library. */
extern bool hw_lbist_run(void);
extern bool hw_mbist_run(void);
extern bool hw_lockstep_comparator_selftest(void);
extern bool hw_clock_monitor_selftest(void);
extern bool hw_voltage_monitor_selftest(void);
extern bool hw_watchdog_selftest(void);
extern bool flash_crc_verify(void);
extern bool ram_march_c_minus(volatile uint32_t *base, uint32_t words);
extern void enter_safe_state(safe_status_t reason);   /* Never returns */

void safety_startup(void)
{
    if (!hw_lbist_run())                        enter_safe_state(SAFE_ERR_LBIST);
    if (!hw_mbist_run())                        enter_safe_state(SAFE_ERR_MBIST);
    if (!hw_lockstep_comparator_selftest())     enter_safe_state(SAFE_ERR_COMPARATOR);
    if (!hw_clock_monitor_selftest())           enter_safe_state(SAFE_ERR_CLOCK_MON);
    if (!hw_voltage_monitor_selftest())         enter_safe_state(SAFE_ERR_VOLT_MON);
    if (!hw_watchdog_selftest())                enter_safe_state(SAFE_ERR_WDG);
    if (!flash_crc_verify())                    enter_safe_state(SAFE_ERR_FLASH_CRC);
    /* RAM test, configuration lock, and fault unit enable follow here. */
}
```

**Example: March C- RAM test.** The March C- algorithm, $\{\Uparrow(w0);\ \Uparrow(r0,w1);\ \Uparrow(r1,w0);\ \Downarrow(r0,w1);\ \Downarrow(r1,w0);\ \Downarrow(r0)\}$, detects stuck-at, transition, and many coupling faults. This version is destructive, so it must run on memory not yet in use (for example, before the C runtime initializes variables), or on a block whose contents were saved. With ECC-protected RAM, initialize the ECC bits first according to the device manual.

```c
bool ram_march_c_minus(volatile uint32_t *base, uint32_t words)
{
    const uint32_t Z = 0x00000000u;
    const uint32_t O = 0xFFFFFFFFu;
    uint32_t i;

    for (i = 0; i < words; i++) { base[i] = Z; }                       /* up: w0 */

    for (i = 0; i < words; i++) {                                      /* up: r0,w1 */
        if (base[i] != Z) { return false; }
        base[i] = O;
    }
    for (i = 0; i < words; i++) {                                      /* up: r1,w0 */
        if (base[i] != O) { return false; }
        base[i] = Z;
    }
    for (i = words; i-- > 0; ) {                                       /* down: r0,w1 */
        if (base[i] != Z) { return false; }
        base[i] = O;
    }
    for (i = words; i-- > 0; ) {                                       /* down: r1,w0 */
        if (base[i] != O) { return false; }
        base[i] = Z;
    }
    for (i = words; i-- > 0; ) {                                       /* down: r0 */
        if (base[i] != Z) { return false; }
    }
    return true;
}
```

**Example: windowed watchdog with program flow monitoring.** Each safety-relevant task records a checkpoint into a running signature. A supervisor refreshes the watchdog only if the signature matches the expected execution sequence. This detects skipped, repeated, or reordered execution, which a simple "kick in a timer interrupt" scheme would not.

```c
#include <stdint.h>

#define CP_READ_INPUTS   0x01u
#define CP_COMPUTE       0x02u
#define CP_WRITE_OUTPUTS 0x04u

/* Expected value of sig after the sequence: READ -> COMPUTE -> WRITE.
   sig = (sig << 3) ^ id, starting from 0. */
#define EXPECTED_SIG  ((((0u << 3) ^ CP_READ_INPUTS) << 3 ^ CP_COMPUTE) << 3 ^ CP_WRITE_OUTPUTS)

static volatile uint32_t flow_sig;

static inline void flow_checkpoint(uint32_t id)
{
    flow_sig = (flow_sig << 3) ^ id;
}

extern void wdg_refresh(void);                 /* Must be called inside the watchdog's window */
extern void enter_safe_state_flow_error(void);

void control_task(void)                        /* e.g., runs every 10 ms */
{
    flow_checkpoint(CP_READ_INPUTS);
    /* read inputs ... */
    flow_checkpoint(CP_COMPUTE);
    /* control computation ... */
    flow_checkpoint(CP_WRITE_OUTPUTS);
    /* write outputs ... */
}

void safety_supervisor(void)                   /* runs after control_task each cycle */
{
    if (flow_sig == EXPECTED_SIG) {
        flow_sig = 0u;
        wdg_refresh();                         /* Window watchdog rejects early or late refreshes */
    } else {
        enter_safe_state_flow_error();         /* Do not refresh: let the watchdog also fire */
    }
}
```

**Example: fault handler skeleton with safe-state reaction:**

```c
typedef enum {
    FAULT_LOCKSTEP_MISMATCH,
    FAULT_ECC_UNCORRECTABLE,
    FAULT_CLOCK,
    FAULT_VOLTAGE,
    FAULT_WATCHDOG,
    FAULT_FLOW
} fault_t;

extern void outputs_disable(void);             /* De-energize actuators / assert STO */
extern void fault_log_nv(fault_t f);           /* Write to non-volatile fault record */
extern void system_reset(void);
extern uint32_t reset_retry_count_get(void);

#define MAX_RETRIES 3u

void safety_fault_handler(fault_t f)
{
    outputs_disable();                         /* First action: reach a safe condition */
    fault_log_nv(f);

    switch (f) {
        case FAULT_LOCKSTEP_MISMATCH:          /* CPU state untrusted: reset, bounded retries */
        case FAULT_WATCHDOG:
            if (reset_retry_count_get() < MAX_RETRIES) { system_reset(); }
            break;
        default:                               /* Uncorrectable/permanent: latch safe state */
            break;
    }
    for (;;) { /* Remain in safe state; outputs stay disabled */ }
}
```

---

### Part 6: Software for Safety MCUs

| Topic | Practice |
| --- | --- |
| Coding standard | MISRA C (or MISRA C++) with documented deviations; static analysis |
| Process | V-model development, traceability from safety requirements to code and tests, reviews, coverage analysis (for higher integrity: MC/DC) |
| Toolchain | Use qualified or pre-certified compilers and libraries where required, or perform tool qualification or confidence-in-use analysis |
| Freedom from interference | Partition safety and non-safety software with the MPU, separate memory regions, timing protection, and protect shared data |
| Defensive programming | Range checks, redundant storage of critical variables (value and inverse), CRC on data, stack overflow canaries and watermark monitoring |
| Diversity | Optional diverse software (different algorithm or implementation) in redundant channels to detect systematic errors |
| RTOS | Use a safety-certified RTOS or one with a safety manual, with MPU task isolation |
| Safe state | Explicit, tested transitions to the defined safe state |
| Safety library | Use vendor-provided diagnostic libraries (for example, self-test routines) built for that specific device |
| Update and security | Authenticated updates and secure boot protect the safety firmware from tampering (safety and security interact) |

**Example: redundant storage of a critical variable (value and bitwise complement):**

```c
typedef struct {
    uint32_t value;
    uint32_t inverse;     /* always ~value */
} safe_u32_t;

static inline void safe_set(safe_u32_t *s, uint32_t v) { s->value = v; s->inverse = ~v; }

static inline bool safe_get(const safe_u32_t *s, uint32_t *out)
{
    if (s->value != (uint32_t)~s->inverse) { return false; }   /* Corruption detected */
    *out = s->value;
    return true;
}
```

---

### Part 7: Selecting and Integrating a Safety MCU

**Selection checklist:**

| Question | Why It Matters |
| --- | --- |
| Which target integrity level (SIL, ASIL, PL) and what architecture (1oo1D, 1oo2D)? | Determines required diagnostic coverage and redundancy |
| Is the device developed under a certified process (IEC 61508, ISO 26262) and does it ship a safety manual, FMEDA, and certificates? | Needed for the safety case |
| What are the assumptions of use? | The claimed metrics depend on following them |
| What is the lockstep scope and delay, and does the comparator have a self-test? | Determines CPU coverage and latent fault handling |
| Are memories, buses, and peripherals protected? | Lockstep alone is insufficient |
| Are there independent clock, voltage, and reset monitors? | Covers common-cause support faults |
| What is the fault reaction time compared with the process safety time? | Must fit within the safety time budget |
| Is there a safety-capable development ecosystem (qualified compiler, RTOS, safety libraries)? | Reduces software certification effort |
| What is the long-term availability and support? | Industrial lifecycles are long |
| Is performance sufficient in lockstep mode (only one core's worth of throughput per pair)? | Lockstep halves effective core count |

**Integration guidance:**

- Follow the safety manual exactly. Every safety mechanism claimed in the FMEDA must be enabled, configured, and tested.
- Provide **independent external monitoring** where the integrator's analysis requires it: an external watchdog or safety supervisor (for example, a system basis chip with a Q&A watchdog) on an independent clock and power domain.
- Design outputs so the **de-energized state is the safe state**, and use hardware paths (for example, dedicated safe-state pin gating power stages) that do not depend on the CPU.
- Use **two-channel architectures** (1oo2D) when a single MCU cannot reach the required SIL or PL. Use diverse MCUs or diverse software where common cause failures are a concern.
- Perform **fault injection testing** (for example, forcing comparator mismatches, corrupting ECC bits, stopping the clock) to verify that diagnostics and reactions operate within the required time.
- Maintain **proof-test** procedures and intervals for latent faults that on-line diagnostics cannot reveal.

---

### Part 8: Industry 4.0 and CPS Applications

| Application | Safety Function | How Safety MCUs Are Used |
| --- | --- | --- |
| Servo and variable-speed drives | Safe Torque Off (STO), Safe Stop, Safely Limited Speed | Dual-channel monitoring with lockstep MCU controlling the gate-drive enable path |
| Safety PLCs and safe I/O | Emergency stop, guard door monitoring, light curtains | 1oo2D dual-processor or lockstep architectures, cross-compared outputs |
| Collaborative robots | Power and force limiting, safe speed and separation monitoring | Redundant position/torque sensing and lockstep controllers |
| Automated guided vehicles | Safety-rated scanners, emergency braking | Safety MCUs reading redundant sensor channels, dual braking path control |
| Safety fieldbus | PROFIsafe, CIP Safety, Fail Safe over EtherCAT (FSoE) | Safety protocol stack runs on a safety MCU using the **black channel** principle, where the safety layer adds sequence numbers, CRCs, and timeouts over an unsafe transport |
| Process automation | Emergency shutdown, burner management | SIL-rated logic solvers with redundant, diagnosed channels |
| Automotive and mobile machinery | Braking, steering, battery management | ASIL-rated lockstep controllers |

**CPS considerations:**

- **Safety and security interplay:** a compromised safety controller can defeat the safety function. Use secure boot, authenticated updates, and protected debug interfaces, while keeping the safety and security analyses consistent with each other.
- **Connected safety:** functions that depend on networked data must account for communication faults (corruption, delay, repetition, loss) through protocol-level mechanisms.
- **Diagnostics and data:** fault logs and diagnostic counters can feed condition monitoring and digital-twin systems, but must not compromise the safety function's independence.

---

### Common Pitfalls

1. **Assuming lockstep makes the whole chip safe.** Memories, buses, peripherals, clocks, and power need separate mechanisms.
2. **Not testing the comparator.** An untested comparator hides latent faults and breaks the latent fault metric.
3. **Ignoring common cause failures.** Shared clocks, resets, and supplies can defeat redundancy, so check independence and delay diversity.
4. **Skipping the safety manual's assumptions of use.** Claimed coverage is conditional.
5. **Relying on periodic software tests when the fault reaction time is short.** Use continuous hardware diagnostics for fast hazards.
6. **Continuing after a lockstep mismatch.** The CPU state is not trustworthy, so reset or go to the safe state.
7. **Forgetting systematic faults.** Identical cores share design defects and identical software shares bugs, so process rigor and diversity are still needed.
8. **No independent watchdog or safe-state path.** If the only path to the safe state runs through the failed CPU, the system cannot be considered safe.
9. **Unprotected debug and configuration interfaces.** These can disable diagnostics or alter safety firmware.
10. **Not validating with fault injection.** Analysis alone does not prove that detection and reaction work in practice.

---

**Conclusion**

Safety microcontrollers combine redundancy, error detection, monitoring, and self-test so that random hardware faults are detected and handled within the process safety time. Lockstep cores are a central technique: two identical cores run the same instructions, typically with a cycle delay for time diversity, and a comparator flags any divergence with high diagnostic coverage of the CPU itself. They do not cover memory, buses, peripherals, clocks, power, systematic design defects, or software errors, so an effective design layers ECC, bus protection, clock and voltage monitors, watchdogs, BIST, program flow monitoring, and an independent safe-state path. The resulting architecture (for example, 1oo1D or 1oo2D) is justified through FMEDA-derived metrics (SFF, DC, SPFM, PFH) measured against the integrity level required by the applicable standard. All numerical targets and device behaviors should be confirmed against the current standard editions and the vendor's safety manual, FMEDA, and datasheet.

**Related Topics**

- FMEDA construction and diagnostic coverage estimation
- Common cause failure analysis (beta-factor models, diversity strategies)
- Safety Element out of Context (SEooC) and assumptions of use
- Fault injection and safety validation methods
- Safety-certified RTOS and hypervisors (mixed-criticality partitioning)
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE) and the black channel principle
- Safe motion and Safe Torque Off implementation
- Logic and memory built-in self-test (LBIST, MBIST) details
- System basis chips and external safety supervisors
- Safety and cybersecurity co-engineering (IEC 62443 with IEC 61508)
- Triple modular redundancy and fail-operational architectures
- Software tool qualification and MISRA compliance