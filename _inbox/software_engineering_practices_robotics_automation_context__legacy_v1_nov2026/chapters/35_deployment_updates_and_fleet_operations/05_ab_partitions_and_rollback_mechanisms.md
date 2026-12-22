## A/B Partitions and Rollback Mechanisms


### Scope and Learning Objectives

An **A/B (dual-slot) partition scheme** keeps two complete, independently bootable copies of a software component, normally the kernel and root filesystem. The running copy is never modified during an update. The new version is written to the inactive copy, the bootloader is told to try it, and a **rollback mechanism** returns to the known-good copy if the trial fails.

For robots, this is the main defense against a failed update that would otherwise need a site visit. A bad image, a power cut mid-write, or a kernel that never reaches user space should all end with the robot back on its previous working software.

After this topic you should be able to:

- Design a partition layout and size it for A/B operation.
- Explain the slot lifecycle (staged, trial, good, bad) and the metadata the bootloader needs.
- Compare boot-counting implementations in U-Boot, systemd-boot, RAUC, Android-style boot control, NVIDIA Jetson, Raspberry Pi `tryboot`, and MCUboot.
- Define a health gate, a commit policy, and the watchdog chain that make automatic rollback reliable.
- Handle persistent data, schema migrations, and anti-rollback interaction across slots.
- Coordinate A/B updates across a host computer and subordinate microcontrollers.
- Build a failure-injection test matrix that proves rollback works.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Slot** | One bootable copy of the system (for example a kernel plus root filesystem). Slots are named A and B |
| **Active slot** | The slot the bootloader will try to boot next |
| **Current slot** | The slot the system actually booted from. It differs from the active slot during a failed trial |
| **Inactive slot** | The slot not currently running, and the only legal target for writing an update |
| **Trial boot** | A boot of a newly written slot that is not yet trusted. It must be confirmed or it reverts |
| **Boot attempts / tries left** | A per-slot counter the bootloader decrements on each boot until the slot is confirmed |
| **Mark good / commit** | Declaring the current slot healthy so the bootloader keeps using it |
| **Mark bad** | Declaring a slot unbootable so the bootloader skips it |
| **Rollback / fallback** | Switching back to the previous slot, automatically or on command |
| **Health gate** | The post-boot check that decides between commit and rollback |
| **Slot metadata** | The persisted state (order, counters, flags) the bootloader reads at every boot |

**Key Points**

- The safety property is that the bootloader can always find at least one slot that booted successfully before.
- The mechanism depends on four pieces working together: atomic metadata updates, a boot counter, a health gate that can confirm, and a watchdog so a hung system still counts as a failed boot.

### What A/B Protects Against, and What It Does Not

| Failure | Handled by A/B? | Notes |
| --- | --- | --- |
| Power loss while writing the update | Yes | The running slot is untouched |
| Corrupt or truncated image | Yes | Detected before switching, or the trial fails |
| Kernel or init fails to start | Yes | Boot counter expires, bootloader falls back |
| System boots but a core service crashes | Only with a health gate | Boot success alone proves little |
| System hangs without panicking | Only with a watchdog | A hang does not consume tries unless something resets the board |
| Incompatible persistent data or schema migration | No | Rollback restores code, not data |
| Corrupted bootloader or its metadata | No (needs separate redundancy) | A/B for the rootfs does not make the bootloader redundant |
| Mismatch with microcontroller or peripheral firmware | No (needs coordination) | See the multi-component section |
| Logic bug that passes the health gate | No | Fleet-level staged rollout and abort rules apply |
| Downgrade to a vulnerable version | Conflicts | Rollback and anti-rollback protection must be designed together |

### Partition Layout

#### Typical Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 310" width="100%" role="img" aria-label="A/B partition layout showing bootloader, boot slots, root filesystem slots, and persistent data">
<rect width="820" height="310" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">A/B Partition Layout (svg_diagram)</text>
<rect x="30" y="70" width="110" height="80" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="85" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Bootloader</text>
<text x="85" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">+ env (x2)</text>
<rect x="140" y="70" width="80" height="80" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="180" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Boot A</text>
<text x="180" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">kernel, dtb</text>
<rect x="220" y="70" width="80" height="80" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="260" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Boot B</text>
<text x="260" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">kernel, dtb</text>
<rect x="300" y="70" width="170" height="80" fill="#dcfce7" stroke="#15803d" stroke-width="4" />
<text x="385" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Rootfs A</text>
<text x="385" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">read-only, verified</text>
<rect x="470" y="70" width="170" height="80" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="555" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Rootfs B</text>
<text x="555" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">read-only, verified</text>
<rect x="640" y="70" width="150" height="80" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="715" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">/data</text>
<text x="715" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">persistent, shared</text>
<line x1="385" y1="186" x2="385" y2="154" stroke="#334155" stroke-width="2" marker-end="url(#abarrow)" />
<text x="385" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">ACTIVE (running)</text>
<line x1="555" y1="186" x2="555" y2="154" stroke="#334155" stroke-width="2" marker-end="url(#abarrow)" />
<text x="555" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">INACTIVE (update target)</text>
<line x1="715" y1="186" x2="715" y2="154" stroke="#334155" stroke-width="2" marker-end="url(#abarrow)" />
<text x="715" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">survives slot switches</text>
<rect x="30" y="235" width="360" height="50" rx="8" fill="#fae8ff" stroke="#a21caf" stroke-width="2" />
<text x="210" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Slot metadata (per slot)</text>
<text x="210" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">boot order, tries left, good / bad flag</text>
<rect x="430" y="235" width="360" height="50" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="2" />
<text x="610" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Config, calibration, logs, identity</text>
<text x="610" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">live on /data, never inside a slot image</text>
</svg>

Design choices for the layout:

- **Symmetric slots.** Each slot has identical size and contents. The U-Boot RAUC bootmeth, for example, assumes a symmetric layout where each slot is a pair of a boot partition (kernel image) and a root filesystem partition.
- **Kernel and device tree per slot.** The kernel must match the modules in the root filesystem it boots, so keep them paired in the same slot. A shared kernel across slots breaks rollback.
- **Read-only root filesystem.** Mount the slot read-only (and ideally verified, for example with dm-verity) and overlay writable paths (`/var`, `/etc` overrides, logs) from `/data` or tmpfs. This keeps the inactive-slot image identical to what was signed and shipped.
- **Single persistent data partition shared by both slots.** Device identity, calibration, maps, logs, and configuration overrides live here.
- **Redundant bootloader and metadata.** A/B for the root filesystem does not protect the bootloader itself (see the resilience section).

#### Sizing

Flash capacity must cover both slots plus everything else:

$$S_{flash} \ge S_{bl} + S_{env} + 2\,S_{boot} + 2\,S_{root} + S_{data} + S_{reserve}$$

Choose each slot to hold the image plus growth margin $g$:

$$S_{root} \ge (1 + g)\,S_{image}$$

Example: with $S_{data} = 8$ GB, $S_{root} = 4$ GB, $S_{boot} = 128$ MB, and about 64 MB for bootloader and environment, the total is about 16.3 GB before any reserve. A rootfs that previously used the whole disk now gets half the space. NVIDIA's Jetson documentation notes that with rootfs redundancy enabled, each rootfs partition is half the size the rootfs would be without it.

Flash wear: each update writes a full slot, so yearly writes are roughly $W = u \cdot S_{image}$ for $u$ updates per year. A weekly 2 GB image is about 104 GB per year. Compare that against the storage device's rated endurance, since eMMC and SD cards vary widely.

### Slot State Machine and Metadata

Every bootloader implementation stores the same few facts per slot. Android's boot control model is a clear reference: each slot carries a retry count and two flags (successful, unbootable). The framework is responsible for marking a boot successful. When the updater activates a slot, the bootloader resets the retry count to a positive value (typically 3) and clears the unbootable and successful flags. The documentation describes this as the only way to clear the unbootable flag.

```mermaid
stateDiagram-v2
    [*] --> Good
    Good --> Staged : update written to this slot
    Staged --> Trial : slot selected for next boot, tries set
    Trial --> Trial : boot attempt consumed, tries remain
    Trial --> Good : health gate passed, mark good
    Trial --> Bad : tries exhausted or marked bad
    Bad --> Staged : new update overwrites slot
    Bad --> Good : manual repair and verification
```

Bootloader decision logic at every power-on:

```mermaid
flowchart TD
    P[Power on] --> L[Bootloader loads slot metadata]
    L --> V{Metadata valid?}
    V -- no --> R[Use redundant copy or safe defaults]
    V -- yes --> S[Pick first slot in boot order that is not marked bad]
    R --> S
    S --> T{Tries left greater than zero?}
    T -- no --> M[Mark slot bad and try next slot]
    M --> S
    T -- yes --> D[Decrement tries and persist atomically]
    D --> K[Boot kernel with watchdog armed]
    K --> H{Health gate passes before timeout?}
    H -- yes --> G[Mark slot good and reset tries]
    H -- no --> W[Reboot via panic, watchdog, or gate failure]
    W --> L
    S -->|no bootable slot| Z[Fallback to recovery or golden image]
```

Two properties matter most:

1. **The counter is decremented before the kernel starts.** If decrementing happened after a successful boot, a boot that hangs would never consume a try.
2. **Metadata writes are atomic.** Switching slots must be a single, power-fail-safe write (see the resilience section).

### Boot-Counting Implementations

#### U-Boot Boot Count Limit

U-Boot's `bootcount` feature detects repeated failed boots. According to the U-Boot documentation, after a power-on reset `bootcount` starts at 1, and when `upgrade_available` is non-zero each reboot increments it. If `bootcount` exceeds `bootlimit`, U-Boot runs `altbootcmd` instead of `bootcmd`. Two behaviors deserve attention:

- If `bootlimit` is not defined, the feature is disabled.
- If it is enabled but `altbootcmd` is not defined, U-Boot drops into interactive mode and stays there. A robot with no operator on a console would be stuck, so always define `altbootcmd`.

Userspace is responsible for resetting `bootcount` to 0 on a successful boot, and the documentation says to set `upgrade_available` and `bootcount` to 0 after success. The `upgrade_available` flag exists so that `bootcount` is saved only during a pending upgrade, which also avoids writing the counter on every reboot (relevant for flash wear).

**Example** (illustrative environment, adapt to your board and verify before use)

```text
bootlimit=3
boot_slot=A
upgrade_available=0
bootcount=0

set_rootpart=if test "${boot_slot}" = "B"; then setenv rootpart 3; else setenv rootpart 2; fi
bootcmd=run set_rootpart; run load_and_boot
altbootcmd=if test "${boot_slot}" = "A"; then setenv boot_slot B; else setenv boot_slot A; fi; setenv upgrade_available 0; setenv bootcount 0; saveenv; reset
```

On the Linux side the update agent switches slots and later commits. Writing the three variables in a single environment write matters, because a power cut between separate writes could leave `boot_slot` pointing at the new slot with `upgrade_available` still 0, and then the trial slot would boot with no fallback armed:

```bash
# Install phase: one batched write so the switch is a single atomic environment update
cat > /tmp/trial.env <<'EOF'
boot_slot B
bootcount 0
upgrade_available 1
EOF
fw_setenv -s /tmp/trial.env
reboot

# Commit phase, after the health gate passes
cat > /tmp/commit.env <<'EOF'
upgrade_available 0
bootcount 0
EOF
fw_setenv -s /tmp/commit.env
```

[Unverified] that `fw_setenv -s` batches variables into one environment write for your tool version, and the exact `bootcmd` details depend on your board. Test both, including a power cut during `fw_setenv`.

#### RAUC with U-Boot or GRUB

RAUC's U-Boot interface relies on environment variables named `BOOT_<bootname>_LEFT`, which hold the remaining attempts for each slot, and a `BOOT_ORDER` variable that lists which slot to try first. The boot script that interprets them lives in your bootloader configuration, and RAUC ships an example in its `contrib` directory. For GRUB the interface uses `<bootname>_OK`, `<bootname>_TRY`, and `ORDER` variables.

For confirmation, RAUC provides `status mark-good` and `status mark-bad`, which tell the bootloader through its interface that a boot succeeded or failed. RAUC's documentation stresses that detecting an invalid boot is often impossible (nothing boots, or the system crashes later), so the system should use a hardware watchdog during boot and the bootloader should treat watchdog resets as failed boots.

Typical behavior: Home Assistant OS, which uses RAUC, makes three attempts per boot slot before reverting to the other slot, though the exact logic depends on the bootloader integration. One design choice in U-Boot's RAUC bootmeth is an option to reset all slot tries to their defaults if every slot has zero tries left. This prevents a lock-up in the bootloader, but a fleet with two bad slots would then loop between them indefinitely, so decide deliberately.

#### systemd-boot Automatic Boot Assessment

systemd-boot implements boot counting on top of the Boot Loader Specification. The counters are stored in the boot entry's file name: the first number is the tries left, and a second number counts completed tries. Enabling it is as simple as writing the try count (for example `echo 3 > /etc/kernel/tries`), after which newly created entries carry counters. A boot is considered successful when `boot-complete.target` is reached, and `systemd-bless-boot.service` then marks the entry good, turning off boot counting for it. Entries marked bad sort to the end of the boot menu.

To make your own services part of the success definition, order them before the target:

```ini
# /etc/systemd/system/robot-health.service
[Unit]
Description=Robot core health check
After=robot-core.service
Requires=robot-core.service
Before=boot-complete.target

[Service]
Type=oneshot
ExecStart=/usr/local/sbin/robot-health-check.sh

[Install]
WantedBy=boot-complete.target
```

A failing unit that is a dependency of `boot-complete.target` prevents the target from being reached, so the entry is never blessed. The optional `systemd-boot-check-no-failures.service` can additionally require that no unit has failed.

#### Android-Style Boot Control

Android's A/B scheme defines the pattern many embedded stacks copy: the updater queries the boot control HAL, writes the unused slot, sets it active, and reboots. On a successful boot the Android framework calls `markBootSuccessful`. If a slot is not marked successful, the bootloader decrements the retry count on each boot, and the slot becomes unbootable when retries run out. Useful as a metadata model even if you are not running Android.

#### NVIDIA Jetson Rootfs Redundancy

On Jetson Orin, root filesystem redundancy is built on the A/B bootloader update mechanism. It is disabled by default. The flash-time options `ROOTFS_AB=1` and `ROOTFS_RETRY_COUNT_MAX` enable it and set the maximum retries. NVIDIA describes it as an advanced feature for customers who can create customized rootfs images. The `nvbootctrl` tool inspects and switches slots (`dump-slots-info`, `set-active-boot-slot`), and a service calls `nvbootctrl verify` to validate the rootfs boot. If the device fails to boot the configured number of consecutive times, it fails over to the unused rootfs slot. The retry counts live in a scratch register.

A forum thread on an Orin Nano reports a limitation worth planning for. When the kernel panicked but no warm reset occurred, the retry counter was not consumed and no fail-over happened. This is user-reported and may depend on the release, but it illustrates the general rule: the counter only advances on boot attempts the bootloader observes, so panics and hangs must lead to a reset (kernel `panic=` timeout, hardware watchdog).

#### Raspberry Pi tryboot

The Raspberry Pi bootloader provides a one-shot trial rather than a counter. An `autoboot.txt` file (limited to 512 bytes) names the default `boot_partition` and a different partition in a `[tryboot]` section. Rebooting with `sudo reboot "0 tryboot"` boots the `[tryboot]` partition once. The `tryboot` flag is cleared automatically, so any later normal reboot returns to the default partition. To commit, the update service swaps the `boot_partition` values in `autoboot.txt`.

Because the trial is single-shot, a hang is recovered by power cycling the board, which then boots the old partition. A hardware watchdog still helps by forcing that reset without a human.

#### MCUboot for Microcontrollers

MCUboot supports swap-based and overwrite-based upgrades, chosen at build time. In the swap modes, the bootloader performs a "test" swap and boots the new image. If the application does not confirm it, MCUboot performs a "revert" swap on the next reset, so devices should make the swap permanent only after a self-test. Revert needs a mode that supports it: swap-using-move or swap-using-offset work, while in overwrite-only mode the previous image is gone as soon as the swap happens and confirmation has no effect. Direct-XIP mode can also support revert when configured for it. The swap-using-scratch algorithm carries a note that it may be removed in the future, so prefer swap-using-move for new designs.

```c
#include <zephyr/dfu/mcuboot.h>

void confirm_after_self_test(void)
{
    if (!boot_is_img_confirmed()) {
        if (self_test_passes()) {
            boot_write_img_confirmed();  /* make the test image permanent */
        }
        /* otherwise do nothing: the next reset reverts to the old image */
    }
}
```

[Unverified] the exact Zephyr function names in this session. Confirm them against your Zephyr version.

#### Comparison

| Mechanism | Trial semantics | Where the state lives | Rollback trigger | Notes |
| --- | --- | --- | --- | --- |
| U-Boot `bootcount` | Counter plus `altbootcmd` | U-Boot env or a bootcount backend | Counter exceeds `bootlimit` | Must define `altbootcmd` |
| RAUC + U-Boot / GRUB | `BOOT_x_LEFT`, `BOOT_ORDER` (U-Boot) or `_OK`/`_TRY`/`ORDER` (GRUB) | Bootloader environment | Tries reach zero | `mark-good` and `mark-bad` commands |
| systemd-boot | Counters in entry file names | ESP file names | Tries reach zero | `boot-complete.target` defines success |
| Android boot control | Retry count plus successful and unbootable flags | Bootloader metadata | Retries exhausted | Framework calls `markBootSuccessful` |
| Jetson rootfs redundancy | Retry counts in scratch register | SoC scratch register and slot metadata | Consecutive boot failures | Needs reset on panic or hang |
| Raspberry Pi `tryboot` | One-shot flag | Bootloader flag and `autoboot.txt` | Any later normal reboot | No counter. Commit by swapping `autoboot.txt` |
| MCUboot | Test image plus confirm | Image trailer in flash | Reset without confirm | Needs swap-move, swap-offset, or direct-XIP revert |

### Defining Success: Health Gates and the Watchdog Chain

A boot that merely reaches a shell proves little for a robot. Layer the checks:

| Layer | Question | Example check |
| --- | --- | --- |
| Bootloader | Did the kernel load? | Slot counter consumed, kernel started |
| Init | Did the init system reach its target? | `multi-user.target` or a custom target reached |
| Services | Are core services running? | Core robot services active, no failed units |
| Hardware | Do required devices enumerate? | Motor controller, lidar, camera nodes present |
| Behavior | Does the stack work in a safe mode? | Self-test with actuators disabled passes |
| Fleet | Can it reach the backend? | Authenticated check-in succeeds |
| Soak | Does it stay healthy? | No crash loops over a defined window |

**Commit timing.** Commit too early and a latent defect becomes permanent. Commit too late and slow starts (cold storage, first-boot migration) cause false rollbacks. Use an explicit gate with a timeout, and keep it cheap and deterministic.

#### Watchdog Chain

A hang must still end in a reset the bootloader counts as a failed attempt:

1. **Kernel panic reboot.** Set the kernel `panic=<seconds>` parameter so a panic reboots rather than waits.
2. **Hardware watchdog.** Enable it as early as the bootloader or kernel can, and have systemd feed it (`RuntimeWatchdogSec=` in the manager configuration). This catches hangs the kernel cannot report.
3. **Service watchdog.** Use `WatchdogSec=` with `Restart=on-watchdog` for the core robot service.
4. **Bootloader treats watchdog resets as failed boots.** RAUC's documentation calls this out explicitly, so check that your bootloader integration does so.

[Unverified] in this session: the specific directive names above come from established systemd and kernel documentation and were not re-fetched.

#### Worked Example: Health Gate with RAUC

```ini
# /etc/systemd/system/ota-health-gate.service
[Unit]
Description=Post-update health gate
After=multi-user.target robot-core.service
Wants=robot-core.service

[Service]
Type=oneshot
ExecStart=/usr/local/sbin/ota-health-gate.sh
TimeoutStartSec=300

[Install]
WantedBy=multi-user.target
```

```bash
#!/bin/sh
# /usr/local/sbin/ota-health-gate.sh  (illustrative)
set -eu
log()  { logger -t ota-health "$*"; }
fail() { log "health gate failed: $1"; rauc status mark-bad; systemctl --no-block reboot; exit 1; }

# Run the full gate only for a pending trial, not on every normal boot
[ -e /data/ota/trial ] || exit 0

for unit in robot-core.service fleet-agent.service; do
    systemctl is-active --quiet "$unit" || fail "$unit inactive"
done

for dev in /dev/ttyMCU0 /dev/video0; do
    [ -e "$dev" ] || fail "missing device $dev"
done

sleep 60   # soak window
if systemctl is-failed --quiet robot-core.service; then fail "robot-core failed during soak"; fi

curl -fsS --max-time 10 https://fleet.example.com/healthz >/dev/null || fail "backend unreachable"

rauc status mark-good
rm -f /data/ota/trial
log "slot committed"
```

The RAUC system configuration pairs each slot with its bootloader name:

```ini
[system]
compatible=amr-compute-v2
bootloader=uboot

[keyring]
path=/etc/rauc/ca.cert.pem

[slot.rootfs.0]
device=/dev/mmcblk0p2
type=ext4
bootname=A

[slot.rootfs.1]
device=/dev/mmcblk0p3
type=ext4
bootname=B
```

[Unverified] in this session: the exact effect of `rauc status mark-bad` for your bootloader and RAUC version. Test it on target hardware.

### Rollback Types and Triggers

| Type | Trigger | Who decides | Notes |
| --- | --- | --- | --- |
| **Boot-level** | Tries exhausted | Bootloader | Fully automatic, catches non-booting images |
| **Health-gate** | Gate fails or times out | Agent on the device | Marks slot bad and reboots into the old slot |
| **Watchdog** | Hang or panic leading to reset | Hardware plus bootloader | Needs reset-aware bootloader |
| **Post-commit (soak)** | Defect appears after commit | Operator or fleet system | The old slot stays intact until the next update overwrites it, so a switch-back remains possible for a window |
| **Fleet-level** | Abort rule fires for a cohort | Orchestrator | Issues rollback or pin commands to devices already updated |

#### Rollback and Anti-Rollback Together

Security policy forbids installing older versions, yet rollback runs older code. Reconcile them with two separate numbers:

- A **release sequence** that increases with every release, used for ordering and for rejecting replayed update manifests.
- A **minimum security version** (a security epoch) that rises only when a release fixes a vulnerability that must never return.

Rollback to any slot at or above the minimum security version stays legal. If you burn a hardware anti-rollback counter (fuse or monotonic counter), do it only after the new version has been committed and has passed a soak window, because afterwards the old slot can no longer boot and rollback is gone. [Inference] This is a design pattern rather than a standard requirement.

### Data, Schema, and State Across Slots

Rollback restores code, never data. Both slots share `/data`, so the data format becomes a compatibility contract.

| Data | Where it lives | Rule |
| --- | --- | --- |
| Device identity (certificates, keys, IDs) | `/data` or secure element | Never inside a slot image. Rollback must not change identity |
| Calibration and maps | `/data` | Versioned format, readable by N and N-1 |
| Configuration overrides | `/data` | Image holds defaults, `/data` holds overrides |
| Logs and crash dumps | `/data` | Keep across rollbacks for diagnosis |
| Application database | `/data` | Expand and contract migrations |

**Expand and contract.** (1) Release N writes data that both N-1 and N can read. (2) Only after N is committed and stable does release N+1 depend on the new format. (3) A later release removes the old format. Never combine an irreversible migration with the first boot of new code. If a migration is unavoidable, take a backup or snapshot of the affected data first and keep it until commit.

**First-boot work.** Do expensive or irreversible first-boot tasks (migrations, index rebuilds, model conversion) after the commit decision, or make them reversible. Otherwise a slow or failing first-boot task turns a healthy image into a false rollback.

### Bootloader and Metadata Resilience

The slot switch is only as safe as the metadata write behind it.

- **Atomic switch.** Express "try slot B once" as a single write: one variable, one file rename, or one batched environment update. Multiple dependent writes can be interrupted between steps.
- **Redundant environment.** Store bootloader environment or metadata in two copies with checksums so a power cut during a write leaves one valid copy. U-Boot supports redundant environment storage as a build option. [Unverified] in this session for your configuration.
- **Bootloader redundancy.** NVIDIA's Jetson documentation describes a bootloader update process that keeps a workable bootloader partition available during an update. eMMC devices also offer two hardware boot partitions, which can hold redundant bootloader copies. Treat bootloader updates as rare, separately tested operations, because they are not covered by rootfs A/B.
- **Slot pairing.** Everything that must match the rootfs (kernel, modules, device tree, firmware blobs, FPGA bitstreams) belongs to the same slot or must be version-checked at boot.
- **Last-resort fallback.** Keep a recovery image or a read-only golden slot that is never updated by the normal path, for the case where both slots are bad.

### Robot-Specific Design Considerations

#### Rollback Time Budget

Rollback is not instant. Each failed attempt costs a boot plus the gate timeout (or the watchdog timeout for a hang), and then the old slot must boot. With $k$ attempts, boot time $T_{boot}$, and gate timeout $T_{gate}$:

$$T_{max} = k\,(T_{boot} + T_{gate}) + T_{boot}$$

Example: $k = 3$, $T_{boot} = 90$ s, $T_{gate} = 120$ s gives $3 \times 210 + 90 = 720$ s, about 12 minutes of downtime. With $k = 1$ it is 300 s. [Inference] Lower $k$ reduces worst-case downtime but raises the chance that a transient failure (slow first boot, brief storage hiccup) causes a false rollback. Choose it from measured boot-time variance on your hardware.

#### Safety and Motion

- Run the trial boot with the robot docked, charged, and stationary. Enforce preconditions locally in the agent.
- [Inference] Consider starting a trial slot in a motion-inhibited state, so the self-test runs with actuators disabled and motion is enabled only after the gate passes.
- Rollback itself runs the older software against the current hardware state. Confirm that the older slot is safe with current calibration and peripheral firmware.
- Changes to safety-related software may require re-assessment under the functional-safety framework that applies to your product. Confirm with your safety engineer.

#### Multi-Component Coordination

A robot with a host computer plus motor-controller and sensor microcontrollers needs the slots to stay compatible. Treat the whole set of images as one update with two-phase behavior: stage everything, trial everything, then confirm everything or revert everything.

```mermaid
sequenceDiagram
    participant H as Host Agent
    participant M as MCU Bootloader
    participant B as Host Bootloader
    H->>H: Stage host image to inactive slot
    H->>M: Transfer MCU image to secondary slot
    H->>M: Request test swap
    H->>B: Set host trial boot
    H->>H: Reboot host and reset MCU
    Note over M: MCU boots new image in test state
    B->>H: Boot new host slot
    H->>H: Run health gate including MCU handshake
    alt All components healthy
        H->>M: Confirm new MCU image
        H->>B: Mark host slot good
    else Any failure
        H->>B: Mark host slot bad and reboot
        H->>M: Reset MCU without confirming
        Note over M: Unconfirmed image reverts on reset
    end
```

Key rules: the host's rollback path must also reset the MCU so its unconfirmed test image reverts, and the compatibility matrix (host version to MCU version) must be checked before staging, not discovered during the trial.

### Alternatives and Complements

| Approach | Rollback model | Trade-off |
| --- | --- | --- |
| A/B partitions | Switch slots | Doubles root storage, simple and robust |
| libostree-style deployments | Switch to a previous deployment | The project provides atomic, versioned, incremental updates with less duplicated storage, but setup is more complex |
| Snapshot filesystems (btrfs, ZFS) | Roll back to a snapshot | Needs filesystem and bootloader support, less common on small embedded devices |
| NixOS-style generations | Boot an earlier generation | NixOS exposes systemd-boot automatic boot assessment as an option |
| Single slot plus recovery partition | Re-flash from recovery | Cheapest storage, but the trial itself is not protected |
| Three slots (A, B, golden) | Golden image of last resort | Extra storage for stronger recovery |
| Container image rollback | Redeploy previous image digest | Covers applications only, not kernel, OS, or bootloader |

### Failure-Injection Test Matrix

Rollback that was never tested does not exist. Automate these cases on real hardware (or a faithful emulator) in a loop:

| Injected failure | Expected result |
| --- | --- |
| Power cut at several points during image write | Old slot still boots, no switch occurred |
| Power cut during the slot-switch metadata write | Either old or new slot boots with consistent counters, never a half-state |
| Truncated or bit-flipped payload | Rejected before switching, or trial fails and reverts |
| Kernel that panics immediately | Reboots, counter consumed, fallback after the limit |
| Kernel that hangs with no panic | Watchdog reset, counter consumed, fallback |
| Init or core service crash-loop | Health gate fails, slot marked bad, fallback |
| Health gate never runs (script missing) | Timeout leads to failed boot and fallback |
| Backend unreachable during gate | Defined behavior (fail or defer), tested both ways |
| Data migration fails on first boot | No irreversible damage, old slot still reads data |
| Metadata copy corrupted | Redundant copy used or safe defaults applied |
| Both slots marked bad | Recovery or golden image boots, device reports |
| Disk full on `/data` during trial | Gate fails cleanly, no corruption |
| Repeated update and rollback cycles | No counter drift, no storage leak |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| `altbootcmd` undefined | Device stops at the U-Boot prompt after the limit | Always define and test it |
| Counter decremented after boot success | Hangs never consume a try | Decrement before booting the kernel |
| No hardware watchdog | Hung robot never recovers | Arm a watchdog early, treat watchdog resets as failed boots |
| Panic does not reset the board | Retry counter not consumed (reported on Jetson) | Kernel `panic=` timeout plus watchdog |
| Auto-commit at "kernel started" | Broken update becomes permanent | Explicit multi-layer health gate |
| Multiple non-atomic metadata writes | Power cut leaves unprotected trial | Single batched write, redundant copies |
| Shared kernel across slots | Module mismatch on rollback | Keep kernel and modules paired per slot |
| Identity stored in the slot image | Rollback changes or loses identity | Keep identity on `/data` or a secure element |
| Irreversible migration with first boot | Rollback cannot read data | Expand and contract, migrate after commit |
| Burning anti-rollback fuse too early | Rollback becomes impossible | Bump only after commit and soak |
| Never testing rollback | Failure discovered in the field | Automated failure-injection suite |
| Rootfs update without MCU coordination | Host and MCU versions mismatch | Update set with two-phase confirm |
| Retry limit too high | Long downtime during a bad rollout | Compute $T_{max}$ and tune $k$ |

### Hands-On Lab

1. Create a GPT layout with bootloader area, two boot partitions, two root filesystems, and a shared `/data`. Make the root filesystems read-only with writable overlays on `/data`.
2. Choose a boot-counting backend for your platform (U-Boot `bootcount`, RAUC with U-Boot, or systemd-boot) and configure two or three attempts per trial.
3. Write the update agent steps: write the inactive slot, switch with one atomic metadata write, create the trial marker, reboot.
4. Implement the health gate as a unit ordered after your core services, and make it the only code path that marks a slot good.
5. Enable kernel `panic=` reboot and a hardware watchdog, and confirm the bootloader counts a watchdog reset as a failed boot.
6. Run the full failure-injection matrix in an automated loop, including power cuts at random points during write and during the metadata switch.
7. Measure $T_{boot}$ and the time to fall back, and compare with the formula for your chosen retry count.
8. Add an expand-and-contract data migration, ship a version that migrates, and prove that rolling back before commit still works.

### Verification Notes

Items checked against sources during preparation:

- U-Boot `bootcount`, `bootlimit`, `altbootcmd`, and `upgrade_available` semantics, including the interactive-mode fallback when `altbootcmd` is missing.
- systemd-boot boot counting stored in entry file names, `boot-complete.target`, `systemd-bless-boot.service`, and the `/etc/kernel/tries` enabling method.
- RAUC bootloader interfaces (`BOOT_<bootname>_LEFT` for U-Boot, `<bootname>_OK`, `_TRY`, and `ORDER` for GRUB), the `mark-good` and `mark-bad` commands, the watchdog recommendation, and the U-Boot RAUC bootmeth's symmetric layout and all-zero-tries option.
- MCUboot test, confirm, and revert behavior, the swap-mode requirement for revert, and the note about swap-using-scratch.
- Android boot control concepts (`markBootSuccessful`, retry count, successful and unbootable flags).
- NVIDIA Jetson rootfs redundancy options, `nvbootctrl`, fail-over behavior, halved partition sizes, and the forum-reported panic limitation (user-reported, release-specific).
- Raspberry Pi `autoboot.txt` and `tryboot` flow.

**Not verified in this session; confirm before relying on them:**

- The U-Boot environment script details, `fw_setenv -s` batching behavior, and redundant environment build options for your board.
- Zephyr function names in the MCUboot snippet.
- Exact `rauc status mark-bad` behavior per bootloader and RAUC version.
- Systemd watchdog directive names, kernel `panic=` semantics, and eMMC hardware boot partition details (established documentation, not re-fetched).
- The security-epoch and release-sequence split, which is a design pattern and not taken from a standard.
- The sizing and rollback-time formulas, which are simplified models.
- Applicability of functional-safety requirements to your robot.

**Conclusion**

A/B partitions turn a risky in-place update into a safe two-step operation: write the inactive slot, then switch with a single atomic metadata change and prove the new slot healthy before trusting it. The rollback guarantee comes from the whole chain, not the second partition alone: atomic slot metadata, a counter decremented before boot, a health gate that is the only path to commit, a watchdog that converts hangs into counted failures, and data that stays compatible across versions. Layer this with coordinated MCU updates, anti-rollback policy that preserves a rollback window, and automated failure injection, and a robot can recover from a bad release without anyone visiting the site.

**Next Steps**

- Pick a boot-counting stack for your main compute platform and reproduce the failure-injection matrix on real hardware.
- Define the health gate and commit policy for your robot, including motion-inhibited trials.
- Specify the host-to-MCU update set and compatibility matrix.
- Decide how the anti-rollback counter and rollback window interact in your key and version policy.

**Related Topics**

- Secure boot, dm-verity, and verified root filesystems
- Anti-rollback counters, fuses, and secure elements
- Bootloader internals (U-Boot, GRUB, systemd-boot, EDK II/UEFI)
- Hardware and software watchdogs on embedded Linux
- Yocto and Buildroot integration for RAUC, SWUpdate, and Mender
- libostree, bootc, and image-based operating systems
- Read-only root filesystems with overlayfs and tmpfs
- Data migration strategies and schema versioning
- MCUboot and SUIT for microcontroller updates
- Recovery modes, golden images, and field recovery procedures
- Fleet-level staged rollouts and abort rules