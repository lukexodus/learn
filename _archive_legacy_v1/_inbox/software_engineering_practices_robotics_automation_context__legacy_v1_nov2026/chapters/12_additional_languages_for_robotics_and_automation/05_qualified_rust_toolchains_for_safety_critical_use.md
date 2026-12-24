## Qualified Rust Toolchains for Safety Critical Use


### Overview

A **qualified toolchain** is a compiler, its libraries, and supporting tools that come with documented evidence, reviewed by an assessor, that they are suitable for building software under a specific functional safety standard. Rust's memory safety removes many classes of defects, but safety standards do not accept a language guarantee as a substitute for tool qualification. Standards such as IEC 61508 and ISO 26262 require that the compiler itself be trusted (or that its output be verified), because a compiler defect can introduce a systematic fault into otherwise correct source code.

For robotics and automation this matters wherever software takes part in a safety function: safety-rated motor drives, safe torque off supervision, speed-and-separation monitoring, protective stop logic, collaborative robot force limiting, and automated guided vehicle obstacle protection.

**Key Points**

- Qualification is about evidence: a qualified toolchain ships with a **safety manual**, a **qualification plan and report**, a **known-problems list**, and (in the certified case) an **assessor's certificate or report**.
- Qualification is scoped. It covers a specific compiler release, a specific set of targets, a specific subset of the libraries, and specific usage constraints. Using the same compiler outside that scope is not qualified use.
- A qualified compiler does not make the application safe. It reduces the residual risk that the compiler injects errors, while the application still needs requirements, design, verification, and a safety case.
- Rust ecosystem status (vendors, standards coverage, supported targets, release names) changes quickly. Statements below marked [Verify current status] should be checked against vendor documentation and the assessor's certificate before being used in a safety argument.
- Nothing here is certification or legal advice; the assessor for your project and standard has the final say on what is acceptable.

### Why Tool Qualification Exists

Safety standards distinguish between errors a tool can introduce and errors a tool can fail to detect.

| Standard | Domain | Tool classification concept | Notes |
| --- | --- | --- | --- |
| IEC 61508-3 | General functional safety, industrial, machinery | Tool classes **T1** (no output in the product), **T2** (may fail to detect errors), **T3** (output becomes part of the product) | A compiler is normally T3 |
| ISO 26262-8 (clause 11) | Automotive | **Tool Impact (TI1, TI2)** and **Tool error Detection (TD1, TD2, TD3)** combine into **Tool Confidence Level TCL1 to TCL3** | Compiler with weak downstream detection often lands at TCL3 |
| EN 50128 | Railway | T1, T2, T3 | Similar to IEC 61508 |
| IEC 62304 | Medical device software | Emphasis on SOUP and development tools risk management | Qualification approach is risk-based |
| DO-178C with DO-330 | Airborne | **Tool Qualification Levels (TQL-1 to TQL-5)** | Rust maturity in this domain is earlier than in automotive and industrial [Verify current status] |
| ISO 13849-1 and IEC 62061 | Machinery safety | SRESW requirements, indirect tool requirements | Often used for robot cells and safety controllers |

#### ISO 26262 Tool Confidence Level Determination

$$\text{TCL} = f(\text{TI}, \text{TD})$$

| Tool Impact | Tool error Detection | Resulting TCL |
| --- | --- | --- |
| TI1 (tool cannot introduce or hide errors) | any | TCL1 |
| TI2 (tool can introduce or fail to detect errors) | TD1 (high confidence errors are caught downstream) | TCL1 |
| TI2 | TD2 (medium confidence) | TCL2 |
| TI2 | TD3 (low or no confidence) | TCL3 |

A compiler is TI2 by nature. Whether it is TD1, TD2, or TD3 depends on how much of the compiler's output is independently verified (for example by object-code review, back-to-back testing against a second toolchain, or exhaustive requirements-based testing at the binary level). Qualifying the compiler is the alternative to building that downstream detection.

**Key Points**

- Higher **TCL** means more qualification evidence is required (TCL3 is the strictest).
- Qualification methods listed by the standard include increased confidence from use, evaluation of the tool development process, validation of the software tool, and development in compliance with a safety standard. Which method is acceptable depends on the ASIL and TCL.
- The tool qualification decision should be recorded in the project's safety plan.

### What a Qualified Rust Toolchain Contains

```mermaid
flowchart TD
    A[Upstream Rust project: rustc, core, Cargo] --> B[Downstream toolchain distribution]
    B --> C[Pinned source and build recipe]
    B --> D[Qualification evidence]
    D --> D1[Safety manual: allowed use, constraints]
    D --> D2[Tool qualification plan and report]
    D --> D3[Compiler test suite results and traceability]
    D --> D4[Known problems and errata list]
    D --> D5[Language specification and spec conformance]
    D --> D6[Assessor certificate or report]
    B --> E[Distribution mechanism: signed releases, offline install]
    B --> F[Support and long-term maintenance contract]
```

| Component | Purpose in a safety argument |
| --- | --- |
| **Pinned, reproducible release** | Same inputs produce the same compiler, so evidence applies to what you actually run |
| **Safety manual** | States the intended use, supported targets and flags, unsupported features, and obligations placed on the user |
| **Qualification plan and report** | Describes the method (for example validation against a specification-traced test suite) and its results |
| **Traceability to a language specification** | Lets test evidence be tied to documented language behavior instead of "whatever rustc does" |
| **Known-problems list** | Documents defects that could affect safety, with mitigations; the user must review it per release |
| **Assessor certificate or report** | Independent confirmation that the qualification meets the cited standard at the cited level |
| **Support and maintenance** | Long-term releases, backported fixes, and a process to be notified of safety-relevant defects |

### The Language Specification Problem

Historically, Rust had no formal ISO-style specification; the reference implementation (`rustc`) and the Rust Reference defined behavior in practice. Safety assessors prefer test evidence traced to a stable, reviewable specification. Two developments address this [Verify current status]:

- The **Ferrocene Language Specification (FLS)** was written by the Ferrocene project to describe the qualified subset of Rust in a structured way, with paragraph IDs that tests and requirements can be traced to. The Rust project has been working with the FLS and integrating it into its own specification efforts.
- The **Safety-Critical Rust Consortium**, hosted under the Rust Foundation, brings together toolchain vendors, semiconductor and automotive companies, and others to work on coding guidelines, specification gaps, and safety-related language and library concerns.

Unsafe Rust semantics remain an area of active research (aliasing models such as Stacked Borrows and Tree Borrows; the Miri interpreter can check programs against these models but they are not final specification text). Safety-critical projects should restrict or eliminate `unsafe` where they can, and treat remaining `unsafe` blocks as separately verified components.

### Landscape of Qualified and Qualifying Offerings

Vendors and status change; the table is a map of what to investigate, not a statement of current certificates [Verify current status].

| Offering | Provider | Basis | Notes |
| --- | --- | --- | --- |
| **Ferrocene** | Ferrous Systems (with AdaCore collaboration) | Downstream of upstream `rustc`; open-source build recipe with a qualified, subscription-supported distribution | Assessed by TÜV SÜD for ISO 26262 (up to ASIL D) and IEC 61508 (up to SIL 4); additional standards coverage (for example IEC 62304) has been added or announced over time |
| **GNAT Pro for Rust** | AdaCore | Built on Ferrocene, integrated into AdaCore's commercial product and support model | Positions Rust alongside AdaCore's Ada and SPARK offerings; check target list and standards coverage |
| **HighTec Rust development platform** | HighTec EDV-Systeme | LLVM-based toolchain for automotive microcontrollers (for example Infineon AURIX TriCore, Arm) | Focus on automotive MCUs; qualification claims and scope must be checked against the vendor's documents |
| **RTOS and platform vendor Rust support** | Various (QNX, Wind River, Zephyr ecosystem, others) | Runtime and toolchain integration | An OS that supports Rust does not by itself qualify the compiler; check whether the OS certification covers Rust components |
| **Upstream `rustc` (stable)** | Rust project | Community release every six weeks | Not qualified; suitable for development, tooling, and QM (non-safety) components |
| **`gccrs` and `rustc_codegen_gcc`** | GCC and Rust communities | Alternative front end and backend | Interesting for diversity and supply chain reasons; not a qualified toolchain path today [Verify current status] |

### Ferrocene in Practice

Ferrocene is the most widely referenced qualified Rust toolchain, so its workflow is a useful concrete example. Command names and file formats below reflect its documented tooling at the time of writing and may change [Verify current status].

#### Installation with `criticalup`

Ferrocene binaries are distributed through a tool called `criticalup`, which downloads a pinned, signed toolchain described in a manifest file. Subscribers authenticate with a token; publicly available builds exist for evaluation and non-qualified use.

```bash
# Authenticate (token from your subscription)
criticalup auth set

# Project manifest lives next to the code; install exactly what it pins
criticalup install

# Run tools from the pinned toolchain rather than a system rustc
criticalup run rustc --version
criticalup run cargo build --release
```

```toml
# criticalup.toml (illustrative; check current schema and package names)
manifest-version = 1

[products.ferrocene]
release = "ferrocene-<release-id>"       # exact release, for example a year.month.patch identifier
packages = [
    "rustc-${rustc-host}",
    "rust-std-${rustc-host}",
    "rust-std-aarch64-unknown-none",     # example bare-metal target
]
```

Pinning the release identifier in version control makes the toolchain a controlled configuration item: the same manifest reproduces the same compiler on every developer machine and CI runner.

#### Scope of Qualification

The exact scope is stated in the Safety Manual for each release. Typical themes:

| Aspect | Typical scoping [Verify current status] |
| --- | --- |
| Compiler | `rustc` at a specific release, with restrictions on flags and code generation options |
| Targets | A defined list, for example a Linux host target, bare-metal Arm Cortex-A and Cortex-M targets, and QNX targets |
| Libraries | A qualified subset of `core`; `alloc` and `std` are limited or excluded depending on release |
| Editions | Specific Rust editions (for example 2021) as described in the specification |
| Nightly features | Not permitted; only stable language features |
| Build tool (Cargo) | Often outside the qualification boundary; the safety argument then relies on verifying the compiler invocation and inspecting build outputs or using deterministic build scripts |
| Other tools | Supporting tools such as `rustfmt` and Clippy are typically not qualified as safety-relevant compilers; they are used as development aids and their output is verified |

If a project needs a library or target that is not inside the qualified scope, either remove the dependency, qualify the missing part yourself, or treat the component at a lower integrity level with proper separation.

### Building a Safety Argument Around the Toolchain

A qualified compiler is one element of the evidence chain, not the whole chain.

```mermaid
flowchart LR
    A[Safety requirements] --> B[Software architecture and design]
    B --> C[Rust source under coding guidelines]
    C --> D[Qualified toolchain, pinned release]
    D --> E[Binary]
    E --> F[Verification: unit, integration, coverage, static analysis]
    F --> G[Safety case]
    H[Safety manual constraints] --> C
    H --> D
    I[Known problems review] --> F
    J[Configuration management: lockfile, vendored crates, reproducible build] --> D
```

Checklist of user obligations, which are typically listed in the Safety Manual:

1. **Use only the qualified release, targets, and flags** stated in the manual.
2. **Review the known-problems list** for every release and assess each item against your code (recorded in a tool problem assessment).
3. **Pin everything**: toolchain release, `Cargo.lock`, vendored crate sources, build scripts, and build environment (container image digest).
4. **Restrict the language subset** with lints and code review to features covered by the specification and test evidence.
5. **Verify the output** with requirements-based tests on the target, structural coverage to the level required by the standard, and static analysis.
6. **Keep the evidence current**: when the toolchain is upgraded, re-run the impact analysis and update the safety case.

### Coding for Qualified Use

Qualified toolchains widen what you can trust the compiler to do; coding guidelines narrow what your code is allowed to do. The two are complementary.

```rust
// lib.rs of a safety-related crate
#![no_std]
#![forbid(unsafe_code)]                       // isolate any required unsafe in a separate crate
#![deny(warnings)]
#![deny(clippy::unwrap_used)]
#![deny(clippy::expect_used)]
#![deny(clippy::panic)]
#![deny(clippy::indexing_slicing)]            // use .get() and handle None
#![deny(clippy::arithmetic_side_effects)]     // force checked or saturating arithmetic
#![deny(clippy::as_conversions)]              // use From/TryFrom instead of lossy `as`
#![deny(clippy::float_cmp)]
#![deny(unused_must_use)]
```

```toml
# Cargo.toml
[profile.release]
opt-level = 2              # use only levels permitted by the safety manual
panic = "abort"            # no unwinding across safety boundaries
overflow-checks = true     # keep integer overflow checks in release builds
debug = true               # debug info does not change generated code paths [Verify with your toolchain]
lto = false                # only enable if the safety manual permits it
codegen-units = 1          # improves determinism of builds
```

Whether optimization levels, LTO, and specific code generation flags are permitted differs per toolchain release; the Safety Manual is authoritative.

#### Worked Example: Speed Limiter for a Safety Function

The function limits a commanded velocity based on a distance measurement and a fault state. It has no panics, no unchecked arithmetic, no indexing, and explicit handling of invalid input.

```rust
#![no_std]
#![forbid(unsafe_code)]

/// Distance in millimeters from a protective sensor.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DistanceMm(u32);

/// Velocity in millimeters per second.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct VelocityMmps(i32);

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum SensorState {
    Valid(DistanceMm),
    Stale,
    Fault,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum LimiterOutput {
    Run(VelocityMmps),
    ProtectiveStop,
}

pub struct Config {
    pub stop_distance_mm: u32,
    pub slow_distance_mm: u32,
    pub max_velocity_mmps: i32,
    pub slow_velocity_mmps: i32,
}

impl Config {
    /// Validates configuration once at startup; the core logic then relies on the invariants.
    pub const fn new(
        stop_distance_mm: u32,
        slow_distance_mm: u32,
        max_velocity_mmps: i32,
        slow_velocity_mmps: i32,
    ) -> Result<Self, ConfigError> {
        if stop_distance_mm >= slow_distance_mm {
            return Err(ConfigError::DistanceOrdering);
        }
        if slow_velocity_mmps < 0 || slow_velocity_mmps > max_velocity_mmps {
            return Err(ConfigError::VelocityOrdering);
        }
        Ok(Self { stop_distance_mm, slow_distance_mm, max_velocity_mmps, slow_velocity_mmps })
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum ConfigError {
    DistanceOrdering,
    VelocityOrdering,
}

/// Pure function: same inputs always yield the same output, simplifying testing and coverage.
pub fn limit(cfg: &Config, sensor: SensorState, command: VelocityMmps) -> LimiterOutput {
    let distance = match sensor {
        SensorState::Valid(DistanceMm(d)) => d,
        // Missing or faulty data is a fault: fail closed.
        SensorState::Stale | SensorState::Fault => return LimiterOutput::ProtectiveStop,
    };

    if distance <= cfg.stop_distance_mm {
        return LimiterOutput::ProtectiveStop;
    }

    let ceiling = if distance <= cfg.slow_distance_mm {
        cfg.slow_velocity_mmps
    } else {
        cfg.max_velocity_mmps
    };

    // Clamp using integer operations that cannot overflow or panic.
    let VelocityMmps(requested) = command;
    let bounded = requested.clamp(ceiling.saturating_neg(), ceiling);
    LimiterOutput::Run(VelocityMmps(bounded))
}
```

```rust
#[cfg(test)]
mod tests {
    use super::*;

    fn cfg() -> Config {
        Config::new(300, 1000, 1500, 300).unwrap()
    }

    #[test]
    fn stale_sensor_stops() {
        assert_eq!(limit(&cfg(), SensorState::Stale, VelocityMmps(500)), LimiterOutput::ProtectiveStop);
    }

    #[test]
    fn boundary_at_stop_distance_stops() {
        let s = SensorState::Valid(DistanceMm(300));
        assert_eq!(limit(&cfg(), s, VelocityMmps(100)), LimiterOutput::ProtectiveStop);
    }

    #[test]
    fn slow_zone_clamps_command() {
        let s = SensorState::Valid(DistanceMm(800));
        assert_eq!(limit(&cfg(), s, VelocityMmps(1500)), LimiterOutput::Run(VelocityMmps(300)));
    }

    #[test]
    fn extreme_negative_command_does_not_overflow() {
        let s = SensorState::Valid(DistanceMm(5000));
        let out = limit(&cfg(), s, VelocityMmps(i32::MIN));
        assert_eq!(out, LimiterOutput::Run(VelocityMmps(-1500)));
    }
}
```

The tests target boundary values and the stop, slow, and free zones. Requirements-based tests like these are the evidence that ties the source to the safety requirements ("the robot shall stop when an obstacle is within 300 mm, or when sensor data is invalid"). Structural coverage measurement (statement, branch, or MC/DC depending on the required level) then shows how thoroughly those tests exercise the code.

### Verification Evidence and Tools

| Evidence | Purpose | Rust-relevant tools [Verify current status] |
| --- | --- | --- |
| Requirements-based unit and integration tests | Show the code meets its requirements | `cargo test` on the host, on-target test harnesses such as `defmt-test`, hardware-in-the-loop rigs |
| Structural coverage | Show test adequacy (statement, branch, MC/DC per ASIL, SIL, or DAL) | `-C instrument-coverage` with LLVM coverage tools; MC/DC support in `rustc` is relatively recent and may require particular toolchain versions; commercial tools (for example from vendors such as LDRA, VectorCAST, and others) have announced or added Rust support |
| Object-code or binary-level analysis | Confirm compiler output matches source intent where the argument needs it | Disassembly review, binary static analyzers, comparison across builds |
| Static analysis | Detect defects and enforce guidelines | Clippy with strict lint sets, `cargo-geiger` (counts `unsafe`), commercial analyzers with Rust support |
| Dynamic analysis of `unsafe` and FFI | Detect undefined behavior | Miri (host only), sanitizers on nightly toolchains (these are development aids, not part of the qualified build) |
| Formal verification | Prove properties beyond testing | Kani (bounded model checking), Creusot, Prusti, Verus, Flux; effort and applicability vary |
| Property-based and fuzz testing | Find unexpected inputs | `proptest`, `cargo-fuzz` (development aids) |
| Dependency vetting | Control supply chain | `cargo-vet`, `cargo-deny`, `cargo-audit`, vendored sources |
| Reproducible builds | Show the binary can be regenerated | Pinned toolchain, `Cargo.lock`, `--locked`, container image digest, deterministic build scripts |

Use of a development aid (such as Miri or a sanitizer) does not require qualifying it, provided the safety argument does not rely on it without independent confirmation. If you do rely on a tool's absence of findings as evidence, it becomes a candidate for its own tool qualification.

### Dependencies and the Crate Ecosystem

The qualified compiler does not qualify the crates you import. Every crate that ends up in the safety-related binary is software that must satisfy the applicable standard (for example ISO 26262 Part 8 clause 12 for qualification of software components, or IEC 61508 provisions for pre-existing software).

Practical strategies:

1. **Minimize dependencies** in safety-related crates; prefer `core` only.
2. **Vendor and freeze** dependencies (`cargo vendor`), commit `Cargo.lock`, and build with `--locked --offline`.
3. **Review or qualify** the crates you cannot avoid (small, well-scoped crates are far easier to review than large frameworks).
4. **Separate integrity levels.** Keep non-safety functionality (logging, networking, user interface, ROS 2 integration) in components that are freedom-from-interference separated from the safety-related component.
5. **Ban unreviewed transitive additions** with `cargo-deny` and `cargo-vet` policies enforced in CI.

```toml
# deny.toml (excerpt, illustrative)
[bans]
multiple-versions = "deny"
wildcards = "deny"

[sources]
unknown-registry = "deny"
unknown-git = "deny"
```

### Architecture for Robotics: Separating Safety and Non-Safety Software

Most robot software (perception, planning, ROS 2 middleware, machine-learning inference) is not developed to safety integrity levels and is very difficult to qualify. The usual approach is to keep it out of the safety path.

```mermaid
flowchart TD
    subgraph QM[Non-safety domain: general-purpose OS, ROS 2, Python and C++]
        P[Perception and planning]
        R[ROS 2 nodes]
        U[UI, fleet connectivity]
    end
    subgraph SR[Safety-related domain: qualified Rust on safety MCU or safety PLC]
        S[Safety monitor: limits, stops, plausibility checks]
        W[Watchdog and diagnostics]
    end
    subgraph HW[Hardware safety layer]
        E[E-stop circuit, STO, safety relays]
        D[Drive safety functions]
    end
    P --> R
    R -->|bounded, validated commands over safe interface| S
    S --> D
    W --> E
    S --> E
    E --> D
```

Design principles:

- **The safety channel has the last word.** Nothing from the non-safety side can command an unsafe state; the safety monitor enforces limits regardless of what upstream software asks for.
- **Validated interfaces.** Messages crossing the boundary carry sequence counters, timestamps, and integrity checks (for example CRC), and the receiver treats any anomaly as a fault.
- **Freedom from interference.** Memory protection (MPU/MMU), separate cores or processors, and defined resource budgets prevent a fault in the QM side from corrupting the safety side.
- **Independent hardware backstop.** Watchdogs, safe torque off, and emergency stop circuits operate even if the software crashes.
- **Diversity where required.** Higher integrity levels may need diverse redundancy (two channels with different implementations, possibly different toolchains).

### Hardware Metrics Context

A qualified compiler addresses **systematic** software faults. The overall safety integrity also depends on **random** hardware failures, quantified by metrics such as the Safe Failure Fraction and diagnostic coverage:

$$\text{DC} = \frac{\lambda_{DD}}{\lambda_{D}}, \qquad \text{SFF} = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{D}}$$

where $\lambda_S$ is the rate of safe failures, $\lambda_D$ the rate of dangerous failures, and $\lambda_{DD}$ the rate of dangerous failures detected by diagnostics. For high-demand or continuous mode under IEC 61508, target failure measures are expressed as the average frequency of dangerous failure per hour (PFH); for example SIL 3 corresponds to a range from $10^{-8}$ up to (but not including) $10^{-7}$ per hour, and SIL 4 to $10^{-9}$ up to $10^{-8}$ per hour. Software is assessed through **systematic capability** and process rigor rather than a failure rate, which is why toolchain qualification, coding standards, and verification evidence are the primary software-side levers. Numerical targets in a real project come from the applicable standard and the hazard and risk analysis, not from this summary.

### Choosing an Approach

```mermaid
flowchart TD
    A[Need Rust in a safety-related component?] --> B{Which standard and integrity level?}
    B --> C{Does a vendor toolchain cover the standard, level, and target?}
    C -->|yes| D[Adopt qualified toolchain, follow safety manual]
    C -->|no| E{Can downstream verification detect compiler errors?}
    E -->|yes| F[Justify TD1 or TD2 via object-code verification or diverse compilation]
    E -->|no| G[Qualify the tool yourself or choose a qualified language and toolchain]
    A -->|component is non-safety| H[Use upstream stable rustc, treat as QM]
    D --> I[Restrict language subset, verify, maintain evidence]
    F --> I
    G --> I
```

| Situation | Suggested approach | Rationale |
| --- | --- | --- |
| Safety controller on a supported target, standard covered by a vendor certificate | Qualified toolchain plus guidelines | Lowest evidence burden for the compiler |
| Target or library outside the qualified scope | Change target, restrict to `core`, or qualify the gap yourself | Unqualified use erodes the safety argument |
| Prototype or tooling around the robot (simulation, dashboards, log analysis) | Upstream stable Rust | No safety claim, so no qualification needed |
| Robot with existing C/C++ safety library certified under the standard | Keep it; add Rust in non-safety components or migrate incrementally | Re-certification cost may outweigh benefits |
| Very high integrity with diverse redundancy required | Two channels built with different toolchains or languages | Diversity reduces common-cause compiler risk |
| Airborne software (DO-178C) | Evaluate current ecosystem maturity and TQL requirements early | Rust coverage in this domain is younger [Verify current status] |

### Toolchain Lifecycle and Change Management

- **Release cadence mismatch.** Upstream Rust releases every six weeks; qualified distributions release much less frequently because each release needs its own qualification evidence. Expect the qualified toolchain to lag upstream and plan around missing new language features.
- **Upgrade as a controlled change.** Treat a toolchain upgrade like a change request: review release notes and the known-problems delta, run the full regression and coverage suite, compare binaries or behavior between versions, and update the safety case.
- **Long-term support.** Check the vendor's support window against your product's lifetime (robots can be in service for a decade or more), including how security and safety defects will be backported.
- **Offline and air-gapped builds.** Safety-critical build systems are often isolated; ensure the toolchain and all dependencies can be installed and rebuilt from archived artifacts.
- **Archive everything.** Keep the toolchain installers, the manifest, sources, and the build container for the legally and contractually required retention period.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Using the qualified compiler with unlisted flags, targets, or nightly features | Qualification does not apply to that build | Encode allowed flags in CI and reject deviations |
| Assuming a qualified compiler qualifies Cargo and all crates | Gaps in the evidence chain | Define the qualification boundary explicitly; vet or qualify what falls outside |
| Ignoring the known-problems list | A documented defect affects your code undetected | Assess each entry per release and record the outcome |
| Treating memory safety as functional safety | Logic errors, timing violations, and bad requirements remain | Requirements, hazard analysis, verification, and independent hardware layers |
| Leaving `panic` behavior unspecified | Unwinding or undefined recovery in a safety context | Set `panic = "abort"` where required and handle faults through explicit error paths and a safe-state handler |
| Silent integer overflow in release builds | Wrong commands to actuators | Keep `overflow-checks = true` or use checked and saturating operations |
| Unbounded loops and dynamic allocation in the safety path | Non-deterministic timing and exhaustion | Static allocation, bounded loops, fixed-capacity collections |
| Mixing `unsafe` throughout the code base | Undermines the value of Rust's guarantees | Confine `unsafe` to small, separately verified modules; use `#![forbid(unsafe_code)]` elsewhere |
| Relying on development aids (Miri, sanitizers, Clippy) as unqualified evidence | Claims cannot be supported by the assessor | Use them for defect finding; base compliance evidence on qualified or independently verified means |
| Unpinned CI environment | Cannot reproduce the released binary | Pin container digests, toolchain manifest, and lockfile |
| Underestimating the process burden | Schedule slips even though the compiler is qualified | Plan for safety plan, reviews, traceability, and assessment from the start |
| Taking vendor claims at face value | Certificate scope mismatched to your project | Read the certificate, safety manual, and scope statement; confirm with your assessor |

### Best Practices

**Key Points**

- **Start with the standard and integrity level**, then choose the toolchain whose certificate and safety manual cover them. Confirm scope with your assessor early.
- **Pin and archive** the toolchain, dependencies, and build environment; make every safety release reproducible.
- **Constrain the language** with lints, coding guidelines, and code review to the features covered by the specification and qualification evidence.
- **Keep the safety-related code small.** Smaller components are cheaper to specify, test, review, and, if needed, formally verify.
- **Separate safety and non-safety software** with defined, validated interfaces and freedom-from-interference mechanisms; keep ROS 2 and machine-learning components on the non-safety side.
- **Design to fail safe.** Treat missing, stale, invalid, or out-of-range data as a fault and drive to a safe state; rely on an independent hardware layer as the final backstop.
- **Track the known-problems list** and record an assessment for each entry on every toolchain release.
- **Vet the supply chain.** Minimize dependencies, vendor sources, and enforce policies with `cargo-vet` and `cargo-deny`.
- **Measure coverage at the level the standard demands** and understand what your coverage tool supports for Rust.
- **Use formal methods selectively** on the highest-risk kernels (limiters, state machines, parsers) where they provide evidence that testing cannot.
- **Follow the ecosystem.** The Safety-Critical Rust Consortium, the Rust project's specification work, and vendor release notes will change what is possible; revisit decisions periodically.
- **Involve the assessor early** and treat their feedback as a requirement on the safety case.

### Conclusion

A qualified Rust toolchain provides the compiler-side evidence that safety standards require: a pinned release, a specification-traced validation effort, a safety manual with usage constraints, a known-problems process, and independent assessment for named standards and integrity levels. Combined with strict coding guidelines, minimal dependencies, requirements-based verification with structural coverage, architectural separation between safety and non-safety software, and independent hardware safety layers, it allows Rust to be used in safety-related robotics and automation components. The ecosystem is moving quickly, with vendor offerings, standards coverage, specification work, and community guidelines all evolving, so certificates, supported targets, library scope, and tool versions must be verified against current vendor documentation and confirmed with your assessor before being cited in a safety case.

**Related Topics**

- Ferrocene Language Specification and traceability of tests to specification paragraphs
- Safety-Critical Rust Consortium and Rust coding guidelines for safety-critical code
- IEC 61508, ISO 26262, ISO 13849, and IEC 62061 software requirements in detail
- Tool qualification methods: increased confidence from use, validation, and process evaluation
- MC/DC coverage for Rust and object-code coverage strategies
- Formal verification of Rust with Kani, Creusot, Prusti, Verus, and Flux
- `no_std` and `core`-only design for certified components
- Freedom from interference: MPU configuration, hypervisors, and mixed-criticality systems
- Supply chain assurance with `cargo-vet`, `cargo-deny`, and reproducible builds
- Ada and SPARK versus Rust for high-integrity systems