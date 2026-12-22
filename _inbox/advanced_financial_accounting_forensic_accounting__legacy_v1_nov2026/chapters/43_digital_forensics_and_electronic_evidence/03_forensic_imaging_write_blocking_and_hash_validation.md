## Forensic Imaging, Write Blocking, and Hash Validation


### Introduction and Scope

**Forensic imaging** is the process of creating a verified, complete, and repeatable copy of digital storage so that analysis can proceed on the copy while the original remains unaltered. **Write blocking** is the set of hardware and software controls that stop any command that could modify the source medium from reaching it during acquisition. **Hash validation** is the use of cryptographic digests to demonstrate that a copy is bit-for-bit identical to its source and that it has not changed since acquisition.

Together these three disciplines form the technical foundation of defensible digital evidence. In Advanced Financial Accounting and Forensic Accounting engagements, the evidence is often located on:

- Workstations and laptops used by accountants, controllers, and treasury staff (spreadsheets, local accounting-software files, browser artifacts, email archives).
- Servers hosting ERP databases, file shares, and mail systems.
- Mobile devices holding chat and payment-app data.
- Removable media such as USB drives used to move ledgers or vendor lists.
- Virtual machines and cloud volumes hosting financial applications.

Imaging preserves artifacts that a simple file copy would lose: deleted files in unallocated space, file-system timestamps, hidden sheets in superseded spreadsheets, fragments of overwritten ledgers, USB connection history, and application caches. These artifacts can establish intent, concealment, and timeline.

**Scope of this reference:** terminology, standards, acquisition principles, storage-technology pitfalls, write-blocker design and validation, acquisition types and image formats, tool procedures with commands, hash mathematics, validation workflows, signing and timestamping, special scenarios (live systems, encryption, RAID, virtual and cloud), read-only analysis, documentation, tool validation, admissibility, a worked forensic accounting example, and troubleshooting.

> This material is educational and is not legal advice. Evidentiary standards, tool behavior, and professional requirements vary by jurisdiction, product version, and device model. Verify current standards and tool documentation before relying on any procedure in a live matter.

### Core Terminology

- **Evidence (source) media:** The original storage device or volume being preserved.
- **Bit-stream (physical) image:** A sector-by-sector copy of an entire storage device, including partition tables, unallocated space, and slack space.
- **Logical image:** A copy of a volume or partition, or of a defined set of files and folders, as presented by the file system. It excludes unallocated space unless explicitly captured.
- **Targeted collection:** A scoped acquisition of specific files, mailboxes, or data sets, used when full imaging would be disproportionate or would capture privileged or private data.
- **Clone:** A direct device-to-device copy with no container format. It is acceptable only if the destination is sterile and hash verification passes.
- **Forensic container:** A file format that wraps image data with metadata such as case details, hash values, compression, and integrity checks (for example, E01/EWF, Ex01, AFF4).
- **Write blocker:** A device or software layer that permits read and identification commands but rejects commands that modify the medium.
- **HPA (Host Protected Area) and DCO (Device Configuration Overlay):** ATA features that can hide a portion of a drive's native capacity from the operating system.
- **Cryptographic hash:** A function $H$ mapping an input of arbitrary length to a fixed-length digest. Any change to the input changes the digest with overwhelming probability.
- **Acquisition hash:** The digest computed over the source data while it is being read during imaging.
- **Verification hash:** The digest recomputed later over the completed image to confirm it equals the acquisition hash.
- **Chain of custody:** The documented, unbroken record of who collected, handled, transferred, stored, and analyzed each evidence item, with dates, purposes, and verified hash values at each hand-off.
- **Order of volatility:** The sequence in which evidence should be collected, from most volatile (memory) to least volatile (archival media).
- **Sterile (wiped) media:** Destination storage that has been overwritten and verified to contain no residual data from prior use, so it cannot contaminate the evidence image.
- **Known-answer test (KAT):** A test of a tool against inputs with published, expected outputs, such as standard hash test vectors.

### Standards and Guidance

| Source | Relevance |
| --- | --- |
| **ISO/IEC 27037:2012** | Guidelines for identification, collection, acquisition, and preservation of digital evidence. It names the *Digital Evidence First Responder (DEFR)* and *Digital Evidence Specialist (DES)* roles. It sets the principles of relevance, reliability, and sufficiency, and the properties of auditability, repeatability, reproducibility, and justifiability. |
| **ISO/IEC 27041, 27042, 27043** | Assurance of investigative methods, analysis and interpretation, and investigation principles and processes |
| **NIST SP 800-86** | Guide to integrating forensic techniques into incident response: collection, examination, analysis, reporting |
| **NIST CFTT (Computer Forensics Tool Testing)** | Publishes specifications and test reports for disk imaging tools, hardware write blockers, and software write blockers |
| **NIST CFReDS** | Reference data sets and test images used to validate forensic tools |
| **NIST NSRL (National Software Reference Library)** | Reference data set of known software file hashes, used to filter known operating-system and application files |
| **NIST FIPS 180-4 and FIPS 202** | Secure Hash Standard (SHA-1, SHA-2) and SHA-3 standard |
| **NIST SP 800-88** | Guidelines for media sanitization, relevant to preparing sterile destination media. Verify the current revision. |
| **IETF RFC 3227** | Guidelines for evidence collection and archiving, including order of volatility |
| **IETF RFC 3161** | Time-Stamp Protocol, used to prove that a hash existed at a given time |
| **SWGDE (Scientific Working Group on Digital Evidence)** | Best-practice documents on imaging, write protection, and mobile acquisition |
| **ACPO Good Practice Guide for Digital Evidence (UK)** | Principles: do not change original data; only competent persons access originals; maintain an audit trail; the person in charge is responsible for compliance |
| **ISO/IEC 17025** | Laboratory competence standard under which many forensic laboratories are accredited |
| **AICPA SSFS No. 1** | Standards for CPAs performing forensic services, including competence, due care, and handling of evidence |

### Principles of Forensically Sound Acquisition

1. **Do not alter the original.** Interpose a write blocker, or otherwise prevent writes, before the source is connected to any system.
2. **Acquire completely.** Capture all addressable sectors (including HPA/DCO areas where lawful and feasible), or document precisely what was excluded and why.
3. **Verify.** Prove equality of copy and source by cryptographic hashing, and record the digests independently of the image.
4. **Document.** Record every step, tool, version, setting, time, person, and anomaly so that another examiner could reproduce and audit the process.
5. **Preserve the acquired image as the master.** Store the verified original image read-only, and analyze only working copies or read-only mounts.
6. **Use validated tools and methods.** Prefer tools with published test results, and test your own configuration.
7. **Be proportionate.** Choose the least intrusive method that achieves reliable preservation, and balance completeness against privacy, privilege, and cost.
8. **Handle exceptions transparently.** When a pristine acquisition is impossible (live systems, failing drives, SSD self-modification), document the deviation and its justification.

### Storage Technology Considerations

#### Hard Disk Drives and Solid-State Media

| Characteristic | HDD | SATA/NVMe SSD and flash |
| --- | --- | --- |
| Overwrite behavior | Data stays until overwritten | Wear leveling and over-provisioning relocate data, so logical addresses do not map to fixed physical locations |
| Background activity | Minimal when idle | Garbage collection and TRIM processing can alter or zero unallocated areas, even without host writes, once the device is powered |
| Repeatable full-drive hash | Normally stable on healthy media | May vary between reads if the controller changes how unmapped blocks are returned. Behavior depends on firmware and varies by model. |
| Evidence implication | Deleted data often recoverable | Deleted data may already be gone, and a hash of unallocated space may be unstable |

Research on SSD behavior (for example, Bell and Boddington, 2010) documented that self-corrosion of unallocated data can occur after power-up, independent of host commands. A write blocker prevents host writes but cannot stop internal controller activity. Examiners therefore document the device model and firmware, minimize powered-on time before acquisition, and record any hash instability.

#### Sector Geometry and Capacity

- Legacy drives use 512-byte logical sectors. Advanced Format drives use 4096-byte physical sectors, and many present 512-byte logical sectors ("512e"). Native 4Kn drives present 4096-byte logical sectors.
- The expected sector count follows from capacity:

$$N_{sectors}=\frac{S_{bytes}}{s}$$

where $S_{bytes}$ is the capacity in bytes and $s$ is the logical sector size. For example, a drive of $500{,}107{,}862{,}016$ bytes with $s=512$ has $N_{sectors}=976{,}773{,}168$.

- Compare the reported sector count in the imaging log with the drive's label and identification data. A shortfall may indicate a hidden HPA/DCO or a bridge-chip limitation.

#### HPA and DCO

- The **HPA** is configured via ATA commands (for example, READ NATIVE MAX ADDRESS and SET MAX ADDRESS) and hides sectors at the end of the drive from the host.
- The **DCO** can reduce the advertised feature set and capacity of a drive.
- Examiners should *detect* these (read-only queries) and should *not* change them on evidence media, since changing the configuration modifies the device. Some write blockers and imaging hardware report or expose hidden areas, and results depend on the bridge and interface.

#### Encryption

- Full-disk and volume encryption (for example, BitLocker, FileVault 2, LUKS, VeraCrypt) means that a physical image of a powered-off drive contains ciphertext.
- Before shutting down a running machine, determine the encryption status, because recovery keys may be stored in directory services, MDM platforms, or user accounts, and powering off an unlocked system can make data unrecoverable without them.
- Where lawful and feasible, preserve both the encrypted physical image and a decrypted logical image, hash both, and document how keys were obtained.

#### RAID, NAS, and SAN Storage

- Reassembling a RAID array requires level, stripe size, disk order, and parity layout, so the metadata should be documented.
- Options: image each member disk (then reconstruct in analysis), image the logical volume exposed by the controller, or take a controller or array snapshot. Each has different integrity implications.
- Never trigger a rebuild or resync on evidence arrays.

### Write Blocking

#### Concept and Data Path

A write blocker sits between the evidence medium and the examiner's computer. It passes read and identification traffic and rejects commands that could alter the medium.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 350" width="960" height="350" role="img" aria-labelledby="wbTitle">
<title id="wbTitle">Write Blocker Data Path (svg_diagram)</title>
<rect x="0" y="0" width="960" height="350" rx="10" fill="#ffffff" stroke="#c9d1e6" />
<text x="480" y="32" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#1a1a2e">Write Blocker Data Path (svg_diagram)</text>
<rect x="20" y="90" width="170" height="100" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="105" y="125" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Evidence Media</text>
<text x="105" y="147" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">HDD / SSD / USB / SD</text>
<text x="105" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Original is never modified</text>
<rect x="250" y="70" width="210" height="140" rx="8" fill="#fff4e6" stroke="#e8590c" stroke-width="2" />
<text x="355" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Write Blocker</text>
<text x="355" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Allowed: READ, IDENTIFY</text>
<text x="355" y="148" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Blocked: WRITE, FORMAT,</text>
<text x="355" y="164" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">TRIM, SECURE ERASE, SET MAX</text>
<text x="355" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Model and firmware logged</text>
<rect x="520" y="90" width="170" height="100" rx="8" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="605" y="125" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Forensic Workstation</text>
<text x="605" y="147" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Imaging tool reads sectors</text>
<text x="605" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Computes hash while reading</text>
<rect x="750" y="90" width="190" height="100" rx="8" fill="#ebfbee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="845" y="125" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Sterile Destination</text>
<text x="845" y="147" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Image file + log + hashes</text>
<text x="845" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Stored read-only after verify</text>
<line x1="190" y1="125" x2="248" y2="125" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrBlue)" />
<line x1="460" y1="125" x2="518" y2="125" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrBlue)" />
<line x1="690" y1="125" x2="748" y2="125" stroke="#3b5bdb" stroke-width="2" marker-end="url(#arrBlue)" />
<text x="219" y="115" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#1a1a2e">data</text>
<text x="489" y="115" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#1a1a2e">data</text>
<line x1="518" y1="170" x2="462" y2="170" stroke="#c92a2a" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrRed)" />
<text x="490" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#c92a2a">X</text>
<text x="490" y="210" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#c92a2a">write commands rejected</text>
<rect x="20" y="250" width="920" height="75" rx="8" fill="#f8f9fa" stroke="#868e96" stroke-width="1.2" />
<text x="480" y="275" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1a1a2e">Integrity check</text>
<text x="480" y="296" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Acquisition hash (source, during read) must equal verification hash (image, re-read after acquisition)</text>
<text x="480" y="314" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Optional: re-hash source after imaging to show the original did not change</text>
</svg>

#### Hardware Write Blockers

A hardware write blocker is a bridge device that implements command filtering in firmware or hardware.

- **Filtering logic:** For ATA/SATA, it passes read and identify commands and blocks write commands, TRIM (data set management), security erase, and configuration-changing commands. For USB mass storage and SCSI, it blocks WRITE commands and similar operations. For NVMe, it blocks Write, Write Zeroes, Format NVM, Sanitize, and Dataset Management (deallocate) commands. Exact command coverage differs by product, so consult the vendor's specification and any test report.
- **Interfaces:** SATA/IDE, SAS, USB, FireWire, PCIe/NVMe, and SD/CF/media-card adapters. A SATA blocker cannot read an NVMe drive, so confirm interface compatibility before the engagement.
- **Form factors:** Portable bridges for field use, bay-style bridges for lab use, and write-protected modes within standalone imagers.
- **Advantages:** Operating-system independent, tested by NIST CFTT for many products, simple to explain, and widely accepted in practice.
- **Limits:** A blocker cannot stop internal firmware activity on the evidence device (such as SSD garbage collection) or prevent damage from electrical faults.

#### Software Write Blockers

Software write blocking relies on the operating system or a driver to refuse writes.

| Platform | Method | Caveats |
| --- | --- | --- |
| Windows | Registry value `WriteProtect` = 1 under `HKLM\SYSTEM\CurrentControlSet\Control\StorageDevicePolicies` (applies to USB mass storage). Disk-level read-only attribute via `diskpart`. Third-party blocking drivers. | Applies mainly to USB storage. Behavior depends on Windows version. Applications or services can bypass it through some interfaces. Disable automount and AutoPlay first. |
| Linux | `blockdev --setro /dev/sdX` marks the block device read-only in the kernel. Udev rules can set read-only on attach. Forensic live distributions disable automounting. Mounting with `ro`, plus `noload` for journaled file systems such as ext4, avoids journal replay. | The kernel flag does not block commands issued directly to the device through SCSI generic passthrough. A mount in `ro` mode without `noload` may still replay an ext3/ext4 journal under some configurations. |
| macOS | Disabling automatic disk mounting (for example, stopping the disk arbitration service, subject to system protections), or using a hardware blocker | macOS mounts disks automatically by default. System protections on newer versions limit software approaches, so hardware blocking is preferred. |

**Guidance:** Treat software blocking as a supplementary safeguard. Prefer a hardware blocker for original evidence and use software controls for situations where hardware is unavailable, with documented testing and justification.

#### Preventing Accidental Mounting and Writes

Operating systems write on mount, even when the user does nothing. Windows may create `System Volume Information` and index entries. Linux may update superblock mount counts or replay journals. macOS may write `.Spotlight-V100` and `.fseventsd`.

**Example: Disabling automount on Windows (administrator `diskpart` session)**

```text
DISKPART> automount disable
DISKPART> automount scrub
DISKPART> exit
```

**Example: Confirming kernel read-only state on Linux**

```bash
# Illustrative. A hardware write blocker is also in the path.
sudo blockdev --setro /dev/sdb
sudo blockdev --getro /dev/sdb      # prints 1 when the kernel treats it as read-only
lsblk -o NAME,SIZE,MODEL,SERIAL,TRAN,RO /dev/sdb
```

#### Validating a Write Blocker

Do not rely on vendor claims alone. Test each blocker before first use, after firmware updates, and at periodic intervals. **Never test on evidence media.** Use a dedicated test drive.

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Fill a test drive with known data and compute a baseline hash $H_0$ | Baseline recorded |
| 2 | Connect the test drive through the blocker | Drive identifies correctly |
| 3 | Attempt writes: raw sector write, file creation after a read-write mount attempt, partition-table change, format | Each attempt fails or has no effect |
| 4 | Recompute the hash $H_1$ through the blocker | $H_1=H_0$ |
| 5 | Record blocker make, model, serial number, firmware version, test date, examiner, and result | Entry in the equipment log |

The test passes when $H_1=H_0$ and every attempted write was rejected or had no effect on the medium.

### Acquisition Types and Selection

| Type | Description | Typical use | Integrity approach |
| --- | --- | --- | --- |
| Physical (full-disk) image | All addressable sectors of the device | Default for workstation and laptop drives in fraud matters | Source hash during read, image verification hash |
| Logical volume image | One volume or partition | When only one volume is in scope | Same as above, scoped to the volume |
| Targeted logical collection | Specified files, folders, or mailboxes | Proportionality limits, privacy or privilege constraints, large servers | Per-file hashes in a manifest, container hash, and collection log |
| Live acquisition | Collection from a running system | Encrypted systems with unlocked volumes, systems that cannot be taken offline | Hash the acquired data, and document time and method, since the source is changing |
| Memory acquisition | Capture of RAM | Credential misuse, malware, in-memory messaging | Hash the memory image, and document the tool footprint |
| Snapshot-based (VM, LVM, VSS, array) | Point-in-time copy of a volume or virtual disk | Servers, virtual machines, cloud volumes | Hash the snapshot export, and record snapshot time and identifier |
| Database/ERP export | Consistent data extraction with metadata | Accounting and ERP transaction data | Control totals plus file hash |
| Mobile extraction | Logical, file-system, or physical extraction | Phones and tablets | Hash the extraction container, and document tool and extraction level |
| Remote or network acquisition | Agent-based imaging across a network | Distributed workforce | Hash on the endpoint and after transfer |

```mermaid
flowchart TD
    A["Evidence source identified"] --> B{"Powered on and in use?"}
    B -- "Yes" --> C{"Encrypted volume unlocked, or system cannot be shut down?"}
    C -- "Yes" --> D["Live acquisition: memory first, then logical or snapshot image"]
    C -- "No" --> E["Controlled shutdown, document state"]
    B -- "No" --> F["Photograph, label, record serial numbers"]
    E --> F
    F --> G{"Full-disk image proportionate and permitted?"}
    G -- "Yes" --> H["Attach through write blocker, image to sterile media"]
    G -- "No" --> I["Targeted collection with per-file hashes"]
    D --> J["Hash acquired data and document method and time"]
    H --> K["Acquisition hash during read"]
    I --> J
    K --> L["Verification hash on completed image"]
    L --> M{"Hashes match?"}
    M -- "Yes" --> N["Seal original, store master image read-only, update chain of custody"]
    M -- "No" --> O["Investigate cause, re-acquire if needed, document"]
    J --> N
```

### Image Formats

| Format | Characteristics | Notes |
| --- | --- | --- |
| **Raw (dd)** | Exact copy of sectors with no metadata or compression, often split into segments | Simple, universally readable, large. Hashes and case data are stored in separate files. |
| **E01 (EnCase Expert Witness Format, EWF)** | Segmented container with compression, case metadata, a stored hash of the acquired data, and per-chunk checksums (Adler-32 on 32 KiB chunks) | Common interchange format. The stored hash covers the *acquired media data*, not the E01 file itself. |
| **Ex01 (EWF2)** | Newer EnCase format with additional compression and optional encryption | Support varies by tool and version. |
| **AFF4** | Open, extensible container used by several acquisition tools, including some memory imagers | Tool support differs. |
| **L01, AD1** | Logical evidence containers for targeted collections | Tool-specific. |
| **VHD/VMDK/VHDX** | Virtual disk formats | May be generated from imaging tools for virtualization-based review. |

**Important distinction:** A hash of the container file (for example, SHA-256 of `image.E01`) is different from the hash of the media data stored inside it. Record both when both are used, and label them clearly. For split raw images, the media hash is the hash of the concatenated segments in order.

**Storage sizing:** Raw image size equals source capacity $S$. For a compressed container with compression ratio $c$ (compressed size divided by original size), the approximate size is $c\cdot S$. Actual ratios depend heavily on content, since encrypted or already compressed data compresses poorly. Plan destination capacity for the worst case of $c\approx1$ plus working copies and logs.

### Imaging Tools and Procedures

#### Tool Landscape

| Category | Examples | Notes |
| --- | --- | --- |
| Command-line, raw-oriented | `dd`, `dcfldd`, `dc3dd` | `dc3dd` and `dcfldd` add on-the-fly hashing and logging. `dd` has none by itself. |
| Failing-media recovery | `ddrescue` | Prioritizes recovering readable data from damaged media. It may read areas in non-sequential order with retries. Document its use and its limits on repeatability. |
| EWF acquisition | `ewfacquire`, `ewfverify`, `ewfinfo`, `ewfmount` (libewf) | Creates and verifies E01 containers and exposes images as raw views |
| GUI imagers | FTK Imager, Guymager, EnCase imaging modules, Magnet Acquire, X-Ways | Common in practice. Features and supported formats vary. |
| Hardware imagers | Standalone units from vendors such as Logicube, Atola, and Tableau/OpenText | Include built-in write blocking, hashing, and logging |
| Mobile | Commercial mobile forensic suites | Extraction depth depends on device, OS version, and lock state. |

Tool options and output formats change between versions. Verify all commands below against the installed version's documentation before use.

#### Pre-Acquisition Checklist

1. Photograph the device, its labels, and connectors. Record make, model, serial number, capacity, and interface.
2. Record the system clock and BIOS/UEFI time of any running or bootable system, and its offset from a trusted time source, since timestamps are often challenged.
3. Prepare sterile destination media and record its identifier. Wipe it (for example, by overwriting with zeros) and verify it, or use new media.
4. Confirm that the destination file system can hold the image (a FAT32 volume limits single files to 4 GiB less one byte, so use NTFS, exFAT, ext4, or segmented output).
5. Connect the source only through a validated write blocker, and confirm the device is recognized with the expected capacity.
6. Query for HPA/DCO using read-only commands and record the result.
7. Start the acquisition log, and capture the tool name, version, and command line.

**Example: Read-only device identification (Linux)**

```bash
lsblk -o NAME,SIZE,MODEL,SERIAL,TRAN,RO
sudo smartctl -i /dev/sdb          # identification only
sudo hdparm -N /dev/sdb            # query only: reports current vs native max sectors (HPA indicator)
```

`hdparm -N` with no value only reports the current and native maximum sector counts. Passing a value would attempt to change the configuration, which must never be done on evidence. Some USB bridges and blockers do not pass these queries through, so results depend on the interface.

#### Example: Raw Image with `dc3dd`

```bash
# Illustrative. Source is behind a hardware write blocker.
sudo dc3dd if=/dev/sdb \
     of=/evidence/CASE-2026-021/EV-021-001.dd \
     hash=sha256 hash=md5 \
     log=/evidence/CASE-2026-021/EV-021-001.acq.log

# Independent post-acquisition hash of the image
sha256sum /evidence/CASE-2026-021/EV-021-001.dd | tee /evidence/CASE-2026-021/EV-021-001.sha256
```

**Output** (illustrative, abbreviated; wording and layout vary by version):

```text
dc3dd started at 2026-11-10 09:14:02 +0800
command line: dc3dd if=/dev/sdb of=/evidence/CASE-2026-021/EV-021-001.dd hash=sha256 hash=md5 log=...
device size: 976773168 sectors (probed), 500,107,862,016 bytes
sector size: 512 bytes (probed)
500107862016 bytes ( 466 G ) copied ( 100% ), 1429 s, 334 M/s

input results for device `/dev/sdb':
   976773168 sectors in
   0 bad sectors replaced by zeros
   <64-hex SHA-256 digest> (sha256)
   <32-hex MD5 digest> (md5)

output results for file `/evidence/CASE-2026-021/EV-021-001.dd':
   976773168 sectors out
   <64-hex SHA-256 digest> (sha256)

dc3dd completed at 2026-11-10 09:37:56 +0800
```

#### Example: Segmented Raw Image with `dcfldd` and Windowed Hashes

```bash
# Illustrative. hashwindow records a digest for each 1 GiB window to help localize corruption.
sudo dcfldd if=/dev/sdb of=/evidence/CASE-2026-021/EV-021-001.dd \
     hash=sha256 hashwindow=1G \
     hashlog=/evidence/CASE-2026-021/EV-021-001.windows.txt \
     errlog=/evidence/CASE-2026-021/EV-021-001.err.log
```

`dcfldd` is less actively maintained than some alternatives. Confirm that the version in use behaves as documented.

#### Example: E01 Image with `ewfacquire` and Verification

```bash
# Illustrative. Verify option names against `ewfacquire -h` for the installed libewf version.
sudo ewfacquire -u \
     -t /evidence/CASE-2026-021/EV-021-001 \
     -C "CASE-2026-021" \
     -E "EV-021-001" \
     -D "Accounts payable clerk laptop SSD" \
     -e "A. Reyes" \
     -N "Imaged behind hardware write blocker WB-07" \
     -m fixed -M physical \
     -c fast -f encase6 \
     -d sha256 \
     -S 2GiB \
     -l /evidence/CASE-2026-021/EV-021-001.ewf.log \
     /dev/sdb

# Verify the container's stored hash against a fresh read of its data
ewfverify /evidence/CASE-2026-021/EV-021-001.E01

# Display stored case metadata and hashes
ewfinfo /evidence/CASE-2026-021/EV-021-001.E01
```

**Output** (illustrative):

```text
ewfverify: SUCCESS

Acquisition hash and verification hash match.
MD5 hash calculated over data:      <32-hex digest>
SHA256 hash calculated over data:   <64-hex digest>
```

#### Handling Read Errors

- Imaging tools should log each failed sector or range and replace it with a defined fill (commonly zeros), with sector-level granularity.
- Using `dd conv=noerror,sync` with a large block size pads whole blocks on error, which can shift offsets and discard good data in the same block. Use sector-sized blocks or a forensic imager that handles errors at sector granularity.
- A failing drive may return different data on repeated reads, so the source hash may not be reproducible. In that case:
  - Record the number and location of unreadable sectors.
  - Treat the *acquisition hash and verification hash of the image* as the integrity anchor.
  - Document that a source re-hash may not match and why.
- For heavily damaged media, consider a specialist laboratory, and document any recovery tool settings and retry counts.

### Hash Functions and Integrity Mathematics

#### Properties

A cryptographic hash function $H:\{0,1\}^*\rightarrow\{0,1\}^b$ is designed to satisfy:

- **Preimage resistance:** Given a digest $d$, it is infeasible to find $M$ with $H(M)=d$ (generic cost about $2^{b}$ operations).
- **Second-preimage resistance:** Given $M_1$, it is infeasible to find $M_2\neq M_1$ with $H(M_2)=H(M_1)$ (generic cost about $2^{b}$).
- **Collision resistance:** It is infeasible to find any pair $M_1\neq M_2$ with $H(M_1)=H(M_2)$ (generic cost about $2^{b/2}$ by the birthday bound).
- **Avalanche effect:** A one-bit change in the input changes about half of the digest bits.

#### Algorithm Comparison

| Algorithm | Digest size | Specification | Status for forensic use |
| --- | --- | --- | --- |
| MD5 | 128 bits | RFC 1321 | Practical collision attacks have existed since 2004. Retained only as a legacy cross-reference to older tools and records. |
| SHA-1 | 160 bits | FIPS 180-4 | First public practical collision demonstrated in 2017, with chosen-prefix collision attacks later demonstrated. NIST has announced plans to phase it out, with a retirement target of 2030. Legacy only. |
| SHA-256 | 256 bits | FIPS 180-4 | No known practical attacks. Current default for new work. |
| SHA-512 | 512 bits | FIPS 180-4 | No known practical attacks. Often faster than SHA-256 on 64-bit CPUs. |
| SHA3-256 | 256 bits | FIPS 202 | Different construction. Tool support in forensic suites is more limited. |
| CRC32, Adler-32, xxHash | 32 to 128 bits | Non-cryptographic | Detect accidental corruption only. Not suitable as evidence of integrity against an adversary. |

**Practical policy:** Compute SHA-256 as the primary hash. Many practitioners also record MD5 or SHA-1 alongside it for compatibility with legacy tools and prior case records. Because the threat model matters, note that:

- For detecting accidental corruption (bit rot, transfer errors), even weak hashes are sufficient.
- For resisting deliberate tampering, collision resistance matters. [Inference: in most imaging scenarios an adversary cannot choose both the source and the image content, so collision attacks have limited direct impact on a single image verification, but the risk is greater for file-level hash lists and for any hash used to prove integrity against an opposing party. Using SHA-256 or stronger removes the question.]

#### Collision Probability

For $n$ distinct inputs and a $b$-bit digest, the probability of at least one accidental collision follows the birthday approximation:

$$p\approx 1-e^{-\frac{n(n-1)}{2^{b+1}}}\approx\frac{n^{2}}{2^{b+1}}$$

For $n=2^{40}$ files (about $10^{12}$) and SHA-256 ($b=256$):

$$p\approx\frac{2^{80}}{2^{257}}=2^{-177}$$

which is negligible. For MD5 ($b=128$) and the same $n$, $p\approx 2^{80}/2^{129}=2^{-49}$. That is small for accidental collisions but irrelevant to deliberate attack, because MD5 collisions can be constructed directly.

#### Avalanche and Test Vectors

Known-answer tests confirm that a hashing tool is working correctly. The standard test vector for the three-byte ASCII input `abc`:

| Algorithm | Digest of `abc` |
| --- | --- |
| MD5 | `900150983cd24fb0d6963f7d28e17f72` |
| SHA-1 | `a9993e364706816aba3e25717850c26c9cd0d89d` |
| SHA-256 | `ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad` |

The SHA-256 digest of the empty input is `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.

```bash
printf 'abc' | sha256sum
```

**Output:**

```text
ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad  -
```

```powershell
# Windows equivalents
Get-FileHash -Path .\image.dd -Algorithm SHA256
certutil -hashfile .\image.dd SHA256
```

#### Throughput and Time Estimates

The acquisition rate is limited by the slowest stage of the read, hash, and write pipeline:

$$R_{eff}=\min\left(R_{read},\,R_{write},\,R_{hash}\right)$$



$$T_{acq}=\frac{S}{R_{eff}}\qquad T_{total}\approx\frac{S}{R_{eff}}+\frac{S}{R_{verify}}$$

where $S$ is the data volume, $R_{read}$ is the source read rate, $R_{write}$ is the destination write rate, $R_{hash}$ is the hashing rate (per-thread, and multiple algorithms add cost), and $R_{verify}$ is the read rate of the image during the verification pass.

**Worked example:** $S=500{,}107{,}862{,}016$ bytes $\approx 500{,}108$ MB, $R_{eff}=350$ MB/s, $R_{verify}=450$ MB/s.

$$T_{acq}\approx\frac{500{,}108}{350}\approx1{,}429\ \text{s}\approx23.8\ \text{min}\qquad T_{verify}\approx\frac{500{,}108}{450}\approx1{,}111\ \text{s}\approx18.5\ \text{min}$$

The total is about 42 minutes, excluding setup, documentation, and any error handling. These rates are assumptions for illustration, and real throughput varies with hardware, interface, and compression.

### Hash Validation Workflow

#### The Three-Hash Model

| Hash | Computed over | When | Purpose |
| --- | --- | --- | --- |
| $H_{src}$ (acquisition hash) | Source data as it is read | During imaging | Fingerprint of what was read from the original |
| $H_{img}$ (verification hash) | Completed image data | After imaging, on re-read | Confirms the image faithfully stores what was read |
| $H'_{src}$ (post-acquisition source hash) | Source media | After imaging, optionally | Shows the original did not change during acquisition |

The image is verified when:

$$H_{src}=H_{img}$$

and, when the source is stable and readable, the original is shown unchanged when also:

$$H'_{src}=H_{src}$$

```mermaid
flowchart TD
    A["Acquisition complete: H_src recorded"] --> B["Re-read image: compute H_img"]
    B --> C{"H_src equals H_img?"}
    C -- "Yes" --> D["Image verified"]
    C -- "No" --> E["Check: cabling, destination media, tool bug, bad sectors, memory or storage fault"]
    E --> F["Re-run verification, then re-acquire to fresh media if still unequal"]
    D --> G{"Source readable and stable?"}
    G -- "Yes" --> H["Compute H_src_prime on source"]
    G -- "No" --> L["Document why a source re-hash was not possible"]
    H --> I{"H_src_prime equals H_src?"}
    I -- "Yes" --> J["Original shown unchanged. Seal and log."]
    I -- "No" --> K["Check: failing media, SSD controller activity, write blocker fault, live or changing source"]
    K --> M["Document finding and rely on H_img as integrity anchor"]
    J --> N["Update chain of custody with all digests"]
    L --> N
    M --> N
```

#### Interpreting Outcomes

| Result | Likely meaning | Action |
| --- | --- | --- |
| $H_{src}=H_{img}=H'_{src}$ | Complete, accurate image, and original unchanged | Record and seal |
| $H_{src}\neq H_{img}$ | Error between read and storage: failing destination, bad cable or port, memory fault, tool defect, or file corruption after write | Re-verify. If still unequal, re-acquire to different media and investigate hardware |
| $H_{src}=H_{img}$ but $H'_{src}\neq H_{src}$ | Source changed or returns inconsistent reads: failing media, SSD firmware activity, a write-blocker fault, or a live or changing source | Document, test the blocker, and use the image hash as the integrity anchor |
| Image size smaller than expected | Hidden HPA/DCO, bridge capacity limit, or an interrupted run | Recheck sector counts and logs |
| Hash computed over the container file does not match the stored media hash | The two hashes cover different things | Compare like with like: the media hash inside the container versus the media hash recomputed from the data |

#### Hashing Many Files: Manifests

For targeted collections, hash each file and keep a manifest.

**Example: Manifest builder with multi-algorithm hashing and window hashes**

```python
import hashlib
import json
import pathlib
from datetime import datetime, timezone

ALGOS = ("md5", "sha1", "sha256")   # md5 and sha1 are legacy cross-references only

def hash_image(path: pathlib.Path, window_bytes: int = 1 << 30, block: int = 4 << 20):
    """Return whole-file digests and per-window SHA-256 digests in a single pass."""
    whole = {a: hashlib.new(a) for a in ALGOS}
    windows, cur, cur_len, offset = [], hashlib.sha256(), 0, 0
    with path.open("rb") as f:
        while True:
            buf = f.read(block)
            if not buf:
                break
            for h in whole.values():
                h.update(buf)
            mv = memoryview(buf)
            while len(mv):
                take = min(len(mv), window_bytes - cur_len)
                cur.update(mv[:take])
                cur_len += take
                mv = mv[take:]
                if cur_len == window_bytes:
                    windows.append({"offset": offset, "length": cur_len,
                                    "sha256": cur.hexdigest()})
                    offset += cur_len
                    cur, cur_len = hashlib.sha256(), 0
    if cur_len:
        windows.append({"offset": offset, "length": cur_len, "sha256": cur.hexdigest()})
    return {a: h.hexdigest() for a, h in whole.items()}, windows

def verify(path: pathlib.Path, expected_sha256: str) -> dict:
    digests, windows = hash_image(path)
    return {
        "file": path.name,
        "bytes": path.stat().st_size,
        "digests": digests,
        "windows": windows,
        "expected_sha256": expected_sha256,
        "verdict": "MATCH" if digests["sha256"] == expected_sha256.lower() else "MISMATCH",
        "verified_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }

if __name__ == "__main__":
    result = verify(pathlib.Path("EV-021-001.dd"), "<64-hex acquisition SHA-256>")
    print(json.dumps({k: v for k, v in result.items() if k != "windows"}, indent=2))
```

**Output** (illustrative):

```json
{
  "file": "EV-021-001.dd",
  "bytes": 500107862016,
  "digests": {
    "md5": "<32-hex digest>",
    "sha1": "<40-hex digest>",
    "sha256": "<64-hex digest>"
  },
  "expected_sha256": "<64-hex acquisition SHA-256>",
  "verdict": "MATCH",
  "verified_utc": "2026-11-10T02:58:41+00:00"
}
```

#### Windowed and Merkle-Style Hashing

A single whole-image hash tells you *whether* corruption occurred but not *where*. Window hashes (one digest per fixed-size region) localize damage. For an image of size $S$ and window size $w$, the number of windows is:

$$m=\left\lceil\frac{S}{w}\right\rceil$$

A Merkle tree extends the idea. With leaf digests $h_j=H(\text{block}_j)$, parent nodes are $H(h_{2k}\,\Vert\,h_{2k+1})$, and the single root digest commits to every block. A mismatch can be traced to the failing block by descending the tree. Some modern formats use similar structures.

#### Known-File Filtering and Similarity Hashing

- **Known-good filtering:** Compare file hashes against the NIST NSRL reference data set to exclude standard operating-system and application files and reduce review volume.
- **Deduplication:** In e-discovery and forensic review, identical files are identified by content hash so that each unique file is reviewed once.
- **Fuzzy (similarity) hashing:** Tools such as ssdeep, TLSH, and sdhash compute digests that change gradually with content. They help find near-duplicate files, such as successive versions of an altered spreadsheet, that exact hashes would treat as unrelated. Fuzzy hashes are investigative aids and are not substitutes for cryptographic integrity hashes.

### Integrity Versus Authenticity: Signing and Timestamping

A hash proves that data has not changed *relative to a recorded digest*. It does not prove who recorded the digest or when. Anyone who modifies a file can recompute its hash. Integrity therefore depends on recording digests in places that are independently protected.

| Control | Purpose |
| --- | --- |
| Record digests on a signed acquisition form, with a witness or supervisor countersignature | Establishes who recorded what |
| Store digests in a separate, access-controlled log from the image | Prevents silent replacement of both |
| Digitally sign the manifest: $\sigma=\text{Sign}_{sk}(H(\text{manifest}))$ | Binds the digest set to a signing key, so changes are detectable |
| Obtain an RFC 3161 trusted timestamp over the manifest hash | Proves the manifest existed at a given time |
| Replicate digests to a second system or escrow with counsel | Provides an independent reference copy |

**Example: Signing and timestamping a manifest (illustrative)**

```bash
# Detached signature using an examiner's private key
openssl dgst -sha256 -sign examiner_key.pem -out manifest.sig manifest.json

# Verify the signature with the corresponding public key
openssl dgst -sha256 -verify examiner_pub.pem -signature manifest.sig manifest.json

# Create an RFC 3161 timestamp request, which is then submitted to a Time Stamping Authority
openssl ts -query -data manifest.json -sha256 -cert -out manifest.tsq
```

### Special Acquisition Scenarios

#### Live Systems and Servers

When a system cannot be powered down or is running encrypted volumes:

- Follow the order of volatility: capture memory first when live-state evidence matters, then volatile system information, then disk.
- Run tools from external, trusted media and document the footprint (the tool itself alters memory and file-system state).
- A live source continually changes, so a stable $H_{src}$ cannot exist. Hash the *acquired copy*, record the exact time, method, and tool, and explain why a source hash is not meaningful.
- Use consistent snapshots where available: Windows Volume Shadow Copy, LVM snapshots, storage-array snapshots, or hypervisor snapshots. The snapshot gives a stable point-in-time view that can be hashed and re-hashed.

#### Virtual Machines and Cloud Volumes

- For hypervisor-hosted systems, take a snapshot and export the virtual disk files (and, if needed, memory-state files and configuration files). Hash the exported files and record the snapshot identifier and time.
- In public cloud environments, a common pattern is to snapshot the block volume, share or copy the snapshot into a forensic account, create a volume from it, attach it read-only to an analysis instance, and acquire or hash it there. Provider features, permissions, and logging differ, so confirm current provider documentation.
- Preserve cloud audit and activity logs separately and early, since retention is time-limited.

#### Mobile Devices

- Isolate the device from networks (airplane mode or a shielded enclosure) while recognizing that changing state can affect data.
- Record make, model, serial number, IMEI, OS version, and lock state.
- Extraction depth ranges from logical (what the OS exposes) to file-system and physical extractions. Availability depends on device, OS version, and tooling.
- Hash the extraction container and log the tool, version, and extraction method. Mobile extractions generally cannot be hashed against a stable source in the same way as disks, so hashing the output and documenting the method is the standard approach.

#### Removable Media and Optical Discs

- A physical write-protect switch on USB flash drives or SD cards is not a reliable substitute for a validated write blocker, because behavior varies by device.
- Optical discs are imaged to an ISO or raw image, then hashed. Multi-session and damaged discs may need specialized tools and documentation.

### Read-Only Analysis and Post-Acquisition Verification

After acquisition, analyze the image without altering it.

- Store the verified master image on write-protected or access-logged storage and work from copies or read-only mounts.
- Re-verify the hash before analysis begins and again before reporting or production.

**Example: Read-only mount of an E01 image (Linux, illustrative)**

```bash
# Expose the E01 as a raw device-like file
sudo mkdir -p /mnt/ewf /mnt/evidence
sudo ewfmount /evidence/CASE-2026-021/EV-021-001.E01 /mnt/ewf

# List partitions to find the start sector of the volume of interest
sudo mmls /mnt/ewf/ewf1

# Mount read-only. offset = start_sector * 512 (example: sector 2048 -> 1048576)
sudo mount -t ntfs-3g -o ro,loop,noexec,nodev,offset=1048576,show_sys_files,streams_interface=windows \
     /mnt/ewf/ewf1 /mnt/evidence
```

**Notes:** `ro` prevents writes through the mounted file system, and `noexec` and `nodev` limit execution and device-node interpretation. Journaled file systems such as ext4 may need `noload` to avoid journal replay. Even read-only workflows should be followed by a re-hash to confirm the master image is unchanged. On Windows, tools such as FTK Imager and Arsenal Image Mounter provide read-only mounting.

### Documentation and Chain of Custody

Each image is an evidence item with its own chain of custody, which is the documented record of who held it, when, why, and with what verified digests.

**Acquisition record fields**

| Field | Content |
| --- | --- |
| Case and item identifiers | Case number, evidence ID, parent device ID |
| Source description | Make, model, serial number, capacity, interface, firmware, physical condition, photographs |
| Source location and custodian | Where and from whom the item was obtained, and under what authority |
| Time reference | Acquisition start and end in UTC with local time zone noted, plus device and workstation clock offsets from a trusted source |
| Write blocker | Make, model, serial number, firmware, validation date |
| Tool details | Name, version, operating system, command line or settings, and tool hashes where practicable |
| HPA/DCO findings | Query results and any limitations |
| Sector counts | Reported capacity, sectors read, bad sectors, errors |
| Digests | $H_{src}$, $H_{img}$, optional $H'_{src}$, algorithms used, and container hash if distinct |
| Destination | Media identifier, sanitization record, storage path |
| People | Examiner, witness, supervisor, and signatures |
| Storage and seals | Evidence bag or container numbers, tamper-evident seal numbers, storage location |
| Transfers | Date and time, releasing person, receiving person, purpose, digest re-verified at each hand-off |
| Anomalies | Any deviation from procedure, with justification |

**Practices**

- Keep at least two copies of the master image on separate media, with one held offline.
- Use write-once or access-logged repositories for master images.
- Record time zones explicitly. Timestamp inconsistencies are a frequent line of cross-examination.
- Retain logs and manifests for as long as the evidence and any related legal hold remain in force.

### Tool Validation and Error Rates

A tool's output is only as defensible as the evidence that the tool works.

- **Tool testing:** NIST CFTT publishes disk imaging and write-blocker specifications and test reports. Review them for the specific version in use, and note the scope and limitations in each report.
- **Internal verification:** Re-test after software or firmware updates using known test media (such as NIST CFReDS reference images), and keep results.
- **Known-answer tests:** Verify hash utilities against standard test vectors.
- **Cross-tool verification:** Compare results from a second tool where practical, especially for complex or contested acquisitions.
- **Accreditation:** Laboratories commonly operate under ISO/IEC 17025, which requires method validation, competency records, and measurement-related quality controls.
- **Error awareness:** Courts applying expert-evidence standards (for example, the factors associated with *Daubert v. Merrell Dow Pharmaceuticals*: testability, peer review, known or potential error rate, and general acceptance) may ask about error rates and validation. Have documented answers.

### Admissibility and Evidentiary Considerations

The following U.S. Federal Rules of Evidence are commonly relevant. Other jurisdictions apply different rules.

- **FRE 901:** Authentication requires evidence sufficient to support a finding that an item is what its proponent claims. Chain-of-custody records, hash verification, and testimony about the acquisition process all contribute.
- **FRE 902(14):** Allows self-authentication of data copied from an electronic device, storage medium, or file, through a certification by a qualified person describing a process of digital identification. The accompanying committee commentary refers to hash-value comparison as an example of such a process.
- **FRE 902(13):** Allows self-authentication of records generated by an electronic process or system through a similar certification.
- **FRE 1001(d) and 1003:** For electronically stored information, an "original" includes any printout or other output readable by sight that accurately reflects the information, and duplicates are generally admissible unless a genuine question is raised about authenticity or fairness.
- **FRE 702:** Expert testimony must rest on sufficient facts or data and reliable application of methods. Weak preservation undermines the factual basis for an accountant's quantitative opinion.
- **FRE 1006:** Summaries of voluminous records are permitted, provided the underlying records are made available. Forensic accounting exhibits built from images depend on the integrity of those images.

[Inference: in practice, courts focus less on whether a particular tool or hash algorithm was used and more on whether the process was documented, repeatable, and reasonably reliable. Outcomes depend on jurisdiction, facts, and the quality of testimony.]

### Application in Forensic Accounting

#### What Imaging Captures That Targeted Exports Miss

| Artifact | Forensic accounting relevance |
| --- | --- |
| Deleted or overwritten spreadsheets, and prior versions | Altered vendor lists, adjusted reconciliations, concealed calculations |
| Hidden sheets, formulas, comments, and document properties in native files | Authorship, edit history, and manipulation |
| Email stores (PST/OST) and local mail caches | Communications about transactions and approvals |
| Local accounting-software files and backups (for example, desktop accounting data files and their audit trails) | Transactions, edits, and deletions outside central systems |
| Browser history and cached bank-portal artifacts | Online banking activity and unauthorized access |
| USB connection history and file-transfer traces | Data exfiltration or off-system storage of ledgers |
| Cloud-sync and collaboration client artifacts | Files moved to personal accounts |
| Print spooler, recent-file lists, and shell artifacts | Evidence of document access and use |
| Unallocated space and file-system journals | Deleted records and timeline reconstruction |

#### Proportionality

Full-disk imaging may capture personal data, privileged communications, or data protected by privacy laws. In such cases:

- Agree a protocol with counsel for segregating privileged and personal material.
- Use targeted collection with per-file hashes and a signed manifest where full imaging is disproportionate.
- Preserve the full image under restricted access when risk of loss is high, and review only within the agreed scope.

#### Worked Example: Vendor Master Manipulation

**Scenario:** Alder Ridge Logistics, a fictional mid-sized distributor, learns through an internal audit that several vendor bank-account changes preceded payments to a vendor with no delivery history. Counsel retains a forensic accounting firm under a privilege-protective engagement. The suspected employee is an accounts payable clerk with elevated access to vendor master data.

**Acquisition plan and actions**

| Step | Action | Rationale |
| --- | --- | --- |
| 1 | Collect the clerk's laptop at the start of the shift change, photograph it, and record serial numbers and the lock and power state | Establish condition and custody from the outset |
| 2 | Confirm that the laptop has an encrypted SSD and that it is unlocked and running. Capture memory, then perform a live logical image of the unlocked volume. Record the BitLocker recovery key from the directory service. | Preserve data that would be inaccessible after shutdown |
| 3 | Shut down in a controlled manner, remove the SSD, and connect it through a validated hardware write blocker (NVMe-capable) | Prevent host writes to the original |
| 4 | Image the encrypted physical device to sterile media in E01 format with SHA-256, then run `ewfverify` | Preserve the full device state and verify |
| 5 | Record sector counts, bad sectors (none), and the HPA/DCO query result (not applicable to the NVMe interface, documented as such) | Demonstrate completeness |
| 6 | Hash both images, sign and timestamp the manifest, and replicate digests to counsel | Strengthen authenticity |
| 7 | Export ERP vendor-master change logs and payment tables with control totals | Capture system-side evidence to compare with the device |
| 8 | Seal the original device, update chain of custody, and mount the verified image read-only for analysis | Preserve the original and allow safe analysis |

**Quantities (illustrative):** The SSD has $500{,}107{,}862{,}016$ bytes, so $N_{sectors}=976{,}773{,}168$. At $R_{eff}=350$ MB/s, acquisition takes about 24 minutes, and verification at 450 MB/s takes about 19 minutes.

**Findings supported by the preserved image (hypothetical):**

- A recovered spreadsheet from unallocated space contains a copy of the vendor master list with a new vendor row and bank details that match the vendor in question.
- Browser artifacts show access to the bank's portal outside the clerk's normal responsibilities.
- USB history shows a removable drive connected on the dates the vendor bank details were changed.
- The ERP change log shows the vendor's bank details were edited and then changed back within the same day, consistent with a temporary diversion of one payment. [Inference: this pattern is consistent with a diversion scheme but would need corroboration from bank records and interviews.]

**Integrity position:** $H_{src}=H_{img}$ for the physical image, the signed manifest was timestamped, and chain-of-custody records show each hand-off with re-verified digests. This allows the examiner to explain how the evidence was preserved and to support authentication.

### Common Pitfalls and Troubleshooting

| Problem or symptom | Probable cause | Response |
| --- | --- | --- |
| Source connected without a write blocker, or the OS auto-mounted it | Process failure | Stop, document, and assess impact. Hash states may no longer be comparable, so disclose to counsel. |
| Drive not recognized behind the blocker | Interface mismatch (for example, an NVMe drive on a SATA blocker), power issue, bridge incompatibility, or a failing drive | Check the blocker's supported interfaces, try another port or cable, and document |
| Image smaller than the drive's labeled capacity | HPA/DCO, bridge capacity limit, or an interrupted acquisition | Review sector counts and logs. Use a different bridge if appropriate. |
| Hash mismatch between source and image | Faulty destination, cable, memory, or tool defect | Re-verify, replace hardware, re-acquire to fresh media |
| Source hash changes between reads | Failing media, SSD controller activity, or a live source | Document and rely on image verification hashes. Test the blocker. |
| Image written to the same drive as the evidence or to non-sterile media | Process failure | Never do this. Use separate, sanitized media. |
| Destination file system rejects large files | FAT32 4 GiB single-file limit | Use NTFS, exFAT, or ext4, or segment output |
| Slow imaging | USB 2.0 port, throttled SSD, compression overhead, single-threaded hashing of multiple algorithms | Use USB 3.x or direct SATA, improve cooling, and reduce the number of simultaneous hashes |
| Hash of the E01 container compared with the acquisition hash | Comparing hashes of different things | Compare the media hash with the media hash |
| Partition-only image mistaken for a full image | Wrong device node selected (for example, `/dev/sdb1` rather than `/dev/sdb`) | Always confirm the device node and compare capacity before starting |
| Only a PDF or printout preserved | Native metadata lost | Preserve native files |
| Time zone or clock offset unrecorded | Documentation gap | Record clock offsets and UTC times for every acquisition |
| Hash recorded only inside the image or its folder | An attacker or error could alter both | Record digests independently and sign the manifest |

### Best-Practice Checklist

1. Confirm authority and scope with counsel, and decide between full imaging and targeted collection with reasoning documented.
2. Photograph and record the source, and note the power, lock, and encryption state before acting.
3. Capture volatile data first when justified, and document the tool footprint.
4. Disable automounting, and connect sources only through a validated write blocker.
5. Query for HPA/DCO using read-only commands, and record sector counts.
6. Prepare sterile destination media, and confirm file-system limits and capacity.
7. Acquire with a validated tool, hashing during the read with SHA-256 (and legacy hashes if needed for compatibility).
8. Verify the image by recomputing the hash on a fresh read, and optionally re-hash the source.
9. Record digests independently, sign and timestamp the manifest, and replicate digests to a second location.
10. Seal the original, store the master image read-only, and keep a second copy offline.
11. Analyze via read-only mounts or working copies, and re-verify hashes before analysis and before reporting.
12. Maintain complete chain-of-custody and acquisition records, including anomalies and deviations.
13. Test write blockers and tools periodically and after updates, and keep validation records.
14. Manage privacy, privilege, and cross-border constraints through documented protocols.

**Key Points**

- A forensically sound image is complete, verified, documented, and made without altering the original. It is anchored by write blocking and cryptographic hashing.
- Hardware write blockers filter commands before they reach the evidence medium. Software blocking is a supplementary measure, and all blockers should be validated on test media and never on evidence.
- SSDs and flash media can change internally after power-up, so hash instability may occur even with perfect write blocking. Document the device, firmware, and behavior.
- Use the three-hash model: acquisition hash $H_{src}$, verification hash $H_{img}$, and optionally a post-acquisition source hash $H'_{src}$. The image is verified when $H_{src}=H_{img}$.
- SHA-256 or stronger is the current standard for new work. MD5 and SHA-1 have practical collision attacks and survive only as legacy cross-references.
- A hash proves integrity relative to a recorded digest. Authenticity and timing require independent recording, signatures, and trusted timestamps.
- A hash of a container file differs from the hash of the media data stored inside it. Always label which is which.
- For live, encrypted, virtual, cloud, and mobile sources, a pristine source hash may be impossible, so document the method and hash the acquired data.
- Authentication under rules such as FRE 901 and 902(14) rests on documented, repeatable processes and chain of custody, and outcomes vary by jurisdiction.

**Conclusion**

Forensic imaging, write blocking, and hash validation turn volatile, easily altered digital data into evidence that can be examined, reproduced, and defended. Write blocking protects the original at the moment of acquisition, imaging captures a complete and analyzable copy, and hashing proves that the copy is faithful and unchanged over time. For forensic accountants, this discipline determines whether recovered spreadsheets, ledger fragments, and system logs can support quantification, timeline reconstruction, and expert opinion under scrutiny. Disciplined practice requires validated tools, careful documentation, independent recording of digests, and a clear explanation of any deviation from ideal conditions.

**Related Topics**

- Legal hold execution and technical preservation of ERP, email, and cloud data
- Chain of custody records, evidence storage, and transfer controls
- Memory forensics and live-response collection
- Mobile device forensics and extraction levels
- Cloud and SaaS evidence acquisition and audit-log preservation
- File-system forensics (NTFS, APFS, ext4) and timeline analysis
- Encryption handling, key recovery, and lawful access
- E-discovery processing, deduplication, and hash-based filtering
- Digital signatures, RFC 3161 timestamping, and evidence authenticity
- Forensic tool validation, laboratory accreditation, and error-rate documentation
- Expert reports, FRE 702 reliability, and testimony on digital evidence