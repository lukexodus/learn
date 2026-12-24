## Distributions, Release Cadence, and Long Term Support


### Overview

ROS 2 is not shipped as one continuously versioned product. It is shipped as named **distributions**: curated, versioned snapshots of the core packages, the middleware integration, and the ecosystem packages, all tested together against a fixed set of target platforms. Each distribution has a release date, a support window, and an end-of-life (EOL) date. Every distribution is also tied to specific operating-system releases, so the choice of ROS 2 distribution is partly a choice of operating system, compiler, Python, and dependency versions.

For robotics and automation teams, this matters as a lifecycle concern. A fleet deployed on a distribution that reaches EOL stops receiving updated packages. A fleet that chases every release pays migration cost every year. The distribution model, the annual cadence, and the LTS designation give a predictable basis for planning both.

**Key Points**

- A new ROS 2 distribution is released every year on May 23rd; releases in even-numbered years are LTS (supported for five years), and releases in odd-numbered years are normal releases (supported for roughly one and a half years). [endoflife](https://endoflife.date/ros-2)
- Each distribution is supported on exactly one Ubuntu LTS release, and distributions never add support for a new Ubuntu release after their own release date. [endoflife](https://endoflife.date/ros-2)
- As of October 2026, the supported distributions are **Humble Hawksbill**, **Jazzy Jalisco**, **Kilted Kaiju**, and **Lyrical Luth**. Kilted reaches EOL on December 31, 2026, which is about three months away.
- **Rolling Ridley** is a continuously updated development distribution, not a stable release, and should not be the base of a deployed product.
- The platform tier of your operating system decides how you install: Tier 1 and Tier 2 platforms get binary packages, Tier 3 platforms generally require a source build.
- Specific dates, tiers, and defaults in this reference reflect the official documentation as of October 2026. Verify them against the current documentation before committing to a long-lived deployment.

---

### Terminology

| Term | Meaning |
| --- | --- |
| **Distribution (distro)** | A named, versioned collection of ROS 2 packages released together, for example `jazzy` |
| **Codename** | The lowercase identifier used in commands and paths (`humble`, `jazzy`, `lyrical`), also exported as the `ROS_DISTRO` environment variable |
| **LTS (Long Term Support)** | A distribution supported for five years instead of roughly one and a half |
| **EOL (End of Life)** | The date after which the distribution receives no further official updates |
| **Rolling** | The continuously updated development distribution that feeds future stable releases |
| **Sync** | A periodic promotion of newly released package versions from the testing repository to the main package repositories |
| **Patch release** | A periodic update of binary archives for an already released distribution |
| **ROS Boss** | The person who shepherds a distribution through development, release, maintenance, and EOL |
| **Target platform** | An operating system and architecture combination the distribution is built and tested on |
| **Platform tier** | The level of support a platform receives (Tier 1, 2, or 3) |
| **Buildfarm** | The shared infrastructure that builds, tests, and packages ROS 2 distributions |
| **REP** | ROS Enhancement Proposal, the design-document mechanism. Relevant ones: REP 2000 (releases and target platforms), REP 2001 (package variants), REP 2002 (Rolling) |

---

### Release Cadence

#### The Rules

The release policy can be stated as a small set of rules:

The policy says releases happen yearly on May 23rd, even-numbered years produce LTS releases with five years of support, odd-numbered years produce normal releases with about 1.5 years of support, and a release drops support for any Ubuntu release that reaches EOL even while the ROS release itself is still supported. Two additional pairing rules follow from the one-Ubuntu-per-distribution principle: odd-year releases share an Ubuntu release with the LTS of the previous year, and an LTS release does not share an Ubuntu release with any earlier distribution. [endoflife](https://endoflife.date/ros-2)

The May 23rd date is tied to World Turtle Day, and distribution names follow an alphabetical sequence. This is why, for example, the distribution after Lyrical is named with the letter M.

The cadence is designed to line up with Ubuntu's own schedule: Ubuntu publishes an LTS every two years (in April of even years), and ROS 2 publishes its LTS about a month later.

#### Support Window Arithmetic

For a distribution released at time $R$:

$$EOL_{LTS} \approx R + 5\ \text{years}$$



$$EOL_{non\text{-}LTS} \approx R + 1.5\ \text{years}$$

In practice, the non-LTS window ends late in the calendar year rather than exactly 18 months after release. Kilted Kaiju was released 2025-05-23 and ends 2026-12-31, roughly 19 months. Because LTS releases are two years apart and each is supported for five years, the overlap after a new LTS ships is:

$$T_{overlap} = T_{support} - T_{interval} = 5 - 2 = 3\ \text{years}$$



$$N_{LTS,max} = \left\lceil \frac{T_{support}}{T_{interval}} \right\rceil = \left\lceil \frac{5}{2} \right\rceil = 3$$

This is why three LTS releases (Humble, Jazzy, Lyrical) are supported concurrently in October 2026, and why a team on an LTS has about three years to migrate after the next LTS appears.

**Example**

The following script encodes the published release and EOL dates and reports support status for a given day. "Month-only" EOL dates from the documentation are modeled as the last day of that month, which is an assumption [Inference].

```python
from datetime import date

# (name, released, eol, lts, ubuntu). Month-only EOL dates use the last day of the month.
DISTROS = [
    ("Humble Hawksbill", date(2022, 5, 23), date(2027, 5, 31), True,  "22.04"),
    ("Iron Irwini",      date(2023, 5, 23), date(2024, 12, 4), False, "22.04"),
    ("Jazzy Jalisco",    date(2024, 5, 23), date(2029, 5, 31), True,  "24.04"),
    ("Kilted Kaiju",     date(2025, 5, 23), date(2026, 12, 31), False, "24.04"),
    ("Lyrical Luth",     date(2026, 5, 22), date(2031, 5, 31), True,  "26.04"),
]


def status(today, released, eol):
    if today < released:
        return "not released"
    if today > eol:
        return f"EOL ({(today - eol).days} days ago)"
    return f"supported ({(eol - today).days} days left)"


def report(today):
    print(f"As of {today.isoformat()}")
    for name, rel, eol, lts, ubuntu in DISTROS:
        kind = "LTS    " if lts else "non-LTS"
        print(f"{name:17s} {kind} Ubuntu {ubuntu}  EOL {eol}  {status(today, rel, eol)}")


report(date(2026, 10, 1))
```

**Output**

```text
As of 2026-10-01
Humble Hawksbill  LTS     Ubuntu 22.04  EOL 2027-05-31  supported (242 days left)
Iron Irwini       non-LTS Ubuntu 22.04  EOL 2024-12-04  EOL (666 days ago)
Jazzy Jalisco     LTS     Ubuntu 24.04  EOL 2029-05-31  supported (973 days left)
Kilted Kaiju      non-LTS Ubuntu 24.04  EOL 2026-12-31  supported (91 days left)
Lyrical Luth      LTS     Ubuntu 26.04  EOL 2031-05-31  supported (1703 days left)
```

**Conclusion:** the pattern is fully deterministic, so support dates for future distributions can be computed in advance and placed in a product roadmap.

---

### Distribution Catalog

#### Currently Supported and Planned

The documentation lists Lyrical Luth (released May 22, 2026, EOL May 2029... see table) with its companions Jazzy Jalisco and Humble Hawksbill, and lists the next distribution, Makoa Mata-mata, as planned for May 2027 with an EOL of December 2028. The Kilted Kaiju dates come from the EOL tracking page, which shows Lyrical Luth ending May 31, 2031 and Kilted Kaiju ending December 31, 2026. [github](https://github.com/ros2/ros2_documentation/blob/jazzy/source/Releases.rst)[endoflife](https://endoflife.date/ros-2)

| Distribution | Type | Released | EOL | Target Ubuntu | Status (Oct 2026) |
| --- | --- | --- | --- | --- | --- |
| **Lyrical Luth** (`lyrical`) | LTS | 2026-05-22 | May 2031 | 26.04 (Resolute) | Current, recommended for new work |
| **Kilted Kaiju** (`kilted`) | Non-LTS | 2025-05-23 | 2026-12-31 | 24.04 (Noble) | Supported, ending soon |
| **Jazzy Jalisco** (`jazzy`) | LTS | 2024-05-23 | May 2029 | 24.04 (Noble) | Supported |
| **Humble Hawksbill** (`humble`) | LTS | 2022-05-23 | May 2027 | 22.04 (Jammy) | Supported, migration planning due |
| **Makoa Mata-mata** (`makoa`) | Non-LTS (planned) | May 2027 (planned) | Dec 2028 (planned) | To be decided in REP 2000 | In planning |

The Lyrical row's target Ubuntu is confirmed by the release announcement and the platform documentation. The Humble and Jazzy Ubuntu targets (22.04 and 24.04) and Kilted's (24.04) are consistent with the pairing rules above and with the platform documentation.

#### Historical Distributions

The first twelve ROS 2 distributions, in order, are: Ardent Apalone, Bouncy Bolson, Crystal Clemmys, Dashing Diademata, Eloquent Elusor, Foxy Fitzroy, Galactic Geochelone, Humble Hawksbill, Iron Irwini, Jazzy Jalisco, Kilted Kaiju, and Lyrical Luth. The documentation confirms Lyrical Luth as the twelfth release of ROS 2. [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)

| Distribution | Approx. release | Approx. EOL | LTS | Notes |
| --- | --- | --- | --- | --- |
| Ardent Apalone | Dec 2017 | Dec 2018 | No | First public release [Unverified exact dates] |
| Bouncy Bolson | Jul 2018 | Jul 2019 | No | [Unverified exact dates] |
| Crystal Clemmys | Dec 2018 | Dec 2019 | No | [Unverified exact dates] |
| Dashing Diademata | May 2019 | May 2021 | Yes | First LTS [Unverified exact dates] |
| Eloquent Elusor | Nov 2019 | Nov 2020 | No | EOL confirmed as 2020-11-30 by the EOL tracker |
| Foxy Fitzroy | Jun 2020 | mid 2023 | Yes | The Galactic-era documentation lists May 2023, while the EOL tracker suggests June 2023 [Unverified exact day] |
| Galactic Geochelone | May 2021 | Nov 2022 | No | EOL per the Galactic-era documentation |
| Iron Irwini | May 2023 | 2024-12-04 | No | EOL per the documentation |

Older documentation notes that Galactic Geochelone was released May 23rd, 2021 and ended in November 2022, and that a new distribution is expected once per year on May 23rd. The early distributions predate the current annual pattern and the even-year LTS rule, so their windows differ from what the current policy would produce [Inference]. [github](https://daobook.github.io/ros2-docs/galactic/Releases.html)

ROS 1 is a separate line: its last LTS distribution, Noetic, reached end of life in May 2025. Teams maintaining mixed ROS 1 and ROS 2 systems should treat ROS 2 as the only supported line going forward.

---

### Timeline Diagrams

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img">
<title>ROS 2 Support Windows 2022 to 2031 (svg_diagram)</title>
<rect x="0" y="0" width="760" height="350" fill="#ffffff" stroke="#999999" />
<text x="380" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">ROS 2 Support Windows 2022 to 2031 (svg_diagram)</text>
<line x1="120" y1="52" x2="740" y2="52" stroke="#555555" />
<line x1="120" y1="47" x2="120" y2="57" stroke="#555555" />
<text x="120" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2022</text>
<line x1="182" y1="47" x2="182" y2="57" stroke="#555555" />
<text x="182" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2023</text>
<line x1="244" y1="47" x2="244" y2="57" stroke="#555555" />
<text x="244" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2024</text>
<line x1="306" y1="47" x2="306" y2="57" stroke="#555555" />
<text x="306" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2025</text>
<line x1="368" y1="47" x2="368" y2="57" stroke="#555555" />
<text x="368" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2026</text>
<line x1="430" y1="47" x2="430" y2="57" stroke="#555555" />
<text x="430" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2027</text>
<line x1="492" y1="47" x2="492" y2="57" stroke="#555555" />
<text x="492" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2028</text>
<line x1="554" y1="47" x2="554" y2="57" stroke="#555555" />
<text x="554" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2029</text>
<line x1="616" y1="47" x2="616" y2="57" stroke="#555555" />
<text x="616" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2030</text>
<line x1="678" y1="47" x2="678" y2="57" stroke="#555555" />
<text x="678" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2031</text>
<line x1="740" y1="47" x2="740" y2="57" stroke="#555555" />
<text x="740" y="42" font-family="sans-serif" font-size="11" text-anchor="middle">2032</text>
<text x="10" y="88" font-family="sans-serif" font-size="12">Humble (LTS)</text>
<rect x="144" y="72" width="311" height="26" rx="4" fill="#e8f0fe" stroke="#3367d6" />
<text x="300" y="89" font-family="sans-serif" font-size="11" text-anchor="middle">LTS, Ubuntu 22.04, to May 2027</text>
<text x="10" y="128" font-family="sans-serif" font-size="12">Iron</text>
<rect x="206" y="112" width="95" height="26" rx="4" fill="#f1f3f4" stroke="#5f6368" />
<text x="254" y="129" font-family="sans-serif" font-size="11" text-anchor="middle">EOL Dec 2024</text>
<text x="10" y="168" font-family="sans-serif" font-size="12">Jazzy (LTS)</text>
<rect x="268" y="152" width="311" height="26" rx="4" fill="#e6f4ea" stroke="#188038" />
<text x="424" y="169" font-family="sans-serif" font-size="11" text-anchor="middle">LTS, Ubuntu 24.04, to May 2029</text>
<text x="10" y="208" font-family="sans-serif" font-size="12">Kilted</text>
<rect x="330" y="192" width="99" height="26" rx="4" fill="#fef7e0" stroke="#f9ab00" />
<text x="380" y="209" font-family="sans-serif" font-size="11" text-anchor="middle">to Dec 2026</text>
<text x="10" y="248" font-family="sans-serif" font-size="12">Lyrical (LTS)</text>
<rect x="392" y="232" width="311" height="26" rx="4" fill="#fce8e6" stroke="#d93025" />
<text x="548" y="249" font-family="sans-serif" font-size="11" text-anchor="middle">LTS, Ubuntu 26.04, to May 2031</text>
<text x="10" y="288" font-family="sans-serif" font-size="12">Makoa (planned)</text>
<rect x="454" y="272" width="99" height="26" rx="4" fill="#ffffff" stroke="#5f6368" stroke-dasharray="5,4" />
<text x="504" y="289" font-family="sans-serif" font-size="11" text-anchor="middle">to Dec 2028</text>
<line x1="414" y1="60" x2="414" y2="306" stroke="#d93025" stroke-width="2" stroke-dasharray="4,3" />
<text x="414" y="322" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#d93025">Oct 2026</text>
<text x="380" y="340" font-family="sans-serif" font-size="11" text-anchor="middle">Solid bars: released distributions. Dashed bar: planned. Bars start at each May release.</text>
</svg>

```mermaid
gantt
    title ROS 2 support windows
    dateFormat YYYY-MM
    axisFormat %Y
    section LTS
    Humble Hawksbill :2022-05, 2027-05
    Jazzy Jalisco :2024-05, 2029-05
    Lyrical Luth :2026-05, 2031-05
    section Non-LTS
    Iron Irwini :2023-05, 2024-12
    Kilted Kaiju :2025-05, 2026-12
    Makoa planned :2027-05, 2028-12
```

---

### Long Term Support

#### What LTS Means

An LTS distribution is supported for five years instead of roughly eighteen months. It exists for products that cannot follow an annual upgrade cycle: fielded robots, certified systems, and long-lived customer deployments. LTS status is predictable from the release year alone: even years produce LTS releases.

| Property | LTS (2022, 2024, 2026) | Non-LTS (2023, 2025, 2027) |
| --- | --- | --- |
| Support window | Five years | About 1.5 years |
| Intended audience | Products, fleets, long-running deployments | Early adopters, feature previews, maintainers tracking new features |
| Ubuntu pairing | Newest Ubuntu LTS at release time, not shared with earlier distributions | Shares the Ubuntu release of the previous year's LTS |
| Migration pressure | Low, one big upgrade every few years | High, upgrade within about a year and a half |
| Access to new features | Delayed until the next LTS | Earlier |

#### What "Supported" Does and Does Not Promise

Within a support window, a released distribution is maintained by the ROS community under a stability policy. By policy, released packages receive bug fixes and security-relevant fixes rather than API- or ABI-breaking changes, and updates reach users through periodic syncs and patch releases [standard ROS 2 policy; confirm exact wording in the release documentation].

What support does not include:

- **Commercial guarantees.** ROS 2 support is community- and maintainer-driven. Companies that need service-level guarantees typically buy them from a vendor (for example, extended security maintenance services offered by third parties) [Unverified for any specific offering].
- **Support for individual packages beyond their maintainers' attention.** A distribution is supported as a whole, but a particular third-party package may lag or stop receiving fixes.
- **Protection against platform EOL.** A distribution outlives some of its own platforms. See the Platform EOL Policy section.

#### After EOL

The platform EOL policy states that existing packages remain available and functional after a platform's end of life, but they will no longer be updated, and the build farm jobs for that platform are removed. The same practical reality applies to a distribution reaching EOL: the software keeps running, but no new fixes arrive, and dependencies on an aging operating system accumulate unpatched security exposure. [ros](https://docs.ros.org/en/humble/The-ROS2-Project/Platform-EOL-Policy.html)

---

### Platforms and Platform Tiers

#### Tier Model

| Tier | Typical meaning |
| --- | --- |
| **Tier 1** | Primary target. Fully tested in CI, binary packages available, issues prioritized |
| **Tier 2** | Supported with binary packages or archives, with less test coverage than Tier 1 |
| **Tier 3** | Best effort. Community-maintained, typically requires building from source |

These definitions are summarized from the platform-tier concept in the documentation and are simplified. Consult REP 2000 and the platform support page for the authoritative wording. One consequence stated explicitly in the documentation is that a middleware implementation's support level is capped by the platform tier, so a Tier 1 middleware on a Tier 2 platform receives only Tier 2 support.

#### Lyrical Luth Platform Support

The Lyrical Luth announcement lists Ubuntu 26.04 (amd64 and arm64) and Windows 11 with Visual Studio 2022 (amd64) as Tier 1, RHEL 10 (amd64) as Tier 2, and Ubuntu Noble 24.04, macOS, Debian Trixie, and OpenEmbedded as Tier 3. [openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-released/55021)

| Platform | Tier | Notes |
| --- | --- | --- |
| Ubuntu 26.04 (Resolute), amd64 and arm64 | 1 | Debian packages and archives |
| Windows 11, VS 2022, amd64 | 1 | Archive of pre-built packages |
| RHEL 10, amd64 | 2 | RPM packages and archives |
| Ubuntu 24.04 (Noble) | 3 | Source build. Shorter support than the distribution itself |
| Debian Trixie | 3 | Source build |
| macOS | 3 | Source build |
| OpenEmbedded / Yocto | 3 | Source build through the meta-ros layers |

The platform page notes that Ubuntu Noble support ends 2029-06-01, Debian Trixie support ends 2028-08-09, and that installing on any Tier 3 platform means building from source. The documentation flags these platforms as early EOL relative to the distribution's own 2031 end date, which means a Lyrical deployment on those platforms will outlive its platform support. [ros](https://docs.ros.org/en/kilted/Releases/lyrical/supported-platforms.html)

The distribution also has a default middleware. The documentation states that the default middleware in Lyrical Luth is `rmw_fastrtps_cpp`. Defaults can change between distributions, so pin the RMW explicitly for production. [ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)

#### Ubuntu Pairing Map

```mermaid
flowchart LR
    U2204[Ubuntu 22.04] --> H[Humble LTS, 2022]
    U2204 --> I[Iron, 2023, non-LTS, shares 22.04]
    U2404[Ubuntu 24.04] --> J[Jazzy LTS, 2024]
    U2404 --> K[Kilted, 2025, non-LTS, shares 24.04]
    U2604[Ubuntu 26.04] --> L[Lyrical LTS, 2026]
    U2604 --> M[Makoa, 2027, planned, expected to share 26.04]
```

The Makoa pairing follows from the published pairing rule (odd-year releases share the previous LTS's Ubuntu) and has not yet been finalized in REP 2000 [Inference].

#### The Platform EOL Policy

Under the policy, a ROS distribution does not keep supporting an end-of-life platform even if the distribution itself is still active, and maintainers are expected to announce a platform EOL at least two syncs (about 60 to 90 days) ahead so package maintainers can react. From the stated 60 to 90 days for two syncs, sync cadence is roughly one every 30 to 45 days [Inference]. [ros](https://docs.ros.org/en/humble/The-ROS2-Project/Platform-EOL-Policy.html)

A concrete effect: later patch releases of Humble and Jazzy omit Windows binaries, because the Windows 10 version those distributions targeted is itself past end of life. Long-lived LTS deployments should therefore check the EOL dates of their operating system, not just of ROS 2. [github](https://github.com/ros2/ros2/releases)

---

### Release Lifecycle

#### Stages

Each distribution goes through a development process of more than a year, starting before the previous distribution ships, including choosing a name, setting the timeline in REP 2000, adding platform support to the build farm, branching from Rolling, announcing and running a beta, and final release preparations. [ros](https://docs.ros.org/en/iron/Releases/Release-Process.html)

```mermaid
flowchart TD
    A[Name chosen, ROS Boss assigned] --> B[REP 2000 updated: timeline and target platforms]
    B --> C[Build farm moves Rolling to new target platforms]
    C --> D[Alpha and RMW freeze, API freeze for ROS Base]
    D --> E[Branch from Rolling, packages shift to new distro prefix]
    E --> F[Beta: Desktop packages updated, community testing]
    F --> G[Release Candidate: freeze, candidate packages built]
    G --> H[Release announcement]
    H --> I[Syncs and patch releases during support window]
    I --> J[Platform EOLs handled per platform EOL policy]
    J --> K[Distribution EOL]
```

#### Example Timelines

| Milestone | Jazzy Jalisco (2024) | Lyrical Luth (2026) |
| --- | --- | --- |
| Platform decisions recorded (REP 2000) | Nov 2023 | Earlier than alpha [Unverified exact date] |
| Alpha and RMW freeze, branch from Rolling | Apr 8, 2024 | Apr 13, 2026 (delayed from Apr 6) |
| Beta | Apr 29, 2024 | Apr 27, 2026 |
| Release candidate | May 13, 2024 | May 11, 2026 |
| Release | May 23, 2024 | May 22, 2026 |

The Jazzy plan shows platform decisions in November 2023, the alpha and RMW freeze on April 8, 2024, beta on April 29, and the release candidate on May 13. The Lyrical plan shows alpha plus RMW freeze on April 13, 2026 (delayed from April 6), beta on April 27, and a release candidate on May 11. The slip in the Lyrical alpha shows the schedule is a target rather than a guarantee. The release date itself stayed on the annual slot. [github](https://github.com/ros2/ros2_documentation/blob/humble/source/Releases/Release-Jazzy-Jalisco.rst)[ros](https://docs.ros.org/en/lyrical/Releases/Release-Lyrical-Luth.html)

**Conclusion:** the two-to-three-month window from branch to release is when packages are API-frozen and third-party maintainers are expected to test their releases against the beta.

---

### Rolling Ridley

Rolling Ridley is the rolling development distribution, described in REP 2002, introduced in June 2020, and it serves as a staging area for future stable distributions. It differs from stable distributions in these ways: [github](https://github.com/ros2/ros2_documentation/blob/rolling/source/Releases.rst)

| Property | Stable distribution | Rolling |
| --- | --- | --- |
| Updates | Bug fixes within a support window | Continuous, including breaking changes |
| EOL | Fixed date | None (follows the newest Ubuntu and the development branch) |
| Intended use | Products and deployments | Core development, maintainers preparing packages for the next release |
| Stability promise | API and ABI stable after release | None |

The documentation's own guidance is that most users should use the latest stable distribution. Teams that maintain ROS 2 packages should run CI against Rolling, so their packages are ready before the next release branches.

---

### What Changes Between Distributions

Each distribution is a chance to make breaking changes. The typical categories are:

| Category | Examples |
| --- | --- |
| **Language and toolchain** | New C++ or Python baseline, new compiler requirements |
| **Middleware** | Default RMW change, new QoS features, RMW API changes |
| **Client library APIs** | New executors, async support, deprecations |
| **Interfaces** | Message and type-support generation changes |
| **Simulator pairing** | Gazebo version shipped with the distribution |
| **Packages** | New and removed packages in the desktop and base variants |

#### Lyrical Luth Highlights

Open Robotics highlighted C++20 support, new ROS IDL buffers for vendor-neutral GPU transport, AsyncIO support in rclpy with await semantics, and a new executor that substantially reduces CPU usage. A Gazebo announcement also noted that Gazebo Jetty is available for Lyrical through the `ros-lyrical-ros-gz` package. [x](https://x.com/OpenRoboticsOrg/status/2057860853626437719)[openrobotics](https://discourse.openrobotics.org/t/ros-2-lyrical-luth-released/55021)

The simulator pairing follows a pattern of one Gazebo release per distribution. The table below combines the confirmed Lyrical and Jetty pairing with an informal community summary of earlier pairings [Unverified for earlier rows; confirm against each distribution's documentation].

| Distribution | Commonly paired Gazebo |
| --- | --- |
| Humble | Fortress (Gazebo Classic also widely used) |
| Jazzy | Harmonic |
| Kilted | Ionic |
| Lyrical | Jetty (confirmed) |

#### The Deprecation Cycle

The documentation for Lyrical includes a deprecation notice: passing Python set objects into array or sequence message fields is deprecated, and it is scheduled to be removed in ROS M. This illustrates the typical pattern: a behavior is deprecated in one distribution and removed a later one. Code that compiles with warnings in Lyrical is a migration risk for Makoa. [ros](https://docs.ros.org/en/rolling/Releases/Release-Lyrical-Luth.html)

---

### Choosing a Distribution

#### Decision Questions and Recommendations

| Question | Recommendation |
| --- | --- |
| Starting a new product or fleet? | Use the latest LTS (Lyrical Luth) on its Tier 1 platform for the longest runway |
| Already on Humble? | Plan a migration to Jazzy or Lyrical before May 2027. Jazzy is the lower-risk step if your OS is Ubuntu 24.04, while Lyrical gives the longest support |
| Already on Jazzy? | No urgency. Plan the move to Lyrical within the three-year overlap, driven by feature needs and OS EOL |
| Already on Kilted? | Migrate before December 31, 2026. Lyrical is the natural target |
| Need a feature from a non-LTS release? | Accept a short support window and plan the next LTS migration from day one |
| Need Windows 11? | Lyrical supports Windows 11 at Tier 1 |
| Need macOS, Debian, or an embedded Linux build system? | Plan for source builds (Tier 3) and budget the maintenance effort |
| Developing a package for the community? | Test against all supported stable distributions plus Rolling |

```mermaid
flowchart TD
    S[Choose a ROS 2 distribution] --> Q1{Production or long-lived deployment?}
    Q1 -- No, experimenting --> Q2{Need newest features?}
    Q2 -- Yes --> LY[Lyrical, or Rolling for package development]
    Q2 -- No --> LY
    Q1 -- Yes --> Q3{Can the OS be Ubuntu 26.04 or Windows 11?}
    Q3 -- Yes --> LYL[Lyrical LTS, Tier 1, supported to 2031]
    Q3 -- No --> Q4{Locked to Ubuntu 24.04?}
    Q4 -- Yes --> JZ[Jazzy LTS, supported to 2029]
    Q4 -- No --> Q5{Locked to Ubuntu 22.04?}
    Q5 -- Yes --> HB[Humble LTS, ends May 2027: plan migration now]
    Q5 -- No --> T3[Tier 3 platform: source build, budget maintenance]
```

#### Risk Factors That Outrun the Calendar

- **Hardware vendor support.** Drivers, SDKs, and GPU stacks often lag new distributions by months. Check vendor compatibility before migrating.
- **Third-party package availability.** A package may release for a new distribution well after its announcement.
- **Certification.** Re-certifying a safety-relevant system on a new distribution can dominate the migration cost.
- **Operating system EOL.** The OS may lose support before the ROS distribution does (see Noble and Debian Trixie above).

---

### Migration Planning

A migration is a project with its own schedule. A workable budget model subtracts validation time from the remaining support window:

$$T_{available} = EOL - t_{now} - T_{validation}$$

**Example**

For a Humble fleet on 2026-10-01 with EOL 2027-05-31 (242 days, from the script above), and a required validation period of 120 days, $T_{available} = 242 - 120 = 122$ days remain to finish porting and integration before validation must start. That is a short window, which is why Humble users benefit from starting the work now.

#### Migration Checklist

1. **Inventory dependencies.** List every ROS package and system dependency, with its source (apt, source workspace, vendor).
2. **Check release status.** Confirm each dependency has a release for the target distribution.
3. **Read the release notes** of every distribution between your current one and the target, including deprecations that became removals.
4. **Build in CI** against the target distribution and treat deprecation warnings as errors where feasible.
5. **Re-test interfaces and QoS behavior.** Middleware and default changes surface as data that "stops flowing" or timing changes.
6. **Re-validate on hardware**, including sensors, drivers, and the real-time path.
7. **Roll out gradually,** keeping the previous distribution available for rollback until the new one has run under production load.
8. **Update documentation and runbooks** for operations teams.

---

### Working with Multiple Distributions

#### Identifying the Active Distribution

```bash
# The distribution exported by the setup script
printenv ROS_DISTRO

# Environment and network sanity report
ros2 doctor --report

# Check that a package is available for a distribution (Ubuntu, after adding the ROS apt source)
apt-cache policy ros-lyrical-desktop
apt-cache policy ros-jazzy-desktop
```

Package names follow the pattern `ros-<distro>-<package>`. The `ROS_DISTRO` variable is set when a distribution's `setup.bash` is sourced, and workspaces built on top (overlays) should be built with the same distribution as their base (underlay).

#### Gating Code on the Distribution

Prefer **feature detection** (checking that an API exists) to version comparisons, because it survives backports. When a distribution check is unavoidable, use an ordered list instead of string comparison. The helper below treats Rolling as newest.

```python
import os

# Stable distributions in release order (oldest to newest). "rolling" is treated as newest.
RELEASE_ORDER = ["humble", "iron", "jazzy", "kilted", "lyrical"]


def current_distro() -> str:
    return os.environ.get("ROS_DISTRO", "").lower()


def at_least(target: str, distro: str | None = None) -> bool:
    """True if the active distribution is the same as or newer than `target`."""
    distro = distro or current_distro()
    if distro == "rolling":
        return True
    if distro not in RELEASE_ORDER or target not in RELEASE_ORDER:
        raise ValueError(f"unknown distribution: {distro!r} or {target!r}")
    return RELEASE_ORDER.index(distro) >= RELEASE_ORDER.index(target)


if __name__ == "__main__":
    print("active:", current_distro() or "<unset>")
    for t in ("iron", "kilted", "lyrical"):
        print(f"at_least({t!r}) ->", at_least(t))
```

**Output** (run with `ROS_DISTRO=jazzy`)

```text
active: jazzy
at_least('iron') -> True
at_least('kilted') -> False
at_least('lyrical') -> False
```

Add new codenames to `RELEASE_ORDER` as they appear, and keep the function's failure on unknown names so an unrecognized distribution is noticed, not silently treated as old or new.

#### Testing Against Several Distributions in CI

A matrix job builds and tests a package against every supported distribution. The container tags below follow the common `ros:<distro>` naming from the official Docker images. Confirm that a tag exists for each distribution, especially recent ones, before relying on it [Unverified for the `lyrical` tag].

```yaml
# .github/workflows/ci.yml
name: ci
on: [push, pull_request]

jobs:
  build-test:
    runs-on: ubuntu-latest
    strategy:
      fail-fast: false
      matrix:
        distro: [humble, jazzy, kilted, lyrical]
    container:
      image: ros:${{ matrix.distro }}
    steps:
      - uses: actions/checkout@v4
        with:
          path: ws/src/my_package
      - name: Install dependencies
        working-directory: ws
        run: |
          apt-get update
          rosdep update
          rosdep install --from-paths src --ignore-src -r -y
      - name: Build
        working-directory: ws
        shell: bash
        run: |
          source /opt/ros/${{ matrix.distro }}/setup.bash
          colcon build --event-handlers console_cohesion+
      - name: Test
        working-directory: ws
        shell: bash
        run: |
          source /opt/ros/${{ matrix.distro }}/setup.bash
          colcon test --event-handlers console_cohesion+
          colcon test-result --verbose
```

A Jazzy container runs on any host that runs containers. The operating system inside the container must still match the distribution's target platform, which is why official images are the safest base. Consider adding a non-blocking Rolling job to get early warning of upcoming breakage.

#### Release Branches for Package Maintainers

| Practice | Reason |
| --- | --- |
| Keep one branch per supported distribution when the APIs diverge, or a single branch with distribution gating when differences are small | Releases are built per distribution, so the source must be able to express per-distribution differences |
| Only backport bug fixes to older branches | Matches the stability expectations of users on older distributions |
| Drop a distribution from CI when it reaches EOL | Saves CI time and reduces confusing failures |
| Follow the release process of the build farm (release repositories and tooling) for new versions | Packages appear in the binary repositories through the build farm |

---

### Reproducibility and Supply Chain

- **Pin the distribution and the operating system** in your documentation, images, and provisioning scripts.
- **Use containers or image-based deployments** so a robot's software state is reproducible and an upgrade is a controlled swap.
- **Record package versions.** Because syncs and patch releases update packages over time, two robots built on different dates from the same distribution may differ. Capture a lock of installed versions (for example, apt package versions) for each release of your product.
- **Mirror the packages you depend on** if the deployment must be rebuilt years later. Upstream repositories stop updating after EOL, and old package versions are not guaranteed to stay downloadable forever [Inference].
- **Plan security patching.** An LTS window of five years still requires a process to ingest the updates that do arrive, including operating-system security updates.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Choosing a non-LTS distribution for a long-lived product | Forced migration within about a year and a half | Use an LTS unless a specific feature justifies the risk |
| Assuming LTS means unlimited platform support | The operating system loses support before the distribution does | Track the OS EOL date alongside the ROS EOL date |
| Running a Tier 3 platform without budgeting source builds | Unexpected maintenance burden | Prefer Tier 1 platforms for production |
| Basing a product on Rolling | Breaking changes arrive without notice | Use stable distributions, use Rolling only for development and CI |
| Starting migration at the EOL date | No time for validation or certification | Begin at least one validation period plus porting time before EOL |
| Mixing packages built for different distributions | Link errors and undefined behavior | Keep one distribution per workspace stack, rebuild overlays after upgrading the underlay |
| Forgetting that defaults change (for example, the default RMW) | Different timing and discovery behavior after upgrade | Set the RMW, QoS, and discovery configuration explicitly |
| Ignoring deprecation warnings | Removal breaks the next upgrade | Treat warnings as migration tasks, compile with warnings visible in CI |
| Relying on dates recalled from memory | Stale planning data | Check the official distribution list and REP 2000 before each planning cycle |
| Assuming a package exists for a new distribution on release day | Blocked migration | Check dependency availability during the beta period |
| Not testing on the target hardware | Driver and real-time behavior regressions | Validate on hardware in the same way as in production |

---

**Conclusion**

ROS 2 distributions give robotics teams a predictable lifecycle: a release every May 23rd, an LTS every even year with five years of support, and a pairing of each distribution with a single Ubuntu LTS. In October 2026 that means Lyrical Luth is the current LTS, Jazzy Jalisco and Humble Hawksbill remain supported LTS releases (Humble ends May 2027), and Kilted Kaiju ends on December 31, 2026. Good practice follows from the structure: choose an LTS for products, track platform EOL dates and platform tiers alongside the distribution's own dates, pin the distribution and RMW explicitly, test in CI against every supported distribution plus Rolling, and schedule migrations backwards from the EOL date with a validation buffer. The specific dates and tiers in this reference reflect the official documentation as of October 2026 and should be rechecked before each planning cycle.

**Related Topics**

- REP 2000, REP 2001, and REP 2002: releases, variants, and Rolling
- Platform support tiers and the platform EOL policy
- The ROS build farm, bloom, and releasing packages
- Docker images and image-based deployment for ROS 2 fleets
- Migrating between distributions: API deprecations and breaking changes
- Choosing and pinning an RMW implementation per distribution
- ROS 2 workspaces: underlay, overlay, and `colcon` builds
- Gazebo and simulator pairing across distributions
- Commercial and extended security maintenance options for ROS 2
- Functional safety and certification considerations across distribution upgrades