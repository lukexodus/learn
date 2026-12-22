## File Systems, Metadata, and Deleted Data Recovery


### Introduction and Scope

A **file system** is the data structure and set of rules an operating system uses to organize, name, locate, and protect data on a storage volume. **Metadata** is data about data: names, sizes, timestamps, ownership, permissions, location pointers, and application-embedded properties. **Deleted data recovery** is the set of techniques used to find, reconstruct, and validate data that a user or system has removed from the active file system view but that may still persist on the medium.

These three topics are tightly linked. A file system's design determines what happens at deletion, which metadata survives, and how much of a deleted file can be reconstructed. In Advanced Financial Accounting and Forensic Accounting engagements, file-system and metadata analysis commonly supports:

- **Timeline reconstruction:** when a ledger spreadsheet was created, modified, copied to a USB drive, or deleted relative to a payment event.
- **Concealment detection:** deleted reconciliations, wiped vendor lists, renamed or hidden files, and altered documents.
- **Authorship and attribution:** which account, device, or application created or modified a document.
- **Backdating and fabrication analysis:** inconsistencies between file-system timestamps, embedded document metadata, and application logs.
- **Exfiltration analysis:** evidence of files copied to external media or cloud synchronization folders.
- **Authenticity challenges:** testing whether an invoice, contract, or email was produced when claimed.

**Scope of this reference:** terminology, storage layers, file system architecture and the major file systems (NTFS, FAT/exFAT, ext4, APFS, HFS+, ReFS), timestamps and their update rules, deletion mechanics, recovery methods (undelete, carving, journal and snapshot recovery), SSD/TRIM effects, anti-forensics, application and document metadata (Office, PDF, images, email, databases), operating-system artifacts, commands and code, timeline analysis, validation, reporting, a worked forensic accounting example, and pitfalls.

> This material is educational and is not legal advice. File system behavior, artifact locations, and tool output vary by operating system version, configuration, and tool version. Verify behavior on test systems and consult current documentation before relying on any technique in a live matter.

### Core Terminology

- **Volume / partition:** A logical region of a storage device formatted with a file system.
- **Sector:** The smallest addressable unit of a drive (commonly 512 bytes or 4096 bytes).
- **Cluster (block):** The allocation unit of a file system, made up of one or more sectors.
- **Allocated space:** Clusters currently assigned to files or file-system structures.
- **Unallocated space:** Clusters not assigned to any current file. It may still hold remnants of deleted content.
- **Slack space:** Unused bytes at the end of an allocation unit. *File slack* lies between the end of a file's data and the end of its last cluster. *RAM slack* and *drive slack* are older terms for the portions within the last sector and the remaining sectors respectively.
- **Inode / MFT record / catalog record:** The metadata structure describing a file, such as an inode in ext4 or a Master File Table (MFT) record in NTFS.
- **Directory entry:** The record that binds a file name to a metadata structure.
- **Allocation bitmap:** A structure tracking which clusters or blocks are in use.
- **Journal:** A log of pending or recent file-system changes used for crash recovery, which can preserve earlier states of metadata.
- **MACB timestamps:** Modified, Accessed, Changed (metadata or entry-modified), and Born (created).
- **Resident / non-resident data (NTFS):** Small file content stored inside the MFT record versus content stored in clusters elsewhere and referenced by data runs.
- **Alternate Data Stream (ADS):** An NTFS feature allowing multiple named data streams in one file.
- **File carving:** Recovery of files from raw data using content signatures (headers and footers) without relying on file-system metadata.
- **File signature (magic number):** A characteristic byte sequence identifying a file type, such as `%PDF` at the start of a PDF file.
- **TRIM / UNMAP / deallocate:** Commands that tell an SSD which blocks are no longer in use, allowing the controller to erase them.
- **Wear leveling and garbage collection:** SSD controller functions that relocate and erase flash blocks.
- **Hash set:** A list of file digests used to identify known files (known-good, known-bad).
- **Super timeline:** A combined, normalized timeline merging timestamps from file systems, logs, registry, browser history, and other artifacts.
- **Wiping / secure deletion:** Overwriting data to prevent recovery.
- **Anti-forensics:** Techniques that attempt to defeat or mislead forensic analysis.

### Standards, Guidance, and Legal Context

| Source | Relevance |
| --- | --- |
| **ISO/IEC 27037** | Identification, collection, acquisition, and preservation of digital evidence |
| **ISO/IEC 27041, 27042, 27043** | Assurance of investigative methods, analysis and interpretation, and investigation processes |
| **NIST SP 800-86** | Integrating forensic techniques into incident response, including examination and analysis of data files and operating system artifacts |
| **NIST CFTT and CFReDS** | Tool test reports and reference data sets (including file-carving and file-system test images) useful for validating methods |
| **NIST NSRL** | Reference data set of known software file hashes used to exclude known files |
| **NIST SP 800-88** | Media sanitization guidance, relevant to judging whether data could have been irretrievably destroyed. Verify the current revision. |
| **SWGDE documents** | Practitioner best practices for forensic analysis and recovery |
| **ISO/IEC 17025** | Laboratory competence and method validation |
| **AICPA SSFS No. 1** | Standards for CPAs performing forensic services |
| **U.S. FRE 901, 902(13), 902(14), 803(6), 1006, 702** | Authentication, self-authentication of electronic evidence, business records, summaries of voluminous records, and expert testimony |
| **FRCP 37(e)** | Sanctions for failure to preserve ESI, relevant where deletion is alleged to be spoliation |
| **18 U.S.C. § 1519 and § 1512(c)** | Criminal statutes addressing destruction or alteration of records to impede investigations |

Expert testimony on deleted-data recovery should be able to address validated methods, known limitations, and error rates, consistent with the reliability factors associated with *Daubert v. Merrell Dow Pharmaceuticals*.

### Storage Architecture Layers

Forensic analysis proceeds through layers, and each layer yields different evidence.

| Layer | Contents | Forensic value |
| --- | --- | --- |
| **Physical** | Device, firmware, controller, hidden areas (HPA/DCO) | Capacity discrepancies, firmware behavior |
| **Partitioning** | MBR or GPT, partition table entries, gaps between partitions | Hidden or deleted partitions, boot records |
| **Volume management / encryption** | LVM, software RAID, BitLocker, FileVault, LUKS | Need for keys, volume reassembly |
| **File system** | Metadata structures, allocation maps, directories, journal | Timestamps, deleted entries, structure of storage |
| **File content** | Data clusters, slack, unallocated space | File content, remnants |
| **Application** | Document properties, caches, databases, logs | Authorship, edit history, user activity |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 420" width="960" height="420" role="img" aria-labelledby="layerTitle">
<title id="layerTitle">Forensic Analysis Layers (svg_diagram)</title>
<rect x="0" y="0" width="960" height="420" rx="10" fill="#ffffff" stroke="#c9d1e6" />
<text x="480" y="32" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#1a1a2e">Forensic Analysis Layers (svg_diagram)</text>
<rect x="40" y="60" width="520" height="52" rx="6" fill="#ebfbee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="300" y="82" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Application layer</text>
<text x="300" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Document properties, caches, logs, databases</text>
<rect x="40" y="122" width="520" height="52" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="300" y="144" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">File content layer</text>
<text x="300" y="162" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Data clusters, slack space, unallocated space</text>
<rect x="40" y="184" width="520" height="52" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="300" y="206" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">File system layer</text>
<text x="300" y="224" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Metadata records, directories, bitmaps, journal</text>
<rect x="40" y="246" width="520" height="52" rx="6" fill="#fff4e6" stroke="#e8590c" stroke-width="1.5" />
<text x="300" y="268" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Volume management and encryption layer</text>
<text x="300" y="286" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">LVM, RAID, BitLocker, FileVault, LUKS</text>
<rect x="40" y="308" width="520" height="52" rx="6" fill="#fff4e6" stroke="#e8590c" stroke-width="1.5" />
<text x="300" y="330" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Partition layer</text>
<text x="300" y="348" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">MBR or GPT, hidden or deleted partitions</text>
<rect x="40" y="370" width="520" height="40" rx="6" fill="#f8f9fa" stroke="#868e96" stroke-width="1.5" />
<text x="300" y="395" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Physical device (sectors, firmware, HPA/DCO)</text>
<rect x="600" y="60" width="330" height="350" rx="8" fill="#f8f9fa" stroke="#868e96" stroke-width="1.2" />
<text x="765" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a2e">Questions answered at each layer</text>
<text x="615" y="120" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Application: who authored it, which edits</text>
<text x="615" y="150" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Content: what the data actually is</text>
<text x="615" y="180" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">File system: when, where, what name,</text>
<text x="615" y="196" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">and what survives deletion</text>
<text x="615" y="226" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Volume: are keys or reassembly needed</text>
<text x="615" y="256" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Partition: is any region hidden or removed</text>
<text x="615" y="286" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">Physical: is the whole addressable</text>
<text x="615" y="302" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1a1a2e">capacity captured</text>
<text x="615" y="340" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#1a1a2e">Work upward from the physical layer,</text>
<text x="615" y="356" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#1a1a2e">verifying each layer before relying on</text>
<text x="615" y="372" font-family="Arial, Helvetica, sans-serif" font-size="11" font-weight="bold" fill="#1a1a2e">conclusions drawn from the layer above.</text>
</svg>

**Partitioning schemes**

| Scheme | Characteristics |
| --- | --- |
| **MBR** | 512-byte boot sector, four primary partition entries, 32-bit sector addresses limiting addressable size to about 2 TiB with 512-byte sectors, boot signature `0x55AA` |
| **GPT** | Header at LBA 1, 128-bit GUIDs, 64-bit addressing, a backup header and table at the end of the disk, and a protective MBR for compatibility |

Examiners compare partition tables against actual volume signatures. Gaps between partitions or a backup GPT that differs from the primary can indicate deleted or hidden partitions.

### File System Fundamentals

#### Core Concepts

Most file systems share a common structure:

1. **Metadata structure per file** (inode, MFT record) storing attributes and location pointers.
2. **Directory structure** mapping names to metadata structures.
3. **Allocation tracking** (bitmaps or allocation tables) recording which clusters are free.
4. **Data area** storing file content.
5. **Optional features:** journaling, snapshots, compression, encryption, sparse files, quotas, and extended attributes.

The separation between *directory entry*, *metadata*, and *content* explains most deletion behavior. When a file is deleted, the file system typically marks structures as free rather than erasing content.

#### Storage Efficiency Calculations

For a file of logical size $L$ bytes and cluster size $C$ bytes, the allocated size is:

$$A=C\left\lceil\frac{L}{C}\right\rceil$$

and the file slack (unused bytes in the final cluster) is:

$$F_{slack}=A-L$$

**Worked example:** A file of $L=10{,}500$ bytes on a volume with $C=4{,}096$ bytes uses $\lceil 10{,}500/4{,}096\rceil=3$ clusters, so $A=12{,}288$ bytes and $F_{slack}=1{,}788$ bytes. The final cluster may contain remnants of earlier files in the unused portion, depending on how the file system and operating system initialized the cluster (modern systems commonly zero-fill the remainder of the final sector, so remnants more often survive in the rest of the cluster beyond that sector).

On an NTFS volume, small files may be **resident**, meaning the content is stored directly in the MFT record (commonly files below about 700 bytes, depending on record size and attributes), so no cluster-based allocation applies.

### Major File Systems

#### NTFS (Windows)

NTFS is the default file system for modern Windows and the most common in corporate accounting environments.

**Key structures**

| Structure | Description |
| --- | --- |
| **$MFT** (Master File Table) | One record per file or directory, typically 1,024 bytes per record. Each record holds attributes. |
| **$MFTMirr** | Backup of the first few MFT records |
| **$LogFile** | Transactional log of metadata changes for crash recovery |
| **$UsnJrnl ($J stream)** | Update Sequence Number journal recording high-level file change events (create, rename, delete, data overwrite) with reason flags |
| **$Bitmap** | Cluster allocation bitmap |
| **$Secure ($SDS)** | Security descriptors |
| **$AttrDef, $Boot, $BadClus, $UpCase** | Supporting system files |
| **$I30 index attributes** | Directory B-tree indexes that can retain names of deleted entries in slack |
| **$Extend\quad $ObjId, $Quota, $Reparse, $RmMetadata** | Additional metadata files |

**Important MFT attributes**

| Attribute | Type ID | Content |
| --- | --- | --- |
| `$STANDARD_INFORMATION` | 0x10 | Four timestamps, flags, owner and security IDs, USN |
| `$ATTRIBUTE_LIST` | 0x20 | Locations of additional attributes when a record overflows |
| `$FILE_NAME` | 0x30 | Name, parent directory reference, four timestamps, flags. Multiple instances (long and DOS short names) can exist. |
| `$OBJECT_ID` | 0x40 | Object identifier used by link tracking |
| `$DATA` | 0x80 | File content. Resident or non-resident with data runs. Named instances are alternate data streams. |
| `$INDEX_ROOT / $INDEX_ALLOCATION` | 0x90 / 0xA0 | Directory index |
| `$BITMAP` | 0xB0 | Index or MFT allocation bitmap |
| `$REPARSE_POINT` | 0xC0 | Symbolic links, junctions, OneDrive and other placeholders |
| `$EA / $EA_INFORMATION` | 0xE0 / 0xD0 | Extended attributes |

**MFT record header**

- Signature `FILE`.
- Sequence number, incremented when a record is reused, helping distinguish a current file from an earlier file that occupied the same record number.
- Flags indicating in-use and directory status. An unset in-use flag marks a deleted record.
- Update sequence (fixup) array protecting against torn writes.

**Data runs:** Non-resident `$DATA` attributes describe content using runs of the form (length, starting cluster offset), encoded compactly with relative offsets. Fragmentation appears as multiple runs.

**Resident data and timestamps stored in two places:** `$STANDARD_INFORMATION` and `$FILE_NAME` each hold four timestamps. User-level tools and APIs typically modify `$STANDARD_INFORMATION` values, while the `$FILE_NAME` values are generally updated by the system under narrower conditions. This difference is the basis for detecting timestamp manipulation (see below).

**Timestamp format:** NTFS stores timestamps as a 64-bit count of 100-nanosecond intervals since 1601-01-01 UTC (FILETIME). To convert a FILETIME value $f$ to Unix epoch seconds:

$$t_{unix}=\frac{f}{10^{7}}-11{,}644{,}473{,}600$$

**Worked example:** $f=133{,}745{,}184{,}000{,}000{,}000$ gives $f/10^7=13{,}374{,}518{,}400$, so $t_{unix}=13{,}374{,}518{,}400-11{,}644{,}473{,}600=1{,}730{,}044{,}800$, which corresponds to 2024-10-27 16:00:00 UTC.

**NTFS and deletion:** When a file is deleted in NTFS (and bypasses the Recycle Bin or the Recycle Bin is emptied), the MFT record's in-use flag is cleared, the parent directory index entry is removed, and the cluster bitmap marks the file's clusters free. Metadata in the MFT record, including name, timestamps, and data runs, often survives until the record is reused. File content survives until its clusters are reallocated and overwritten. Files recovered with intact MFT records and data runs can often be restored with original names and timestamps, which is far more informative than carving.

**Recycle Bin:** On Windows Vista and later, deleted files moved to the Recycle Bin are renamed with a `$R` prefix (content) and a paired `$I` file (metadata: original path, size, and deletion time), stored under `\$Recycle.Bin\<user-SID>\`. Emptying the Recycle Bin deletes these files at the file-system level.

**Volume Shadow Copy Service (VSS):** Snapshots stored under `System Volume Information` can contain earlier versions of files and metadata, including files later deleted. Availability depends on configuration, available space, and system activity.

**Alternate data streams:** Named streams appear as `filename:streamname` and are used by Windows for the `Zone.Identifier` stream, which records the origin zone of downloaded files (for example, `ZoneId=3` for the Internet, and sometimes `ReferrerUrl` and `HostUrl` fields). ADS can also hide data, though many tools enumerate them.

**NTFS compression and encryption:** NTFS supports per-file compression and EFS encryption. EFS keys are tied to user credentials, so recovery of encrypted content depends on key availability.

#### FAT12/16/32 and exFAT

| Feature | FAT32 | exFAT |
| --- | --- | --- |
| Structure | File Allocation Table with 32-bit entries (28 bits used), directory entries of 32 bytes | Allocation bitmap, FAT used for fragmented files, directory entry sets |
| Max file size | 4 GiB less one byte | Very large (theoretical 16 EiB) |
| Timestamps | Create (about 10 ms resolution), modify (2-second resolution), access (date only) | Create, modify, access with 10 ms increments, UTC offset field, 2-second base resolution for some fields |
| Deletion behavior | First byte of the directory entry replaced with `0xE5`. FAT chain entries for the file are zeroed. | Directory entry "in use" bit cleared. Allocation bitmap bits cleared. Cluster chain information may remain in the FAT if the file was fragmented. |
| Recovery | The start cluster and size usually survive in the directory entry, so contiguous files can often be recovered. Fragmented files are harder because the zeroed FAT chain is lost. | Contiguous files may be recoverable from directory entry sets. |
| Common use | Cameras, USB drives, SD cards | Large flash media, removable drives |

**FAT timestamp notes**

- FAT stores local time without a time zone, unlike NTFS (UTC). Interpretation requires knowing the time zone of the device that wrote the value.
- Last-access time is date only.
- Long file names are stored in additional directory entries, and deleted entries can leave long-name fragments.

#### ext2/3/4 (Linux)

| Concept | Description |
| --- | --- |
| **Superblock** | Global parameters, block size, inode counts, features. Backups exist in block groups. |
| **Block groups** | Divide the volume. Each holds a bitmap and inode table. |
| **Inode** | Stores mode, owner, size, timestamps, link count, block pointers or extents |
| **Extents (ext4)** | Describe contiguous runs of blocks, replacing block maps |
| **Journal (ext3/ext4)** | Logs metadata (and optionally data) changes |
| **Timestamps** | atime, mtime, ctime, and (ext4) crtime/birth time. Inode fields provide nanosecond resolution and an extended epoch for ext4 with large inodes. |

**Deletion in ext4:** The directory entry is unlinked (merged into the previous entry's record length), the inode's link count reaches zero, the deletion time (`dtime`) is set, bitmaps mark the inode and blocks free, and extents in the inode may be cleared. Because ext4 commonly zeroes extent information in the inode when a file is deleted, recovery of a deleted file's content by metadata can be difficult, and examiners may need to look in the **journal** for earlier copies of the inode and extent data, or fall back to carving. Behavior depends on kernel version and mount options.

**Time conventions:** Linux atime updates depend on the mount option (`relatime` is common and updates atime only if the previous atime is older than mtime or ctime, or older than a day). `noatime` suppresses updates. Therefore, access times are not reliable indicators of reading.

#### APFS and HFS+ (macOS and iOS)

| Aspect | HFS+ | APFS |
| --- | --- | --- |
| Structure | Catalog B-tree, extents overflow file, allocation file, attributes file, journal | Container with volumes, copy-on-write B-trees, space sharing, object map |
| Snapshots | Not native (Time Machine uses hard links) | Native snapshots, which can preserve earlier file states |
| Timestamps | Create, content modify, attribute modify, access, backup | Create, modify, change, access, with nanosecond resolution |
| Cloning | None | Efficient copy-on-write clones |
| Encryption | FileVault (CoreStorage) | Native per-volume, and in some cases per-file keys |
| Deletion | Catalog record removed, extents freed. Content may persist. | Space reclaimed. Copy-on-write structure and snapshots may preserve earlier states, but recovery from unallocated space is more limited than on older systems, particularly on SSD-based Macs with encryption. |

Additional macOS artifacts: `.DS_Store` (directory view metadata, which can list file names present in a folder), `.Spotlight-V100` index, Quarantine events database for downloaded files, FSEvents logs (`.fseventsd`), and Trash. Artifact locations vary by macOS version.

#### ReFS and Other File Systems

- **ReFS (Resilient File System):** Used in Windows Server and some Windows editions. It relies on copy-on-write, integrity streams, and tree structures. Tool support for forensic parsing is less complete than NTFS and varies by tool version.
- **XFS, Btrfs, ZFS:** Common on servers and NAS devices. Copy-on-write designs (Btrfs, ZFS) and snapshots can preserve earlier states, while recovery from unallocated space differs from classic file systems.
- **Network and cloud file systems:** Files on NAS, SMB shares, and cloud-synchronized folders may have server-side versions, recycle features, and audit logs that exist independently of the client.

#### Comparison Summary

| Feature | NTFS | FAT32 / exFAT | ext4 | APFS |
| --- | --- | --- | --- | --- |
| Birth/creation time | Yes | Yes | Yes (crtime) | Yes |
| Access time reliability | Often disabled or delayed on modern Windows | Date only (FAT) | Depends on mount options | Depends on settings |
| Journal of changes | `$LogFile`, `$UsnJrnl` | None (FAT32). exFAT has no journal by default. | ext4 journal | Copy-on-write, snapshots |
| Deleted file metadata survival | High until record reuse | Directory entry survives (name partly overwritten) | Often reduced (extents zeroed) | Limited, snapshot-dependent |
| Alternate streams | Yes | No | Extended attributes | Extended attributes and resource forks |
| Time zone basis | UTC | Local time (FAT) | UTC (typically) | UTC |

### Timestamps and Their Interpretation

#### MACB and What Each Means

| Letter | Name | NTFS meaning | Typical trigger |
| --- | --- | --- | --- |
| **M** | Modified | Content last written | Saving, writing data |
| **A** | Accessed | Content last read (when updating is enabled) | Opening, reading. Updates may be delayed or disabled. |
| **C** | Changed | MFT entry last modified (metadata change) | Rename, permission change, attribute change, and also content writes |
| **B** | Born | Created in this file system | File creation, including copying to a new volume |

**Windows access-time behavior:** Windows Vista and later disabled last-access updates by default on some versions, and systems differ. In modern Windows, the `NtfsDisableLastAccessUpdate` setting (checked with `fsutil behavior query disablelastaccess`) controls this, and system-managed defaults can differ by version and volume size. Therefore, do not treat access time as proof of user viewing without confirming the setting.

#### Behavior Under Common Actions (Windows NTFS, typical behavior)

| Action | Created (B) | Modified (M) | Accessed (A) | Notes |
| --- | --- | --- | --- | --- |
| **Create a new file** | Set to now | Set to now | Set to now | All set at creation |
| **Edit and save** | Unchanged | Updated | May update | Applications may save via temp file and rename, which creates a new file with a new created time |
| **Copy file to a new location on the same or a different volume** | Set to time of copy | **Preserved from source** | Set at copy time | Result: Modified earlier than Created, a common indicator of copying |
| **Move within the same volume** | Preserved | Preserved | Preserved (generally) | Only parent reference and $FILE_NAME-related data change |
| **Move to a different volume** | Set to time of move | Preserved | Updated | Effectively copy then delete |
| **Rename** | Preserved | Preserved | Preserved | $STANDARD_INFORMATION entry-modified time changes |
| **Open without saving** | Preserved | Preserved | May update | Depends on access-time settings |

These are typical behaviors, and details vary by application, Windows version, and file system. Test on a representative system when a conclusion depends on them.

**Created later than Modified:** If a file's Created time is later than its Modified time on NTFS, the file is commonly a copy that preserved the source's Modified time. This is evidence of copying, not of anomaly.

#### Timestamp Manipulation ("Timestomping") Detection

Many anti-forensic tools and some scripts alter `$STANDARD_INFORMATION` timestamps but not `$FILE_NAME` timestamps. Indicators include:

1. **$SI earlier than $FN created time:** The `$STANDARD_INFORMATION` created time precedes the `$FILE_NAME` created time. Since `$FN` times are normally set at creation and change only under particular operations such as rename or move, an earlier `$SI` created time can suggest alteration, though legitimate causes exist (for example, files copied with preserved timestamps by certain archive tools).
2. **Truncated precision:** Timestamps with zero in the sub-second (100-ns) portion across all four values can indicate setting via an API that uses lower precision. Legitimate files often have non-zero fractional components, though some sources (archives, some tools) produce zero fractions.
3. **Journal mismatch:** `$UsnJrnl` and `$LogFile` entries showing a write, rename, or attribute change at a time inconsistent with the stated timestamps. A `BASIC_INFO_CHANGE` reason flag in the USN journal accompanies timestamp or attribute changes.
4. **Neighbor inconsistencies:** Files with MFT record numbers or sequence numbers adjacent to the suspect file whose creation times are inconsistent with the claimed time, since NTFS tends to allocate MFT records in rough chronological order.
5. **Application metadata conflicts:** Embedded document creation times that are later than the file-system created time, or later than the supposed file date.
6. **Clock manipulation:** Evidence that the system clock was changed, shown in event logs (for example, Windows Security event 4616, system time changed), unusual gaps or ordering in log sequence numbers, or time discontinuities across multiple artifact sources.

[Inference: No single indicator proves manipulation. Conclusions should rest on multiple independent artifacts and on testing the specific tool and file-system behavior at issue.]

**Example: Comparing $SI and $FN timestamps with `MFTECmd` and `analyzeMFT`-style output**

```text
MFTECmd.exe -f "E:\$MFT" --csv C:\out --csvf mft.csv
```

Relevant CSV columns include `Created0x10`, `LastModified0x10`, `LastRecordChange0x10`, `LastAccess0x10` (from `$STANDARD_INFORMATION`) and `Created0x30` and related columns (from `$FILE_NAME`), along with `SiFnTimeStampMismatch` flags in some versions. Column names vary by version.

**Output** (illustrative, abbreviated):

```text
EntryNumber  FileName                  Created0x10          Created0x30          Flags
48211        Vendor_Master_Final.xlsx  2024-03-05 09:12:00  2025-11-02 14:03:11  SI<FN
```

This suggests that the `$SI` created time (March 2024) precedes the `$FN` created time (November 2025). It warrants corroboration, since it is consistent with timestamp alteration but also with some legitimate copy and restore operations.

#### Time Zones, Clocks, and Offsets

- NTFS, ext4, and APFS store UTC (or UTC-based) values. FAT stores local time. Display tools may convert to the analysis workstation's time zone, which creates reporting errors.
- Record the **time zone setting of the evidence system** (Windows registry: `SYSTEM\CurrentControlSet\Control\TimeZoneInformation`) and any clock offset relative to a trusted reference.
- Daylight saving transitions create ambiguous or missing local times.
- Normalize analysis to UTC and show local-time conversions explicitly in reports.

### What Happens When a File Is Deleted

#### Layers of Deletion

| Level | What is removed | What typically remains |
| --- | --- | --- |
| **User delete to Recycle Bin / Trash** | Nothing is erased. The file is moved and renamed. | Full file, original path in `$I` record, deletion time |
| **Recycle Bin emptied or Shift+Delete** | Directory entry, in-use flag, allocation marks | Metadata record (until reuse), content clusters (until overwritten) |
| **Quick format** | File system structures are re-initialized | Much of the old data in clusters. Old metadata structures may survive partially. |
| **Full format** | Behavior depends on OS version. Modern Windows full format zero-fills the volume on Vista and later. | Typically little recoverable content after a full zero-fill |
| **Repartition / delete partition** | Partition table entry removed | Prior file system often intact in the former partition area |
| **Secure delete / wipe tool** | Data overwritten | Little or none, though tool traces and metadata may remain |
| **Reset / reinstall OS** | System areas rewritten | Variable. Depends on the type of reset and media. |
| **SSD with TRIM** | Controller may erase deallocated blocks | Often nothing recoverable from unallocated space after garbage collection |

#### Lifespan of Deleted Data

Let $U$ be the fraction of an otherwise free region that is overwritten by new allocation over time. If the file system allocates blocks effectively at random with uniform probability, the expected fraction of the original deleted clusters that survive after $W$ bytes of new data have been written into a free area of size $F$ bytes is approximately:

$$P_{survive}\approx\exp\!\left(-\frac{W}{F}\right)$$

[Inference: Real allocators are not uniformly random. Many allocate from the beginning of free space or use locality, so actual survival varies widely. Use this only as an intuition for why heavy use after deletion reduces recovery chances.]

**Practical factors affecting recoverability**

- Time elapsed and system activity since deletion (writes, updates, page file and hibernation, backups, defragmentation).
- Volume free space (a nearly full volume overwrites deleted areas sooner).
- File size and fragmentation (larger, fragmented files are more likely to be partly overwritten and harder to reconstruct).
- File system type, and whether metadata survives.
- Storage technology (HDD versus SSD with TRIM).
- Use of secure deletion tools, encryption, or cloud synchronization.
- Compression or sparse allocation.

### Deleted Data Recovery Methods

```mermaid
flowchart TD
    A["Verified forensic image"] --> B["Parse partitions and file systems"]
    B --> C["List allocated files and deleted entries from metadata"]
    C --> D{"Deleted metadata intact with data runs?"}
    D -- "Yes" --> E["Metadata-based recovery: original name, path, timestamps"]
    D -- "No" --> F["Check journals, Recycle Bin or Trash, shadow copies, snapshots, backups"]
    F --> G{"Prior state found?"}
    G -- "Yes" --> H["Recover from journal, snapshot, or backup copy"]
    G -- "No" --> I["Carve unallocated space and slack by file signature"]
    E --> J["Validate recovered content: hashes, signatures, opening in read-only viewer"]
    H --> J
    I --> J
    J --> K["Document recovery method, confidence, and limitations"]
    K --> L["Corroborate with timestamps, logs, application artifacts"]
```

#### 1. Metadata-Based Recovery (Undelete)

Uses surviving file-system metadata to rebuild a file.

- **NTFS:** Find MFT records with the in-use flag cleared, read `$FILE_NAME` and `$DATA` data runs, and verify the clusters are not allocated to another file. Recovery can restore the original name, path (via the parent reference chain, which may be broken if parent records were reused), and timestamps.
- **FAT:** Use directory entries marked `0xE5`. Recovery of contiguous files is feasible by start cluster and size. Fragmented files need heuristic reassembly.
- **ext4:** Use directory entries still present in directory blocks, or inode copies in the journal.

**Verification steps:** Confirm the sequence number, check that the data runs' clusters are currently unallocated, and check whether the recovered content matches the expected signature. If clusters were reallocated, the recovered content may belong to another file ("overwritten and substituted"), producing a file whose content does not match its name.

#### 2. File Carving

Carving searches raw data (usually unallocated space) for known file signatures.

**Common file signatures**

| File type | Header (hex) | Footer or structure notes |
| --- | --- | --- |
| JPEG | `FF D8 FF` | Footer `FF D9` |
| PNG | `89 50 4E 47 0D 0A 1A 0A` | `IEND` chunk |
| PDF | `25 50 44 46` (`%PDF`) | Ends with `%%EOF` (may appear multiple times with incremental updates) |
| ZIP / OOXML (docx, xlsx, pptx) | `50 4B 03 04` | End-of-central-directory record `50 4B 05 06` |
| OLE2 (legacy .doc, .xls, .ppt, .msg) | `D0 CF 11 E0 A1 B1 1A E1` | Sector-based structure with no simple footer |
| SQLite | `53 51 4C 69 74 65 20 66 6F 72 6D 61 74 20 33 00` | Page-structured, size in header |
| GIF | `47 49 46 38` | Trailer `00 3B` |
| RAR | `52 61 72 21 1A 07` | Varies by version |
| 7-Zip | `37 7A BC AF 27 1C` | Header contains offsets |
| MP4 / MOV | `ftyp` at offset 4 | Atom structure |

**Carving approaches**

| Approach | Description | Strength | Limitation |
| --- | --- | --- | --- |
| **Header/footer carving** | Extract data between a header and footer, or header plus a maximum size | Simple, fast | Fails when files are fragmented. May include unrelated data. |
| **Structure-based carving** | Uses internal file structure (for example, ZIP central directory, SQLite page counts, PDF cross-reference table) to determine length | More accurate for known formats | Format-specific, requires parsers |
| **Fragment-aware carving** | Tries to reassemble fragmented files with validation (for example, bifragment gap carving, decoder-based validation) | Recovers fragmented files | Computationally heavier, not guaranteed |
| **Content-based identification** | Statistical classification of fragments by byte frequency or entropy | Helpful for fragments with no header | Probabilistic |
| **Block-hash matching** | Compare block hashes against known file blocks | Finds portions of known files | Requires reference data |

**Carved files have no original name, path, or file-system timestamps.** Evidence value rests on the file content (and embedded metadata), and on the offset where it was found.

**Example: Carving with `foremost` and `scalpel`-style configuration, and `photorec`**

```bash
# Illustrative. Run against a forensic image or a read-only mounted copy, never the original device.
foremost -t pdf,jpg,zip,ole -i /evidence/CASE-2026-033/EV-033-002.dd \
         -o /analysis/CASE-2026-033/carve_foremost

photorec /d /analysis/CASE-2026-033/carve_photorec /cmd /evidence/CASE-2026-033/EV-033-002.dd \
         partition_none,options,keep_corrupted_file_no,search
```

Options and output differ by version. Carving output should be hashed, labeled, and associated with an offset or log record so it can be traced to the source image.

**Example: Simple Python signature carver for JPEG and PDF (educational)**

```python
import hashlib
import pathlib

SIGS = {
    "jpg": (b"\xff\xd8\xff", b"\xff\xd9", 20 * 1024 * 1024),
    "pdf": (b"%PDF-",        b"%%EOF",    50 * 1024 * 1024),
}

def carve(image_path: str, out_dir: str, chunk: int = 64 * 1024 * 1024):
    out = pathlib.Path(out_dir)
    out.mkdir(parents=True, exist_ok=True)
    data = pathlib.Path(image_path).read_bytes() if pathlib.Path(image_path).stat().st_size < chunk \
        else None
    # For large images, use mmap or chunked scanning with overlap. Kept simple here.
    if data is None:
        import mmap
        f = open(image_path, "rb")
        data = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
    results = []
    for ext, (hdr, ftr, max_len) in SIGS.items():
        pos = 0
        while True:
            start = data.find(hdr, pos)
            if start < 0:
                break
            end = data.find(ftr, start + len(hdr), start + max_len)
            if end >= 0:
                end += len(ftr)
                blob = bytes(data[start:end])
                name = f"{ext}_{start:012d}.{ext}"
                (out / name).write_bytes(blob)
                results.append({"offset": start, "length": len(blob), "file": name,
                                "sha256": hashlib.sha256(blob).hexdigest()})
            pos = start + len(hdr)
    return results
```

This sketch illustrates the principle only. It uses basic header/footer matching, so it fails on fragmented files, and it will also extract false positives. Production carving relies on validated tools.

**Entropy as a triage aid:** The Shannon entropy of a block $B$ with byte frequencies $p_i$ is:

$$H(B)=-\sum_{i=0}^{255}p_i\log_2 p_i$$

Values near 8 bits per byte suggest encrypted or compressed data. Values near 0 suggest uniform content such as zero-filled blocks. Entropy helps locate wiped regions, encrypted containers, and compressed archives, but it does not identify content by itself.

#### 3. Journal, Log, and Snapshot Recovery

| Source | What it can reveal |
| --- | --- |
| **NTFS `$UsnJrnl:$J`** | File names and reason flags (create, delete, rename, data overwrite) with timestamps, even after deletion. It does not store content. |
| **NTFS `$LogFile`** | Recent low-level metadata operations, sometimes including earlier attribute values |
| **ext4 journal** | Earlier versions of inodes and directory blocks, which can contain extent information cleared at deletion |
| **Volume Shadow Copies** | Previous versions of files and directories at snapshot times |
| **APFS snapshots, Time Machine** | Earlier states of the volume |
| **Windows File History, backups, cloud versions** | Prior file versions, including from deleted files |
| **Application autosave and temp files** | Prior versions of documents (for example, Office AutoRecover, temp `~$` owner files, `.tmp` files) |
| **Hibernation file, page file, swap, crash dumps** | Memory fragments, including document content and credentials |
| **Windows Search index and thumbnail caches** | Evidence of file names and content previews for files that no longer exist |

**Example: Listing deleted-file events from the NTFS USN journal**

```text
MFTECmd.exe -f "E:\$Extend\$J" --csv C:\out --csvf usn.csv
```

**Output** (illustrative, abbreviated):

```text
UpdateTimestamp (UTC)  Name                      UpdateReasons
2025-11-02 14:03:09    Vendor_Master_Final.xlsx  FileCreate
2025-11-02 14:03:11    Vendor_Master_Final.xlsx  DataExtend|DataOverwrite|Close
2025-11-20 18:44:52    Vendor_Master_Final.xlsx  FileDelete|Close
```

The USN journal is circular, so older entries are overwritten. Its retention window depends on journal size and activity, and may be days to months. Early acquisition matters.

#### 4. Recovery from Application and Database Structures

- **SQLite databases** (browser history, messaging, some accounting and mobile apps): Deleted records can remain in free pages, in the freelist, in unallocated page space within a page, or in the write-ahead log (`-wal`) and rollback journal. Specialized parsers recover these.
- **Microsoft Access, Outlook PST/OST:** Deleted items may persist in the file until compaction.
- **Office documents:** Previous content can remain inside the file due to incremental saves in legacy formats, and in ZIP-based formats a file may carry unreferenced parts (for example, orphaned embedded objects) or revision history.
- **PDF:** Incremental updates can retain earlier versions of content. Redacted but not properly sanitized PDFs may retain the text beneath the redaction.
- **Email stores:** Deleted messages can persist in the `Recoverable Items` folder (Exchange) or in unallocated space of local stores.

#### 5. SSD, TRIM, and Flash Considerations

| Factor | Effect on recovery |
| --- | --- |
| **TRIM enabled** | When a file is deleted, the OS tells the SSD that the blocks are unused. The controller may erase them in background garbage collection, after which reads return zeros or other data. |
| **Garbage collection timing** | Occurs on the controller's schedule and may continue after the system is powered, even through a write blocker, so data can change between examinations. |
| **Wear leveling** | Logical blocks map to physical pages that may differ over time. Old physical copies of data may exist in blocks not addressable by the host, but are generally inaccessible without chip-off techniques. |
| **Encryption** | Many modern SSDs and OS configurations encrypt data on the device. Without keys, residual data is not interpretable. |
| **eMMC, SD cards, USB flash** | Typically have simpler controllers and often do not implement TRIM. Recovery chances are generally higher than on SATA or NVMe SSDs, but vary widely. |
| **NVMe** | Deallocate commands and controller behavior vary by model |

[Inference: Research publications have documented that deleted data recoverability on TRIM-enabled SSDs is often low and unpredictable. Behavior varies by controller and firmware, and no universal rule exists.] Examiners should document drive model and firmware, and whether TRIM was active (on Windows, `fsutil behavior query DisableDeleteNotify` shows the setting).

**Chip-off and JTAG/ISP techniques** that read flash memory directly are specialized procedures typically performed in laboratories, and require translating physical pages to logical blocks using controller-specific knowledge.

### Slack Space and Unallocated Space

- **File slack** can contain remnants of previously stored data in the part of the last cluster beyond the end of the current file, though many modern operating systems zero the remainder of the last sector. Content found in slack must be interpreted carefully because it does not necessarily belong to the file whose slack it occupies.
- **Volume slack** is the area between the end of the file system and the end of the partition.
- **Partition gaps** between partitions may hold hidden data or remnants of former partitions.
- **Unallocated clusters** often hold remnants of deleted files. A string match in unallocated space proves the content existed on the medium at some time but does not by itself show who placed it there, when, or whether the user knew of it.

### Metadata Beyond the File System

File-system metadata describes the container. **Embedded (application) metadata** describes the content and how it was produced. Together they allow cross-validation.

#### Office Open XML (docx, xlsx, pptx)

These formats are ZIP packages of XML parts.

| Part | Content |
| --- | --- |
| `docProps/core.xml` | Title, subject, creator, `lastModifiedBy`, created and modified timestamps (UTC), revision number, last printed |
| `docProps/app.xml` | Application name and version, total editing time, pages, words, company, template |
| `docProps/custom.xml` | Custom properties |
| `word/document.xml`, `xl/workbook.xml`, `xl/worksheets/*.xml` | Content, formulas, hidden sheet state flags |
| `word/comments.xml`, tracked-change elements | Comments and revisions with author and date |
| `xl/sharedStrings.xml` | String table (can retain strings no longer referenced in cells) |
| `xl/calcChain.xml` | Calculation chain, which can show cells that once contained formulas |
| `word/_rels` and related `_rels` files | Relationships, including external links and templates |
| `customXml` | Embedded XML data, sometimes document management IDs |

**Example: Reading core properties from an xlsx file**

```python
import zipfile, xml.etree.ElementTree as ET

NS = {
    "cp": "http://schemas.openxmlformats.org/package/2006/metadata/core-properties",
    "dc": "http://purl.org/dc/elements/1.1/",
    "dcterms": "http://purl.org/dc/terms/",
}

def core_props(path):
    with zipfile.ZipFile(path) as z:
        root = ET.fromstring(z.read("docProps/core.xml"))
    g = lambda tag: (root.find(tag, NS).text if root.find(tag, NS) is not None else None)
    return {
        "creator": g("dc:creator"),
        "lastModifiedBy": g("cp:lastModifiedBy"),
        "created": g("dcterms:created"),
        "modified": g("dcterms:modified"),
        "revision": g("cp:revision"),
    }

print(core_props("Vendor_Master_Final.xlsx"))
```

**Output** (illustrative):

```text
{'creator': 'j.cruz', 'lastModifiedBy': 'a.dizon', 'created': '2024-03-05T09:12:00Z',
 'modified': '2025-11-02T14:03:00Z', 'revision': '14'}
```

**Cross-checks that matter in accounting matters**

- Embedded `created` earlier than the file-system created time suggests a copy of an older file, whereas an embedded `created` later than the claimed date of the document suggests it could not have existed at the claimed time.
- `lastModifiedBy` and `creator` values are user-entered or account-derived and can be edited or sanitized. They are leads, not proof.
- Total editing time and revision count give a sense of effort and history, but are also modifiable.
- Excel files can contain **hidden sheets** (state `hidden` or `veryHidden`), hidden rows and columns, defined names, external links, and cell comments.
- Legacy `.xls` and `.doc` files (OLE2) may contain remnants in unused sectors, summary information streams, and incremental saves.

#### PDF Metadata

| Field | Content |
| --- | --- |
| Info dictionary | Title, Author, Creator (application), Producer (conversion software), CreationDate, ModDate |
| XMP metadata stream | Extended metadata, document and instance IDs |
| Document structure | Incremental update sections, with earlier versions of objects retained |
| Fonts and embedded objects | Evidence of the generating application |

A PDF reported to be a "scan" but with a `Producer` of a word processor, or a claimed 2023 invoice with a `CreationDate` in 2025, warrants further analysis. Metadata can be altered, so corroborate.

#### Image Metadata (EXIF and Others)

EXIF can include device make and model, serial number, capture time (often local without a time zone), GPS coordinates, editing software, and thumbnails. Thumbnails can retain earlier image states. Social-media and messaging platforms commonly strip EXIF on upload. Timestamps inside EXIF are set by the device and depend on its clock.

#### Email Metadata

| Element | Notes |
| --- | --- |
| Headers | `Received` chain, `Date`, `Message-ID`, `From`, `Return-Path`, authentication results (SPF, DKIM, DMARC). Headers can be forged, and the lowest `Received` line is typically the most trustworthy within the organization's own servers. |
| Message stores | PST/OST, MBOX, EML, MSG. Contain folder structure, flags, and sometimes deleted items. |
| Server logs and journaling | Exchange message tracking logs and journaling mailboxes independently record message transit. |
| Attachments | Carry their own metadata, so attachment-level and message-level times can be compared. |

#### Database and ERP Metadata

For structured data, the metadata question is usually *who changed what and when* in the system of record:

- Audit trail tables and change logs (user, timestamp, old value, new value, transaction code).
- Database transaction logs (for example, SQL Server transaction log, Oracle redo logs, PostgreSQL WAL), which can reconstruct earlier states or show deleted rows. Availability depends on recovery model and log retention.
- System-versioned (temporal) tables and row-version columns.
- Backups and snapshots at known dates.
- Application-level journal entry metadata: creation timestamp, posting timestamp, preparer and approver IDs, source module, and reversal links.

Journal-entry metadata anomalies often include entries created after period close but dated within the period, entries by users with no normal posting role, entries posted outside business hours, and rapid create-and-reverse patterns.

#### Metadata Reliability

| Metadata type | Who controls it | Reliability considerations |
| --- | --- | --- |
| File-system timestamps | OS, and anyone with sufficient privileges using tools | Can be altered with common utilities. Cross-check with journals and logs. |
| Embedded document properties | Application and user | Editable and strippable. Useful to detect conflicts. |
| Server-side logs | System administrators | Generally harder for an end user to alter, but administrators may have access. Verify log integrity controls. |
| Third-party records (bank, cloud provider) | Independent party | Strongest independence, subject to obtaining authentic productions |
| Hashes and signatures | Depends on where recorded | Meaningful only if recorded independently |

Metadata can be altered, but each alteration may leave a conflicting trace elsewhere. Forensic reasoning focuses on **consistency across independent sources** rather than reliance on a single field.

### Operating-System Artifacts Useful in Financial Investigations

#### Windows

| Artifact | Location (typical) | Shows |
| --- | --- | --- |
| **Registry hives** | `NTUSER.DAT`, `SYSTEM`, `SOFTWARE`, `SAM`, `UsrClass.dat` | Configuration, user activity, installed programs |
| **USBSTOR and MountedDevices** | `SYSTEM` hive | USB devices connected, serial numbers, first and last connection times |
| **Setupapi logs** | `C:\Windows\INF\setupapi.dev.log` | First-connection times for devices |
| **Shellbags** | `NTUSER.DAT`, `UsrClass.dat` | Folders browsed, including on removable or network locations |
| **Jump Lists** | `AutomaticDestinations`, `CustomDestinations` | Recently used files per application |
| **LNK (shortcut) files** | `Recent` folder and others | Target path, volume serial, timestamps of the target at the time, source system information |
| **Prefetch** | `C:\Windows\Prefetch` | Program execution, counts, and recent run times (availability varies on SSD systems and by version) |
| **Amcache and Shimcache** | Registry and `AppCompatCache` | Evidence of executables present or run |
| **UserAssist, RecentDocs, OpenSavePidlMRU** | `NTUSER.DAT` | Files and applications opened, dialogs used |
| **Event logs** | `C:\Windows\System32\winevt\Logs` | Logons, process creation (if enabled), file access auditing (if enabled), time changes |
| **Recycle Bin** | `$Recycle.Bin` | Deleted items, original paths, deletion times |
| **Windows Search index** | `Windows.edb` or newer database | Names and content snippets of indexed files |
| **Browser artifacts** | User profile folders | History, downloads, cache, saved sessions |
| **Thumbnail cache** | `thumbcache_*.db` | Previews of images and some documents |
| **OneDrive, Dropbox, Google Drive client artifacts** | User profile and application data | Synchronization logs and file lists, including deleted files |
| **Windows Timeline / Activity History, Program Compatibility data** | User database | Application and document use (feature availability varies by Windows version) |
| **$Recycle, Pagefile, hiberfil.sys** | Volume root | Memory remnants and prior states |

Artifact locations, formats, and availability change across Windows versions, so verify them on a reference system matching the evidence.

#### Linux and macOS

| Platform | Artifacts |
| --- | --- |
| **Linux** | Shell history files, `~/.local/share/Trash`, system logs under `/var/log`, package manager logs, journald, cron entries, `~/.cache`, recently-used lists, `auth.log` |
| **macOS** | Unified logs, `.DS_Store`, Quarantine events, FSEvents, Spotlight metadata, Trash, `KnowledgeC` and related databases (varies by version), Time Machine snapshots |

#### Cloud-Synchronized Files

Files in OneDrive, Google Drive, Dropbox, and similar folders can have:

- Server-side version history and trash retention independent of the local device.
- Local placeholder files (on-demand sync) that carry reparse points on NTFS, so a "present" file may not contain local content.
- Sync logs and databases that list file names, hashes, and timestamps for files that were later deleted locally.

### Anti-Forensics and Counter-Techniques

| Technique | Description | Possible indicators |
| --- | --- | --- |
| **Secure deletion tools** | Overwrite file content and sometimes metadata, free space, or names | Tool installation traces, prefetch, execution evidence, repeating patterns (zeros or random data) in previously used regions, renamed files with random names in USN journal |
| **Free-space wiping** | Overwrites unallocated space | Large unallocated regions of uniform bytes or high-entropy random data, unusual disk write activity logs |
| **Timestomping** | Alters timestamps | `$SI` vs `$FN` mismatches, truncated sub-second precision, journal conflicts |
| **Renaming and extension changes** | Hides file type | Signature mismatch against extension |
| **Steganography** | Hides data inside other files | Unusual file sizes, statistical anomalies, tool traces |
| **Encrypted containers** | VeraCrypt or similar containers | Large files with high entropy and no header, tool artifacts, mounted-volume traces in registry |
| **Hidden partitions, HPA/DCO** | Conceals areas of the drive | Capacity discrepancies, partition gaps |
| **Alternate data streams** | Attach hidden streams to files | ADS enumeration in tools |
| **Log clearing** | Deletes event logs | Event 1102 (Security log cleared), Event 104 (System log cleared), gaps in record numbers |
| **Cloud and remote wipe** | Remote wipe commands | MDM and cloud provider logs |
| **System clock changes** | Alters time before actions | Time-change events, discontinuities in sequence |
| **Metadata scrubbing tools** | Strip embedded properties | Absence of expected properties, tool artifacts |
| **Virtual machines and live-boot media** | Run in isolation or leave little trace | VM files, virtual disk artifacts, boot logs |

**Deletion versus destruction:** Evidence of deletion, wiping, or tool use may itself be probative of intent, especially when it follows a trigger event such as a hotline report or a document request. Deleting data before a duty to preserve arises is not necessarily improper, and the timing relative to the trigger is the legally relevant fact. Counsel should evaluate intent and legal consequences.

### Timeline Analysis

**Purpose:** Merge timestamps from many sources to reconstruct sequences of activity.

**Sources:** file-system MACB values, USN journal, event logs, registry key last-write times, browser history, email, LNK and Jump List entries, Prefetch, database audit trails, and cloud logs.

**Workflow**

1. Normalize all times to UTC and record any known clock offsets.
2. Extract timestamps with validated tools into a common format.
3. Merge and sort. Mark the source and reliability of each entry.
4. Filter to the relevant window, users, and file types.
5. Identify clusters (bursts of activity), gaps, and conflicts.
6. Corroborate key events with independent sources.
7. Document assumptions, tool versions, and exclusions.

**Example: Super-timeline with Plaso (illustrative)**

```bash
# Parse a mounted or imaged source into a Plaso storage file
log2timeline.py --storage-file /analysis/CASE-2026-033/case.plaso \
                /evidence/CASE-2026-033/EV-033-002.E01

# Export a filtered CSV for a date window, in UTC
psort.py -o l2tcsv -w /analysis/CASE-2026-033/timeline.csv \
         /analysis/CASE-2026-033/case.plaso \
         "date > '2025-10-25 00:00:00' AND date < '2025-11-25 00:00:00'"
```

Options vary by Plaso version, so verify against the installed documentation.

**Output** (illustrative, abbreviated):

```text
date,time,timezone,MACB,source,sourcetype,type,user,host,short,desc
2025-11-02,14:03:09,UTC,B...,FILE,NTFS $MFT,Creation Time,-,HOST01,-,.../Vendor_Master_Final.xlsx
2025-11-02,14:12:40,UTC,....,REG,Registry,Last Write,-,HOST01,-,USBSTOR ... Disk&Ven_SanDisk
2025-11-02,14:15:02,UTC,....,LNK,Windows Shortcut,Last Access,-,HOST01,-,E:\Vendor_Master_Final.xlsx
2025-11-20,18:44:52,UTC,....,FILE,NTFS USN,FileDelete,-,HOST01,-,Vendor_Master_Final.xlsx
```

**Interpretation of the sample:** A spreadsheet was created at 14:03, a USB device was connected at 14:12, a shortcut referencing a file on drive `E:` was created at 14:15, and the file was deleted on 2025-11-20. These are leads that support, but do not alone establish, copying of the file to the USB drive. Corroboration would require matching the USB serial number to the device, locating the file on the device, and comparing hashes.

**Timeline pitfalls**

- Mixing local and UTC times without normalization.
- Treating a "last write" time of a registry key as an event time for a specific action. It reflects the last modification of that key.
- Over-reading access times.
- Ignoring clock skew between systems.
- Presenting a timeline as proof of user intent rather than a sequence of recorded events.

### Validation, Reliability, and Documentation

#### Validating Recovery Results

| Check | Purpose |
| --- | --- |
| **Hash the recovered file and record its source offset or metadata record** | Traceability |
| **Verify signature against content type** | Detect misidentified or corrupt content |
| **Open in a read-only, sandboxed viewer** | Confirm readability without executing macros or altering the file |
| **Compare against another tool's output** | Cross-tool verification |
| **Cross-check against metadata and logs** | Corroboration |
| **Assess completeness** | Partial or fragmented recoveries must be labeled as such |
| **Test known data** | Create test files, delete them, image, and recover them to measure a method's success on the same type of system |

**Recovery confidence classification (example scheme):**

| Class | Definition |
| --- | --- |
| **A: Complete** | Full content recovered, structure valid, metadata intact, hash recorded |
| **B: Complete content, partial metadata** | Content valid but original name or timestamps lost (typical of carving) |
| **C: Partial** | Some content recovered, file does not open fully or contains known gaps |
| **D: Fragment or indicator only** | String, name, or log entry showing the file existed, but no recoverable content |

#### Tool Validation

- Use tools with published test results (for example, NIST CFTT reports for file carving and imaging) and note the scope and limits of those reports.
- Re-test after tool updates using reference data sets such as those from NIST CFReDS.
- Run a second tool on critical findings.
- Keep tool versions, command lines, and settings with the working papers.
- Understand tool limitations. For example, timestamps displayed by a tool may be converted to a local time zone, and some tools combine `$SI` and `$FN` values in ways that obscure mismatches.

#### Documentation for Reproducibility

Record, for each finding:

- Source evidence item ID and verified hash.
- Partition and file system, with offsets.
- Tool, version, command, and settings.
- The artifact location (MFT record number, inode, offset, registry path).
- Raw values and interpreted values (for example, FILETIME and the converted UTC date).
- Reasoning and alternatives considered.
- Limitations and error considerations.

### Application in Forensic Accounting

#### Common Investigative Questions and Techniques

| Question | Techniques |
| --- | --- |
| Was the spreadsheet created when claimed? | Compare `$SI`, `$FN`, USN journal, embedded properties, and neighboring files. Check clock-change events. |
| Was data copied to a USB drive? | USBSTOR and setupapi times, LNK, Shellbags, Jump Lists, file-system timestamps on the target device (created later than modified pattern), USN journal |
| Was a ledger or vendor list deleted? | MFT deleted records, Recycle Bin `$I`, USN journal, carving, shadow copies |
| Who edited the file last? | Embedded `lastModifiedBy`, tracked changes, user profile artifacts, event logs, application logs |
| Was a document backdated? | Metadata conflicts, application version and font artifacts, PDF producer details, email transmission records, third-party records |
| Were records tampered with after a hotline report? | Timeline relative to trigger date, USN journal, wiping-tool traces, log clearing events |
| Are the recovered figures reliable? | Hash validation, comparison with ERP and bank records, reproducibility |
| What did the sender actually send? | Email headers, server logs, attachment metadata, hash comparison of attachments |

#### Proportionality and Privilege

Imaging and recovery can expose personal and privileged content. Agree with counsel on a review protocol: filter terms, date windows, privilege screening, and restricted access to out-of-scope personal data.

### Worked Example: Suspected Backdated Side-Agreement and Deleted Reconciliations

**Scenario:** Cobalt Valley Manufacturing, a fictional company, faces allegations that a regional controller concealed return rights granted to distributors (a side agreement) and later deleted reconciliations showing the exposure. A hotline report on 2025-11-18 triggers an investigation. Counsel retains a forensic accounting firm. A validated image of the controller's laptop (NTFS, SSD, Windows 11) was acquired through a write blocker, hashed, and logged in the chain of custody.

**Step 1: Identify the file system and the state of deletion**

Parsing the image shows a GPT disk with an EFI partition, a recovery partition, and an NTFS system volume (4,096-byte clusters). `fsutil` data recovered from the registry indicates TRIM was enabled (`DisableDeleteNotify = 0`). [Inference: TRIM being enabled lowers the expected recoverability from unallocated space, so the examiner prioritizes metadata, journals, and shadow copies over carving.]

**Step 2: Establish what the file system shows**

| Artifact | Finding |
| --- | --- |
| MFT, record 51,774 (in-use flag cleared) | Name `Distributor_Return_Reconciliation_Q3.xlsx`. `$SI` created 2025-09-28 08:41:07 UTC. `$FN` created 2025-09-28 08:41:07 UTC. Data runs intact. |
| USN journal | `FileCreate` 2025-09-28 08:41:07. Multiple `DataOverwrite` events through 2025-10-12. `FileDelete` 2025-11-19 22:07:31 UTC. |
| Recycle Bin `$I` record | Original path `C:\Users\controller\Documents\Q3\`. Deletion time 2025-11-19 22:06:58 UTC. |
| Event log | Security event 1102 (log cleared) at 2025-11-19 22:15:44 UTC. |
| Time reference | The hotline report and the controller's notification of a document request occurred on 2025-11-18 and 2025-11-19 respectively. |

**Step 3: Recovery**

The data runs for the deleted file are intact and the clusters are unallocated, so a metadata-based recovery restores the file with its original name. The recovered file's SHA-256 is recorded. A Volume Shadow Copy from 2025-11-12 also contains an earlier version of the file, which is exported separately and hashed.

**Step 4: Content and embedded metadata**

| Source | Observation |
| --- | --- |
| Recovered file `docProps/core.xml` | Creator `r.cobalt`, `lastModifiedBy` `r.cobalt`, revision 41 |
| Workbook | One `veryHidden` sheet named `Adj`, containing return-right exposure by distributor |
| `calcChain.xml` and shared strings | Include references to distributor names in cells later cleared in the final version |
| Shadow-copy version | Shows the reconciliation before 12 distributor lines were removed |

**Step 5: A related backdating question: the side-agreement PDF**

The company produces a signed PDF side agreement dated 2025-06-30. Analysis shows:

| Test | Result |
| --- | --- |
| PDF `CreationDate` | 2025-10-02 |
| `Producer` | A word-processor PDF export library |
| File-system created time | 2025-10-02 11:20:18 UTC |
| Email attachment of the same file | Sent 2025-10-02 11:34 UTC (header and server log consistent) |
| Counterparty's own production | Contains a different version of the agreement with a 2025-07-02 date |

[Inference: The PDF was created on or after 2025-10-02, which is inconsistent with a document created on 2025-06-30. This does not by itself establish intent to deceive, since the PDF could be a later re-export of an earlier original, so further evidence (the earlier original, drafts, and interviews) is needed.]

**Step 6: Assembling the timeline**

| UTC time | Event | Source |
| --- | --- | --- |
| 2025-09-28 08:41 | Reconciliation workbook created | MFT, USN |
| 2025-10-02 11:20 | Side-agreement PDF created | PDF metadata, MFT |
| 2025-11-12 | Shadow copy captures prior workbook version | VSS |
| 2025-11-18 | Hotline report received | Company record |
| 2025-11-19 22:06 | File moved to Recycle Bin then deleted | `$I`, USN |
| 2025-11-19 22:15 | Security log cleared | Event 1102 |

**Step 7: Corroboration and limits**

- Compare the shadow-copy version's figures with the ERP and bank records to quantify the exposure. The quantification uses independent systems rather than the controller's spreadsheet alone.
- Interview the controller regarding deletion and the log clearing. [Inference: Deleting and clearing logs shortly after notification is consistent with concealment, but legal characterization of intent belongs to counsel and the trier of fact.]
- Document the limits: carved fragments from unallocated space were unreliable given TRIM, and some filenames in the cleared log cannot be recovered.

**Step 8: Reporting**

The report states the facts found, the artifacts relied upon with record numbers and hash values, the conversion of times to UTC, the confidence class of each recovered file, the alternatives considered (for example, an automated cleanup tool), and the tests performed to validate the methods.

### Common Pitfalls and Troubleshooting

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating access time as proof of opening a file | Overstated conclusion | Check access-time settings, corroborate with other artifacts |
| Misreading Created after Modified as manipulation | False accusation | Recognize it as a typical copy signature |
| Local versus UTC time confusion | Incorrect timeline | Normalize to UTC and record time zones |
| Assuming carved files belong to a user | Misattribution | Carved data has no owner. Corroborate with other evidence. |
| Relying on one tool | Tool-specific errors | Cross-validate critical findings |
| Opening or mounting evidence read-write | Alters metadata | Use read-only mounts or images and recheck hashes |
| Ignoring SSD and TRIM behavior | Unrealistic expectations of recovery | Document drive model, TRIM status, and expectations |
| Assuming a deleted file was "wiped" because it is not found | Wrong conclusion | Report only what was searched, how, and what the limits were |
| Treating document properties as authoritative | Missing alterations | Compare with file-system and server-side records |
| Conflating a log entry with content presence | Overstated claim | Distinguish evidence that a file existed from evidence of its contents |
| Missing journals and snapshots | Lost recovery opportunities | Acquire early. Check VSS, USN, `$LogFile`, backups |
| Recovering overwritten clusters assumed to be the original | Wrong content under right name | Validate signatures and content |
| Failing to preserve volatile data first | Loss of encryption keys and live artifacts | Follow order of volatility |
| Not documenting parameters | Irreproducible work | Keep command logs and settings |
| Presenting inference as fact | Credibility damage | Label inference and state alternatives |

### Best-Practice Checklist

1. Work only from verified forensic images or read-only mounts, and confirm hashes before and after analysis.
2. Identify partitioning, volume management, encryption, and file systems before interpreting artifacts.
3. Record the time zone and clock state of the evidence system, and normalize analysis to UTC.
4. Prioritize metadata-based recovery, then journals, snapshots, and backups, then carving.
5. Check for TRIM, SSD behavior, and encryption early to set recovery expectations.
6. Compare `$STANDARD_INFORMATION` and `$FILE_NAME` timestamps, journals, and embedded metadata to test authenticity claims.
7. Extract application and server-side metadata, and treat user-editable fields as leads.
8. Build a timeline from multiple independent sources and corroborate key events.
9. Validate recovered files by hash, signature, and read-only viewing, and classify the confidence of each recovery.
10. Use validated tools, cross-check critical findings with a second tool, and keep tool versions and settings.
11. Distinguish clearly between facts, inferences, and unknowns in reports.
12. Coordinate with counsel on privilege, privacy, and intent-related characterizations.
13. Preserve and document everything needed for another examiner to reproduce the findings.

**Key Points**

- File systems separate **directory entries, metadata, and content**. Deletion usually removes the first two references and leaves content until it is overwritten.
- NTFS offers the richest recovery and timeline evidence through the MFT, `$FILE_NAME` and `$STANDARD_INFORMATION` timestamps, the USN journal, `$LogFile`, the Recycle Bin, and Volume Shadow Copies.
- FAT stores local-time timestamps and loses cluster chains at deletion, ext4 often clears extent data at deletion (journals may help), and APFS relies on snapshots and copy-on-write behavior.
- **Typical copy behavior preserves Modified time and sets a new Created time**, so Created later than Modified often indicates a copy and not manipulation.
- Timestamp manipulation is suggested by `$SI` and `$FN` mismatches, truncated precision, and journal conflicts, but must be supported by multiple independent artifacts.
- Carved files lack names, paths, and timestamps, so metadata-based recovery, journals, snapshots, and backups are preferred where available.
- TRIM, garbage collection, wear leveling, and encryption can make deleted-data recovery from SSDs unreliable. Document the device and settings.
- Embedded metadata (Office, PDF, EXIF, email headers, database audit trails) complements file-system metadata, and consistency across independent sources is the basis of authenticity conclusions.
- Evidence of deletion or wiping is a fact to be reported with timing relative to legal triggers. Characterizing intent is a legal question.
- Validated tools, hash records, confidence classifications, and complete documentation make findings reproducible and defensible.

**Conclusion**

File system, metadata, and deleted-data analysis turns the residue of ordinary computer use into evidence that can be tested and explained. For forensic accountants, the practical value lies in answering when a ledger or agreement was created, whether it was copied or altered, what was removed and when, and how those events relate to transactions and legal triggers. Reliable conclusions come from understanding how each file system behaves at creation, copy, modification, and deletion, from corroborating timestamps across independent sources, from recognizing the limits imposed by storage technology and anti-forensic activity, and from documenting methods so another examiner can reproduce the results. Findings should be presented with clear separation between observed artifacts, reasoned inferences, and matters left to counsel and the trier of fact.

**Related Topics**

- Forensic imaging, write blocking, and hash validation
- Chain of custody documentation
- Windows registry and event log forensics
- Email and messaging forensics, including header analysis
- Mobile device forensics and application database recovery
- Memory forensics and live-response collection
- Cloud and SaaS evidence acquisition and audit-log analysis
- Anti-forensics detection and counter-forensic analysis
- Timeline analysis and super-timeline tooling
- Office document, PDF, and image metadata analysis
- ERP and database audit trail forensics
- Expert reporting and testimony on digital artifacts