## Libraries and Version Control in TIA Portal


### Overview

TIA Portal (STEP 7) provides two complementary mechanisms for reuse and change management:

| Mechanism | Purpose | Main Artifacts |
| --- | --- | --- |
| **Libraries** | Store reusable objects (blocks, data types, tag tables, devices, HMI screens) once and reuse them across projects, with lifecycle control | Project library, global libraries, library types, master copies |
| **Version control** | Track changes, compare states, restore earlier states and collaborate on engineering | Library type versions, project archives, compare editors, multiuser engineering, external VCS integration (for example Git-based workflows via SiVArc/Openness or the TIA Portal Version Control Interface) |

[Unverified] Product names, edition limits, licensing requirements and feature availability (for example multiuser engineering, the Version Control Interface and library synchronization) vary by TIA Portal version. Confirm them in the documentation of the installed version.

**Key Points**

- Libraries solve the problem of **consistent reuse**: one tested definition, many uses, controlled updates.
- Version control solves the problem of **traceability**: who changed what, when, why, and how to return to a known-good state.
- A sound strategy combines both: versioned library types for standard functions, plus project-level archiving and change tracking for machine-specific code.

```mermaid
flowchart LR
    A["Develop type in project library"] --> B["Test and release version"]
    B --> C["Copy to global library"]
    C --> D["Use in machine projects as instances"]
    D --> E["Update to newer type version"]
    E --> F["Archive project and record release"]
    B --> G["Fix or improve, create next version"]
    G --> B
```

---

### Library Concepts

#### Library Types of Storage

| Library | Scope | Typical Use |
| --- | --- | --- |
| **Project library** | Stored inside one project. Opened and saved with the project | Standards used by one machine or project, development of new types |
| **Global library** | Stored as a separate file (extension `.al<version>`, such as `.al19`). Can be opened by any project | Company-wide standards, shared between engineers and projects |
| **Corporate library** (concept) | A global library managed centrally, usually read-only for most users | Controlled distribution of approved standards |

#### Library Elements

A library has two sections:

| Section | Contents | Behavior |
| --- | --- | --- |
| **Types** | Library types: PLC blocks (FB, FC), PLC data types (UDT), HMI faceplates and screens, HMI tag types and other supported objects | Versioned, with a managed lifecycle, and instances in projects are linked to the type |
| **Master copies** | Copies of arbitrary objects: devices, OBs, DBs, tag tables, screens, networks, complete stations | Not versioned. Used as templates. A copy in a project has no link back to the master |

**Types vs Master Copies**

| Aspect | Library Type | Master Copy |
| --- | --- | --- |
| Versioning | Yes, with version numbers and states | No |
| Link to instances | Maintained, with update propagation | None after copying |
| Update behavior | Update all instances to a new version | Copy again manually |
| Best for | Standard motor, valve, PID wrappers, UDTs, faceplates | Project templates, OB configurations, hardware stations, screen layouts |
| Consistency checks | Enforced on release | Not enforced |

#### Type Versions and States

A library type can hold several versions. Each version has a **version number** in the form `major.minor.patch` (for example `1.2.0`) and a state.

| State | Meaning |
| --- | --- |
| **In testing** | The version is still being edited. It can be changed. Use for development |
| **Committed** | The version is released and read-only. It can no longer be changed. A new version must be created for modifications |
| **Default version** | The version used when a new instance is created from the type |
| **Obsolete / unused** | Older versions that can be cleaned up when no instance uses them |

[Unverified] Exact state names and the available version number scheme can vary by version.

**Rules for committed versions** (typical):

- Once committed, a version cannot be changed.
- Each new version must have a different version number than any existing one.
- A committed version can be deleted only when the project has no instances of it, or after instances are updated.
- Types used inside other types must also be committed before the parent can be committed, so the dependencies are consistent.

---

### Creating and Managing Libraries

#### Working with the Project Library

1. Open the **Libraries** task card, then **Project library**.
2. Drag a block, UDT or screen into the **Types** area, or use **Add to library as type**.
3. TIA Portal checks the object for consistency (for example, no absolute references to global tags that are not part of the type) and creates version `0.0.1` in testing.
4. Edit the type in the **Library view** (**Types** folder), using **Edit type**.
5. When the version is stable, choose **Commit**, enter a version number and a comment.

#### Working with a Global Library

1. In the Libraries task card, choose **Global libraries**, then **Create new global library**. Select a name, path and optional comment.
2. Drag or copy types and master copies from the project library into the global library.
3. Save the global library. Distribute the file by shared folder, version control system or an archive.
4. In other projects, open the library through **Open global library**. Open it **read-only** if users must not change it.

[Unverified] Opening a global library read-only prevents accidental changes, and the file system permissions of the share are an additional safeguard.

#### Designing Reusable Types

A library type should be self-contained and parameterized.

| Practice | Reason |
| --- | --- |
| Use only the block **interface** (Input, Output, InOut, Static) to exchange data | Types that use global tags or absolute addresses cannot be used in other projects without changes |
| Use **UDTs** for structured data | A single definition for interfaces, DBs and HMI |
| Avoid hard-coded hardware addresses | Make the connection at the call site |
| Keep **instance-specific data** in the instance DB | Prevents cross-instance interference |
| Add **block comments, version info and a known-limits list** in the block properties | Users know what the type does and which version they have |
| Define **error and status outputs** in a standard way | Consistent diagnostics across the machine |
| Use **multi-instance calls** for timers, counters and sub-blocks | The type contains its own state and does not depend on external instance DBs |
| Use **optimized block access** and symbolic access | Cleaner interfaces and efficient memory |

**Example: Motor Type Interface**

```pascal
FUNCTION_BLOCK "LIB_Motor"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 1.0
VAR_INPUT
    enable      : Bool;
    startCmd    : Bool;
    stopCmd     : Bool;
    feedbackRun : Bool;
    feedbackFlt : Bool;
    ackFault    : Bool;
END_VAR
VAR_OUTPUT
    runCmd      : Bool;
    fault       : Bool;
    status      : Word;
END_VAR
VAR
    startupTimer : TON_TIME;
    faultLatch   : Bool;
END_VAR

BEGIN
    // Start-up supervision: feedback must arrive within 3 s after the start command
    #startupTimer(IN := #runCmd AND NOT #feedbackRun, PT := T#3s);

    IF #ackFault THEN
        #faultLatch := FALSE;
    END_IF;

    IF #feedbackFlt OR #startupTimer.Q THEN
        #faultLatch := TRUE;
    END_IF;

    #runCmd := #enable AND (#startCmd OR #runCmd) AND NOT #stopCmd AND NOT #faultLatch;
    #fault  := #faultLatch;
END_FUNCTION_BLOCK
```

The block interface only exchanges data through parameters, so the type is portable. The `VERSION` attribute above is the block's own version field, which is separate from the library type version.

---

### Type Instances and Updates

#### Linking Instances to Types

When a type is placed in a project by dragging it from the library, TIA Portal creates a copy of that version in the project and keeps a link. The project's **Types** folder under the PLC lists these project-local copies. Use the **Project library** view of the project or the **Used in** column to see which version is in use.

| Operation | Effect |
| --- | --- |
| **Update project types** | Replaces the version in the project with a newer version from the library |
| **Update to default version** | Uses the type's default version |
| **Compare with library** | Shows differences between the project version and the library version |
| **Break link** (where available) | Turns the instance into a normal object. It no longer receives updates. [Unverified] Behavior depends on object type and version |

**Update Behavior (typical)**

- When an FB type is updated, instance DBs are **updated** to the new interface. [Unverified] Whether existing instance data are preserved depends on the type of change, and on initial value and retain settings.
- When the **interface changes** (for example an added input), call sites in the program are updated, with the new parameter taking its default value. A **removed** or **renamed** parameter can cause call-site inconsistencies that must be corrected.
- An update can require a **recompile** and a **download with reinitialization** of affected DBs. Plan the change window accordingly.

#### Version Numbering Policy

A common policy applies semantic versioning:

| Change | Number Part | Example |
| --- | --- | --- |
| Incompatible interface change (removed or renamed parameter, changed data type) | **Major** | `1.4.2` to `2.0.0` |
| Backward-compatible new function (new optional input, new output) | **Minor** | `1.4.2` to `1.5.0` |
| Bug fix with no interface change | **Patch** | `1.4.2` to `1.4.3` |

Document each version in a changelog stored in the library comment or in an accompanying file.

**Example: Changelog Entry**

```text
LIB_Motor
2.0.0  2026-11-10  Breaking: renamed input "feedbackRun" to "runFeedback", removed "stopCmd" (replaced by "enable").
1.5.0  2026-08-02  Added output "status" word with bit definitions.
1.4.3  2026-06-18  Fixed start-up timer not resetting after acknowledgment.
```

#### Library Synchronization and Consistency

For global library updates across many projects:

1. Update the type in the global library and commit a new version.
2. In each project, run **Update project types** (or the corresponding update function for the version).
3. Compile and review the compile messages for inconsistent interfaces.
4. Test in simulation, then download.

[Unverified] Some versions offer a **Synchronize** function for project library and global library, or a library-wide **Update** wizard. Confirm availability and behavior in the documentation of the version in use.

---

### Master Copies

Master copies are used for building blocks that are not individually versioned.

| Typical Master Copy | Reason |
| --- | --- |
| Hardware stations (CPU with standard I/O layout) | Quick project start with consistent hardware settings |
| Organization blocks with standard structure | Common OB template for startup, cyclic interrupt and diagnostics |
| Tag tables and DBs with standard tags | Consistent naming |
| HMI screen templates and alarm lists | Visual consistency |
| Folder structures with groups | Standard project layout |

Master copies have **no update path**. If a master copy changes, projects that used it must be changed by hand. Place anything that needs managed updates in the **Types** section instead.

---

### Library Structure and Governance

#### Recommended Structure

```text
Company_Standard_Library
├── Types
│   ├── PLC
│   │   ├── Devices        (LIB_Motor, LIB_Valve, LIB_Pump)
│   │   ├── Control        (LIB_PID_Wrapper, LIB_Sequencer)
│   │   ├── Utilities      (LIB_ScaleAnalog, LIB_Edge, LIB_Alarm)
│   │   └── DataTypes      (UDT_MotorData, UDT_ValveData)
│   └── HMI
│       ├── Faceplates     (FP_Motor, FP_Valve)
│       └── Tag types
└── Master copies
    ├── Hardware stations
    ├── OB templates
    └── Project structures
```

#### Governance Roles

| Role | Responsibility |
| --- | --- |
| **Library owner** | Approves changes, controls version numbers, maintains the changelog |
| **Developers** | Propose and implement changes in a development copy |
| **Reviewers / testers** | Review code, run simulation tests, sign off the release |
| **Project engineers** | Use released versions only, report issues |

#### Release Process

```mermaid
flowchart TD
    A["Change request"] --> B["Implement in development copy of library"]
    B --> C["Peer review"]
    C --> D["Test in PLCSIM and on test hardware"]
    D --> E{"All tests pass?"}
    E -- "No" --> B
    E -- "Yes" --> F["Commit version and update changelog"]
    F --> G["Publish library file to the controlled location"]
    G --> H["Notify project teams"]
    H --> I["Projects update types and re-test"]
```

**Key Points**

- Keep the production library **read-only** for project engineers. Changes go through the owner.
- Never edit a type directly in a machine project to fix a bug without feeding the fix back to the library. The project then diverges from the standard.
- Test the library **in a test project** that contains calls of every type with typical and extreme parameters.

---

### Version Control

#### What Needs to Be Tracked

| Artifact | Why |
| --- | --- |
| PLC program (blocks, data types, tag tables) | Main logic |
| Hardware configuration and network settings | Behavior and compatibility |
| HMI project (screens, tags, alarms, scripts) | Operator interface |
| Libraries | Shared standards |
| Documentation and test records | Traceability |
| TIA Portal, firmware and option package versions | Reproducibility |

#### Built-in Tools

| Tool | Function |
| --- | --- |
| **Archive project** (`.zap<version>`) | Compressed archive of the whole project. Use for milestone snapshots and backups |
| **Retrieve project** | Restores a project from an archive |
| **Compare editors** (offline/offline and offline/online) | Show differences in blocks, hardware and tags. See also the [Unverified] compare of two project versions on the same PC |
| **Offline/online compare** | Compares the project with the CPU's content, useful to detect unauthorized or untracked changes |
| **Upload from device** | Retrieves the CPU's program, but without symbols and comments in some cases. [Unverified] It does not replace project archives |
| **Change log / Project history** (where available) | Shows who made changes. [Unverified] Availability depends on version and edition |
| **Project backup of the CPU** | Binary backup of the CPU state including data. Use it for restoring a specific device |

**Archive naming convention**

```text
<Machine>_<Customer>_<Version>_<YYYYMMDD>_<Initials>.zap19
Example: Line1_ACME_v2.3.0_20261110_JD.zap19
```

Add the TIA Portal version and CPU firmware version to the project documentation, because an archive made in one TIA Portal version cannot necessarily be opened in an older one.

#### The Compare Editor

The **Compare** function can compare two projects, a project and a library, or a project and a device. The results are classified:

| Status | Meaning |
| --- | --- |
| Identical | No difference |
| Different | Object exists in both, with differences in content or properties |
| Only in the left or right | Object exists in just one |
| Cannot be compared | Object type is not supported |

Use **Compare** before and after a library update, before a download to a production CPU, and when taking over a project from another engineer.

#### SCL and Text-Based Sources for Diffing

Graphical languages (LAD, FBD, GRAPH) are stored in binary or proprietary XML, which diffs poorly in a text-based version control system. Two practical approaches exist:

1. **External source export.** SCL blocks and PLC data types can be exported as external source files (`.scl`, `.udt`) and imported again. These are plain text, and can be tracked in Git. Use the **Generate source from blocks** and **Generate blocks from source** functions. [Unverified] Supported block languages and the handling of optimized access, comments and attributes differ by version.
2. **TIA Portal Openness export.** The Openness API (a .NET interface) can export objects as **SimaticML** (XML), and import them. It is the basis for automated export in build or review pipelines. It requires a license or user rights and the matching TIA Portal version. [Unverified] Export coverage differs by object type and version.

**Example: Exporting a Block with Openness (C#-style outline)**

```csharp
// Outline only. Namespaces and method signatures depend on the Openness version.
using Siemens.Engineering;
using Siemens.Engineering.HW.Features;
using Siemens.Engineering.SW.Blocks;

using (var portal = new TiaPortal(TiaPortalMode.WithoutUserInterface))
{
    var project = portal.Projects.Open(new FileInfo(@"C:\Projects\Line1\Line1.ap19"));
    var plcSoftware = FindPlcSoftware(project);           // helper: locate the PLC software object
    foreach (PlcBlock block in plcSoftware.BlockGroup.Blocks)
    {
        block.Export(new FileInfo($@"C:\Export\{block.Name}.xml"),
                     ExportOptions.WithDefaults);
    }
    project.Close();
}
```

Run an export like this in a scheduled job, commit the XML files, and use the diffs in code review. Importing the files back reconstructs the objects, but verify that formatting, comments and attributes round-trip correctly.

#### Using Git with TIA Portal

Git can manage exported text artifacts and project archives. Practical rules:

| Rule | Reason |
| --- | --- |
| Do **not** put the live project folder (the `.ap19` and its `System` and `IM` subfolders) under Git as the only working copy | The project is a set of binary files that changes in unpredictable ways, and merging is not supported |
| Store **archives** (`.zap19`) as release artifacts, with Git LFS or an artifact repository | Large binary files |
| Store **exported sources** (SCL, UDT, SimaticML) for diffing and review | Text-based diffs |
| Tag releases with the project version | Traceability |
| Keep `.gitignore` entries for temporary and user files | Reduces noise |
| Use a **branch per feature** for exported source, and merge through review | Controlled collaboration |

[Unverified] Siemens offers a **TIA Portal Version Control Interface** that integrates the engineering system with external version control systems such as Git, so that exported project data and library items can be committed directly. Availability, supported object types, license requirements and the supported TIA Portal versions depend on the release, so read the current documentation.

**Example: `.gitignore` Fragment (illustrative)**

```text
# Temporary and user-specific files
*.tmp
*.lock
**/UserFiles/
**/System/Cache/
# Binary archives are stored by LFS
*.zap19 filter=lfs diff=lfs merge=lfs -text
```

The exact folder names and which files are safe to ignore depend on the TIA Portal version. Check on a copy before applying a rule to a production repository.

#### Multiuser Engineering

**Multiuser engineering** lets several engineers work in the same project at the same time, each in a local session, with a central project on a server.

| Concept | Description |
| --- | --- |
| **Server project** | Central copy of the project on a server |
| **Local session** | Each engineer's working copy, synchronized with the server |
| **Exclusive editing** | An object edited by one user is locked for others, until the changes are updated to the server |
| **Update from server / Update to server** | Operations that fetch and publish changes |
| **Conflict handling** | The tool prevents most conflicts through object locking, and reports remaining ones |

[Unverified] Multiuser engineering needs the appropriate license and the matching TIA Portal version for every participant. Capabilities (which object types can be edited concurrently, network requirements) vary by version.

**Key Points**

- Multiuser engineering is **not** a substitute for archives or an external version history. Keep milestone archives as well.
- Define who owns which area of the program, to reduce lock contention.

---

### Branching, Merging and Variants

TIA Portal projects do not support the free text merge that source-code tools offer. Strategies that work:

| Strategy | Description |
| --- | --- |
| **Library-centric reuse** | Put variable logic into library types. Machine variants differ in a thin project layer that calls them |
| **Master-copy variants** | Keep separate master copies for hardware variants (for example drive type A or B) |
| **Parameterized blocks** | Use configuration structures (UDT) and enable flags, so one block serves multiple machine options |
| **Project comparison and manual merge** | Use the Compare editor to bring individual blocks from one project into another |
| **Exported source merge** | Merge SCL and UDT source files in Git, then re-import |
| **PLC program generation** | Generate blocks from a data model with Openness or other generator tools (for example SiVArc for HMI visualization from PLC code). [Unverified] Needs the right licenses and options |

**Example: Variant Handling with a Configuration UDT**

```pascal
TYPE "UDT_MachineCfg"
STRUCT
    hasLabeler    : Bool;
    hasCamera     : Bool;
    conveyorCount : Int;
END_STRUCT
END_TYPE
```

```pascal
// In the main sequence block
IF "MachineCfg".hasLabeler THEN
    "Labeler_DB"(enable := #lineRunning);
END_IF;
```

Both machine variants share the same program. The configuration is set by the project or the HMI recipe, and the same code path is tested for all variants.

---

### Know-How Protection and Library Distribution

| Feature | Use |
| --- | --- |
| **Know-how protection** of blocks | Hides the code of a block with a password. The interface remains visible. Useful for distributing library blocks to customers |
| **Copy protection** | Binds a block to a specific CPU serial number or to a memory card. [Unverified] Protection applies to supported block types and CPU families |
| **Library read-only mode** | Prevents accidental changes in a global library |
| **Access protection** | Restricts project and library access with user management (for example Siemens project protection options in newer versions) |

Protected blocks can limit debugging for the user. Keep the unprotected source in a secure internal repository. The password is not recoverable by the tool, so store it in a managed secret store. [Unverified] Strength of the protection depends on version, and it should not be seen as a strong security guarantee on its own.

---

### Practical Workflow Example

A team maintains a company library and builds machines from it.

1. **Library owner** creates `Company_Std_Lib` with `LIB_Motor` 1.0.0 (committed) and `LIB_Valve` 1.0.0.
2. **Project engineers** open the library read-only and drag `LIB_Motor` into the machine project. The project holds version 1.0.0 and links to it.
3. A bug appears in the start-up timer. The library owner creates `LIB_Motor` 1.0.1 in a development copy, fixes it, runs the library test project in PLCSIM, adds a changelog entry and commits.
4. The owner publishes the new library file to the controlled share and notifies the teams.
5. Each project engineer opens the updated library, runs **Update project types**, compiles, checks messages, tests in simulation, and archives the project as `Line1_v2.3.1`.
6. The archive and the exported SCL sources are committed to the repository and tagged `v2.3.1`.
7. At commissioning, the engineer runs an **offline/online compare** to confirm that the CPU matches the tagged release.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Editing instances in the project instead of the library type | Divergence from the standard, lost fixes | Edit the type in the library and update the project |
| Using global tags or absolute addresses inside library types | Types fail to compile or behave wrongly in other projects | Use interface parameters only |
| Committing a type too early | Many versions with trivial differences | Test in the testing state, then commit |
| No version policy | Unclear impact of an update | Adopt semantic versioning and a changelog |
| Interface change without a major version | Broken call sites in projects | Treat incompatible changes as major |
| Putting the live project folder into Git | Corrupted or unmergeable repository | Use archives and exported text sources |
| Different TIA Portal versions in one team | Projects cannot be opened or libraries cannot be used | Standardize the version and document it |
| Not testing the update path | Unexpected loss of instance data after download | Test the update on a copy, and review initial and retain settings |
| Library file edited by several users from a share | Overwritten or locked library | Control write access, one owner |
| No archive before major updates | No path back | Archive before every library update or upgrade |
| Forgetting HMI and library faceplates | PLC and HMI out of step | Version PLC types and HMI faceplates together |

---

### Best Practices

- Develop **reusable functions as library types** and keep project-specific logic in the project.
- Use **semantic versioning**, a changelog, and a clear rule about when to commit a version.
- Keep a **test project** for the library with a documented test checklist, and run it in PLCSIM for each release.
- Use **UDTs** for all structured data crossing block boundaries.
- Keep **read-only global libraries** for project engineers and a controlled release process.
- **Archive** the project at every milestone, and record the TIA Portal version, option packages and CPU firmware versions.
- Use **offline/online compare** before and after commissioning visits.
- Export **text-based sources** for review and diffing, where your version supports it.
- Keep **naming conventions** consistent: prefixes for library types (`LIB_`, `UDT_`, `FP_`), and clear folder structures.
- Document **dependencies**, such as which library version a project uses.
- Separate **simulation-only blocks** into their own library folder so they are not shipped to hardware by accident.
- Review **library updates** like code releases: change log, review, test, approval.

**Conclusion**

Libraries give TIA Portal projects a controlled way to reuse tested logic: versioned types for standardized functions, and master copies for templates. Version control adds traceability and recovery through project archives, compare tools, exported text sources, optional external version control integration and multiuser engineering. Combining a governed, semantically versioned library with disciplined archiving and compare practices produces consistent machines, faster projects and safer updates. Features, file formats, license requirements and integrations vary by TIA Portal version, so verify them against the documentation of the version in use.

**Hands-On Exercises**

1. Create a project library, add an FB with a start/stop function as a type, and commit it as version 1.0.0.
2. Move the type into a new global library, open it read-only in a second project, and instantiate it twice.
3. Add a new optional input to the type, create version 1.1.0, update the second project, and review how the instance DBs and call sites change.
4. Make a breaking interface change (rename a parameter) as version 2.0.0, update a project, and fix the resulting compile errors. Document the change in a changelog.
5. Export an SCL block as an external source file, commit it to a Git repository, change it, and review the diff.
6. Use the Compare editor to compare two archived versions of a project, and list the differences found.
7. Create a master copy of a standard hardware station and compare how it behaves versus a type when you later change the original.

**Related Topics**

- TIA Portal Openness and SimaticML export and import
- TIA Portal Version Control Interface and Git-based workflows
- Multiuser engineering setup and server administration
- Block know-how protection and project access protection
- Programming style guides and naming conventions for PLC code
- Automated testing and continuous integration for PLC projects
- HMI faceplate libraries and Unified HMI library types
- Project archiving, restore and upgrade across TIA Portal versions
- SiVArc and generation of visualization from PLC code
- Change management and audit trails in regulated environments