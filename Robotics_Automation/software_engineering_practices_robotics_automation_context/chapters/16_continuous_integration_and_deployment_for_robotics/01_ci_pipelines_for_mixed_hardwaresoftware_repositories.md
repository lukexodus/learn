## CI Pipelines for Mixed Hardware-Software Repositories


### Overview

CI pipelines for mixed hardware-software repositories address the engineering challenge of applying continuous integration — automated build, test, and validation triggered on every code change — to codebases that span multiple target architectures, toolchains, and execution environments simultaneously: embedded firmware for one or more microcontroller families, application software for a Linux-based compute module, and potentially HDL/FPGA code, all frequently living in a single monorepo or a tightly coupled set of repositories. Unlike a typical web application CI pipeline with one build target and one deployment environment, a robotics CI pipeline must orchestrate fundamentally different build toolchains, test execution environments (including real or simulated hardware), and artifact types within a single, coherent pipeline.

### Key Points

- Mixed hardware-software repositories typically require **multiple, architecturally distinct build stages** (cross-compilation for embedded targets, native compilation for host/compute-module software) that cannot share a single build environment or toolchain.
- Test execution must be **routed to the appropriate environment for each component**: unit tests for pure logic run on standard CI runners, while tests requiring real timing or real I/O must run on specialized runners — emulators, QEMU-based targets, or physical hardware-in-the-loop rigs connected to the CI system.
- **Monorepo vs. multi-repo** structure fundamentally shapes pipeline design: a monorepo requires path-based triggering (only rebuild/retest what changed) to remain fast as the codebase grows, while multi-repo structures require explicit cross-repository version coordination (related to the compatibility matrix concept covered under coordinated firmware/software regression testing).
- **Physical hardware as a CI resource** (HIL rigs, physical dev boards, robot test cells) introduces constraints absent from pure software CI: limited parallelism (a rig can typically run one test campaign at a time), physical setup/teardown time, and the need for queue management across a team sharing scarce hardware.

### Reference Pipeline Architecture

```mermaid
flowchart TB
    COMMIT["Code Commit / Pull Request"] --> DETECT["Change Detection
(which paths changed:
firmware/, software/, hdl/?)"]

    DETECT --> FWBUILD["Firmware Build
(cross-compile toolchain,
target MCU architecture)"]
    DETECT --> SWBUILD["Software Build
(native compile,
host/compute-module architecture)"]
    DETECT --> HDLBUILD["HDL Synthesis
(if applicable,
FPGA toolchain)"]

    FWBUILD --> FWUNIT["Firmware Unit Tests
(host-based, e.g. Unity/CppUTest,
HAL mocked)"]
    SWBUILD --> SWUNIT["Software Unit Tests
(pytest/gtest,
standard CI runners)"]

    FWUNIT --> EMUTEST["Emulator/QEMU Tests
(firmware on emulated target,
no physical hardware needed)"]
    SWUNIT --> INTEGTEST["Integration Tests
(software + mocked or
emulated firmware interface)"]

    EMUTEST --> HILQUEUE["HIL Rig Queue
(shared physical resource,
scheduled/serialized)"]
    INTEGTEST --> HILQUEUE

    HILQUEUE --> HILTEST["HIL Regression Subset
(real firmware + real-time
simulated plant)"]

    HILTEST --> GATE{"All required
stages pass?"}
    GATE -- "No" --> BLOCK["Block merge"]
    GATE -- "Yes" --> ARTIFACT["Publish artifacts:
firmware binary, software
package, compatibility
matrix entry"]
```

### Multi-Toolchain Build Orchestration

A mixed-hardware repository's CI configuration must invoke fundamentally different toolchains for different components, often within the same pipeline run.

**Example** — a CI pipeline configuration (illustrative, in a generic YAML CI syntax) demonstrating parallel, architecturally distinct build stages:

```yaml
# .ci/pipeline.yaml
stages:
  - detect_changes
  - build
  - unit_test
  - hil_test
  - publish

detect_changes:
  script:
    - ./scripts/detect_changed_paths.sh --output changed_paths.json
    # Determines which of firmware/, software/, hdl/ actually changed,
    # so unrelated stages can be skipped on this run

build_firmware:
  stage: build
  image: firmware-cross-toolchain:arm-none-eabi-12.2
  rules:
    - if: '$FIRMWARE_CHANGED == "true"'
  script:
    - cmake -B build -DCMAKE_TOOLCHAIN_FILE=toolchains/arm-cortex-m4.cmake
    - cmake --build build --target firmware.elf
  artifacts:
    paths: [build/firmware.elf]

build_software:
  stage: build
  image: software-build-env:ubuntu-24.04
  rules:
    - if: '$SOFTWARE_CHANGED == "true"'
  script:
    - colcon build --packages-select robot_software
  artifacts:
    paths: [install/]

unit_test_firmware:
  stage: unit_test
  image: firmware-cross-toolchain:arm-none-eabi-12.2
  needs: [build_firmware]
  script:
    - cmake --build build --target run_unity_tests   # host-based, HAL mocked

unit_test_software:
  stage: unit_test
  image: software-build-env:ubuntu-24.04
  needs: [build_software]
  script:
    - colcon test --packages-select robot_software

hil_regression:
  stage: hil_test
  needs: [unit_test_firmware, unit_test_software]
  rules:
    - if: '$FIRMWARE_CHANGED == "true" || $SOFTWARE_CHANGED == "true"'
  tags: [hil-rig-runner]   # routes this job to a runner physically connected to the rig
  script:
    - ./scripts/flash_firmware.sh build/firmware.elf
    - ./scripts/deploy_software.sh install/
    - ./scripts/run_hil_regression_subset.py --corpus critical
  resource_group: hil_rig_01   # serializes access: only one job uses this rig at a time
```

Two mechanisms here are specific to mixed hardware-software CI: the `rules` conditions that skip firmware or software stages entirely when only the other component changed (path-based triggering), and the `resource_group`/`tags` combination that routes HIL-dependent jobs to a specific physical runner and serializes access to a scarce shared resource — neither has an equivalent in a typical pure-software CI pipeline.

### Test Environment Routing

| Test Category | Execution Environment | Physical Hardware Required | Typical Parallelism |
| --- | --- | --- | --- |
| Firmware unit tests (HAL mocked) | Host CI runner, cross-compiled but executed via host-based test framework | No | High (standard CI parallelism) |
| Software unit tests | Standard CI runner, native execution | No | High |
| Firmware-on-emulator tests | QEMU or vendor emulator | No (emulated target) | Moderate (emulator instances are cheap but not free) |
| SIL integration tests | Standard CI runner, simulated plant | No | High (as covered under simulation-based regression testing) |
| HIL regression subset | Dedicated HIL rig runner | Yes | Low — typically serialized per physical rig |
| Physical hardware smoke tests | Dev board or robot test cell | Yes | Very low — often manually scheduled or nightly only |

This routing table is the practical mechanism by which "scale tests to available parallelism" is achieved: the overwhelming majority of commits should only trigger the high-parallelism, no-hardware-required rows, with HIL and physical hardware stages reserved for a filtered, prioritized subset — mirroring the tiering pattern covered under simulation-based regression testing's CI/CD integration.

### Monorepo Path-Based Triggering

```mermaid
flowchart LR
    REPO["Monorepo"]
    REPO --> FWPATH["firmware/
(embedded C, cross-compiled)"]
    REPO --> SWPATH["software/
(ROS 2 application, native)"]
    REPO --> HDLPATH["hdl/
(FPGA logic, synthesis toolchain)"]
    REPO --> SHAREDPATH["shared/
(interface contract definitions,
common message schemas)"]

    CHANGE["Commit touches
software/ only"] --> SKIP1["Skip firmware build
& firmware unit tests"]
    CHANGE --> SKIP2["Skip HDL synthesis"]
    CHANGE --> RUN1["Run software build
& software unit tests"]

    CHANGEB["Commit touches
shared/ (interface contract)"] --> RUNALL["Run ALL stages —
contract change affects
every consumer"]
```

A change confined to `shared/` — the interface contract definitions consumed by both firmware and software — is a special case that must trigger the full pipeline regardless of path-based filtering elsewhere, since a contract change is exactly the category of change most likely to introduce a cross-boundary regression (the same risk addressed by interface contract versioning under coordinated firmware/software regression testing).

### Managing Physical Hardware as a CI Resource

- **Resource pooling and queuing**: because HIL rigs and physical test cells cannot be trivially parallelized like software CI runners, pipelines typically implement an explicit queue or resource-locking mechanism so concurrent pipeline runs do not attempt to use the same physical rig simultaneously.
- **Runner health monitoring**: a physical CI runner attached to hardware can fail in ways a virtual runner cannot (a rig loses calibration, a cable becomes loose, a dev board hangs) — mature setups include periodic self-test jobs that verify the physical runner itself is healthy before accepting real test jobs, distinguishing "test failed" from "rig is broken."
- **Fallback/degradation strategy**: when the only available HIL rig is offline or in use, a pipeline should have a defined policy — block merges entirely, allow merge with HIL testing deferred to a follow-up job, or fall back to a lower-fidelity SIL-only gate — rather than pipelines silently failing or blocking indefinitely.
- **Physical setup/teardown overhead**: unlike a virtual test environment that can be provisioned in seconds, flashing firmware to physical hardware, establishing bus connections, or resetting a physical test cell to a known state can take a non-trivial and sometimes variable amount of time, which affects both pipeline latency expectations and queue-depth planning.

[Inference] Given these constraints, most mature mixed-hardware CI setups reserve physical-hardware-dependent stages for a curated, prioritized subset of commits (e.g., merges to a release branch, or a periodic nightly run) rather than gating every single commit or pull request on rig availability, trading some feedback latency for pipeline throughput and rig availability — though the appropriate balance depends on team size, rig count, and how frequently hardware-relevant regressions actually occur in practice.

### Artifact and Version Coordination

A mixed hardware-software CI pipeline's final output typically includes multiple, distinctly-versioned artifacts that must remain traceable to each other:

```mermaid
flowchart LR
    PIPELINE["CI Pipeline Run
(commit SHA: abc123f)"]
    PIPELINE --> FWBIN["firmware-2.4.0-abc123f.elf"]
    PIPELINE --> SWPKG["software-4.3.0-abc123f.deb"]
    PIPELINE --> MATRIX["Compatibility matrix entry:
fw 2.4.0 + sw 4.3.0
= certified (this run)"]
```

Publishing the compatibility matrix entry as a first-class CI artifact — rather than as a manually-updated document maintained separately from the pipeline — closes the loop with the coordinated regression testing practice: the pipeline that actually exercised a specific firmware/software pairing is the authoritative source that certifies it, rather than a human manually transcribing results after the fact.

### Common Pitfalls

- **Single monolithic pipeline stage regardless of what changed**: rebuilding and retesting firmware, software, and HDL on every commit regardless of which paths actually changed wastes CI time and, more importantly, delays feedback on the specific component an engineer is actually iterating on.
- **HIL rig as an unmanaged shared resource**: without explicit queuing/locking, concurrent pipeline runs attempting to use the same physical rig produce corrupted or misleading results (two test campaigns interleaving on the same hardware) rather than a clear queue-wait, which is a substantially worse failure mode than simply waiting longer.
- **No distinction between "test failed" and "test infrastructure failed"**: without health-checking the physical runner itself, an offline rig or loose cable can present as a wave of test failures, misleading engineers into debugging application code for a problem that is actually a CI infrastructure fault.
- **Artifact/version traceability gaps**: publishing a firmware binary and a software package from the same pipeline run without also recording which specific pairing was validated (i.e., not updating the compatibility matrix as part of the same pipeline) reintroduces the exact coordination gap that coordinated regression testing is meant to close.

### Conclusion

CI pipelines for mixed hardware-software repositories extend conventional continuous integration practice to accommodate multiple build toolchains, multiple test execution environments ranging from standard CI runners to physical HIL rigs, and the coordination challenges of components that must remain compatible across independent version histories. Effective design hinges on path-based triggering to keep the common case fast, deliberate routing of tests to the cheapest environment that can validate them, careful treatment of physical hardware as a scarce, queue-managed resource rather than an infinitely parallel one, and publishing version-pairing traceability as a first-class pipeline artifact rather than a manually-maintained afterthought.

**Related Topics**

- Path-based change detection and monorepo build optimization
- HIL rig resource pooling, queuing, and health-check design
- Coordinated regression testing and compatibility matrix automation
- QEMU and hardware emulation for firmware CI without physical targets
- Cross-compilation toolchain management in CI (Docker images, toolchain versioning)
- Release branch gating strategies for hardware-dependent test stages