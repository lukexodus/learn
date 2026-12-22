## API Documentation Tools (Doxygen, Sphinx, MkDocs, rosdoc2)


### Definition and Scope

**API documentation tools** turn structured comments, type information, and interface definitions in source code into browsable reference documentation. They sit between the code and the reader, so the reference is generated from the code and stays synchronized with it.

Four tools dominate robotics software, and they overlap in some responsibilities but not others:

- **Doxygen** extracts documentation from C, C++ and several other languages. It emits HTML, XML, LaTeX, man pages, and cross-reference data such as tag files.
- **Sphinx** is a documentation generator built on reStructuredText or MyST Markdown. It has built-in domains for Python and C++, an `autodoc` extension that imports Python modules, and builders for HTML, PDF (via LaTeX), link checking, and doctests.
- **MkDocs** is a Markdown-based static site generator. API extraction comes from plugins, chiefly `mkdocstrings`, whose Python handler reads Python source.
- **rosdoc2** is a ROS 2 tool that wraps Sphinx, and optionally Doxygen with Breathe and Exhale, to build per-package documentation with a uniform layout and minimal setup.

Robotics and automation projects stress these tools in specific ways:

- **Mixed languages.** A typical stack has C++ for control and drivers and Python for orchestration, tooling, and tests, so one reader may need both APIs in one place.
- **Units and frames are part of the contract.** Doc comments must state them, and the tooling must render them prominently.
- **Heavy or unavailable imports.** Python autodoc imports modules, and importing `rclpy` or a vendor SDK on a CI runner may fail unless the environment or mocks are set up.
- **Package-per-repository structure.** ROS 2 workspaces contain many packages, each needing its own reference and a way to link between them.
- **Offline and versioned delivery.** Documentation must match the software release on the robot and often ships as an offline bundle.
- **Interface definitions are code too.** Message, service, action, and parameter definitions need reference pages, not only classes and functions.

### The Three Layers: Extract, Assemble, Present

Most confusion about these tools disappears once you separate three jobs.

| Layer | Job | Tools That Do It |
| --- | --- | --- |
| **Extraction** | Read source and comments, and build a structured model of the API | Doxygen (C/C++), Sphinx autodoc (imports Python), Griffe inside mkdocstrings (reads Python source) |
| **Assembly** | Combine extracted API content with hand-written pages, cross-references, and navigation | Sphinx (with Breathe or Exhale for Doxygen content), MkDocs |
| **Presentation** | Render a theme, search index, and output formats | Sphinx themes, MkDocs themes, Doxygen's own HTML |
| **Orchestration** | Run the above per package with sensible defaults | rosdoc2 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 390" width="820" height="390" role="img">
<title>Tool Roles and Data Flow (svg_diagram)</title>
<rect width="820" height="390" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Tool Roles and Data Flow (svg_diagram)</text>
<rect x="20" y="60" width="150" height="250" rx="8" fill="#fde9c9" stroke="#444444" />
<text x="95" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Sources</text>
<text x="95" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">C++ headers with</text>
<text x="95" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Doxygen comments</text>
<text x="95" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Python modules with</text>
<text x="95" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">docstrings and types</text>
<text x="95" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Markdown / reST pages</text>
<text x="95" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">package.xml, msgs,</text>
<text x="95" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">parameter YAML</text>
<rect x="205" y="50" width="430" height="140" rx="8" fill="#ffffff" stroke="#444444" stroke-dasharray="6 4" />
<text x="420" y="68" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">rosdoc2 orchestrates Doxygen and Sphinx per ROS 2 package</text>
<rect x="225" y="85" width="150" height="80" rx="8" fill="#dbe9fb" stroke="#444444" />
<text x="300" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Doxygen</text>
<text x="300" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">extracts C/C++ API</text>
<text x="300" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">XML / HTML / tag file</text>
<rect x="450" y="85" width="170" height="80" rx="8" fill="#dbe9fb" stroke="#444444" />
<text x="535" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Sphinx</text>
<text x="535" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Breathe / Exhale for C++</text>
<text x="535" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">autodoc for Python</text>
<text x="535" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">narrative pages</text>
<rect x="225" y="235" width="150" height="80" rx="8" fill="#eeeeee" stroke="#444444" />
<text x="300" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Doxygen (optional)</text>
<text x="300" y="282" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">C++ HTML linked</text>
<text x="300" y="298" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">from the MkDocs site</text>
<rect x="450" y="235" width="170" height="80" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="535" y="258" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">MkDocs</text>
<text x="535" y="276" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">mkdocstrings + Griffe</text>
<text x="535" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">reads Python source</text>
<text x="535" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Markdown pages</text>
<rect x="670" y="60" width="130" height="250" rx="8" fill="#d9f2d9" stroke="#444444" />
<text x="735" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Outputs</text>
<text x="735" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">HTML site</text>
<text x="735" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">PDF (Sphinx</text>
<text x="735" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">via LaTeX)</text>
<text x="735" y="226" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Offline bundle</text>
<text x="735" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Versioned releases</text>
<line x1="170" y1="125" x2="223" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#tr)" />
<line x1="375" y1="125" x2="448" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#tr)" />
<line x1="620" y1="125" x2="668" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#tr)" />
<line x1="170" y1="275" x2="223" y2="275" stroke="#444444" stroke-width="2" marker-end="url(#tr)" />
<line x1="375" y1="275" x2="448" y2="275" stroke="#444444" stroke-width="2" marker-end="url(#tr)" />
<line x1="620" y1="275" x2="668" y2="275" stroke="#444444" stroke-width="2" marker-end="url(#tr)" />
<text x="410" y="350" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Python sources are read directly by autodoc (Sphinx) or Griffe (MkDocs); only C/C++ needs Doxygen.</text>
<text x="410" y="370" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555555">Top row: Sphinx path. Bottom row: MkDocs path.</text>
</svg>

### Tool Comparison

| Aspect | Doxygen | Sphinx | MkDocs | rosdoc2 |
| --- | --- | --- | --- | --- |
| **Primary role** | API extractor and standalone HTML generator | Documentation framework with API extension | Markdown site generator | ROS 2 documentation orchestrator |
| **Strongest language fit** | C and C++ | Python; C++ via Doxygen bridge or manual domain | Python (via mkdocstrings) | C++ and Python ROS 2 packages |
| **Source format** | Comments in source, Markdown pages | reStructuredText, MyST Markdown | Markdown | Existing package layout plus optional config |
| **Cross-references** | Automatic within a project; tag files across projects | Roles, domains, `intersphinx` across projects | Autorefs for Markdown and API objects | Inherited from Sphinx |
| **Output formats** | HTML, XML, LaTeX, RTF, man | HTML, LaTeX/PDF, ePub, man, text, link check, doctest | HTML | HTML per package, plus a generated package index |
| **Narrative documentation** | Basic (pages, groups) | Excellent | Excellent, simple to write | Through Sphinx |
| **Learning curve** | Medium (many configuration options) | Steeper | Gentle | Low if defaults suffice |
| **Typical failure** | Noisy warnings from templates and macros | Import errors, unresolved references | No native C++ extraction | Build environment lacks a package's dependencies |
| **Best when** | C++ API reference with call and class graphs | Large mixed-language sets, PDFs, strict cross-linking | Small to mid-size sites favoring Markdown | ROS 2 packages, especially those published to the ROS docs site |

Other tools worth knowing: `sphinx-autoapi` (static analysis instead of imports), `pdoc` (lightweight Python API pages), Doxysphinx (embeds Doxygen HTML in Sphinx), and Read the Docs (hosting with versions and pull request previews). Verify the maintenance status of each before adopting.

### Writing Documentation Comments

The tools only render what the source provides. Consistent comment conventions matter more than tool choice.

#### Doxygen Comment Styles and Commands

Doxygen recognizes several comment forms. Pick one style per project and enforce it in review.

| Form | Example | Use |
| --- | --- | --- |
| Javadoc-style block | `/** ... */` | Preferred for classes and functions |
| Triple slash | `/// text` | Short single-line docs |
| Qt-style | `/*! ... */` or `//! text` | Projects with Qt conventions |
| Trailing member doc | `int x; ///< meaning [unit]` | Fields and constants |

| Command | Purpose |
| --- | --- |
| `@brief` | One-line summary (appears in listings) |
| `@param[in]`, `@param[out]`, `@param[in,out]` | Parameter with direction |
| `@tparam` | Template parameter |
| `@return`, `@retval` | Return value, or specific return values |
| `@throws` | Exceptions raised |
| `@pre`, `@post` | Preconditions and postconditions |
| `@note`, `@warning`, `@attention` | Call-out blocks |
| `@see`, `@ref` | Cross-references |
| `@deprecated` | Deprecation with pointer to the replacement |
| `@defgroup`, `@ingroup`, `@{ ... @}` | Group related items into named modules |
| `@code` ... `@endcode`, `@snippet` | Inline example, or include from a tested file |
| `@file` | Document a file (required for file-level docs to appear) |

**Example**

```cpp
/**
 * @file arm_controller.hpp
 * @brief Joint-space velocity controller for a six-axis arm.
 * @ingroup control
 */
#pragma once

#include <array>
#include <optional>

namespace palletizer {

/// Number of joints handled by ::ArmController.
constexpr std::size_t kJointCount = 6;

/** @brief Limits applied to every joint command. */
struct JointLimits {
  double max_velocity_radps;       ///< Maximum joint speed [rad/s]; must be > 0.
  double max_acceleration_radps2;  ///< Maximum joint acceleration [rad/s^2]; must be > 0.
};

/**
 * @brief Computes joint velocity commands from position errors.
 *
 * @par Node interface
 * Subscribes to `joint_error` and publishes `joint_velocity_cmd`. Both topics use
 * best-effort QoS with depth 1, because only the latest value is meaningful.
 *
 * @warning Not thread-safe. Call all members from the control thread.
 */
class ArmController {
public:
  /**
   * @brief Construct a controller.
   * @param[in] limits Per-joint limits; both fields must be positive and finite.
   * @throws std::invalid_argument If any limit is non-positive or non-finite.
   */
  explicit ArmController(const JointLimits& limits);

  /**
   * @brief Compute the next joint velocity command.
   *
   * @param[in] error_rad Position error per joint [rad], in the joint frame.
   * @param[in] dt_s      Time since the previous call [s]; must be finite and > 0.
   * @return Velocity command per joint [rad/s], limited to the configured bounds,
   *         or std::nullopt if any input is non-finite.
   *
   * @pre  @p dt_s > 0.
   * @post Every returned velocity satisfies |v| <= JointLimits::max_velocity_radps.
   * @note Performs no heap allocation, so it is suitable for a control loop.
   */
  [[nodiscard]] std::optional<std::array<double, kJointCount>>
  compute(const std::array<double, kJointCount>& error_rad, double dt_s);

private:
  JointLimits limits_;
};

}  // namespace palletizer
```

**Key Points**

- Every physical quantity states its unit in brackets, and every pose or vector states its frame. This is the highest-value habit in robotics API documentation.
- `@pre`, `@post`, `@throws`, and thread-safety notes turn the comment into a contract that assessors and integrators can rely on.
- Custom aliases can make recurring robotics fields uniform. In the Doxyfile, `ALIASES += "units{1}=@par Units:^^\1"` and `ALIASES += "frame{1}=@par Frame:^^\1"` allow `@units{rad/s}` and `@frame{base_link}`. Alias escaping rules vary slightly by Doxygen version, so test them.

#### Python Docstrings

Choose one docstring convention (Google, NumPy, or reStructuredText field lists) and configure the tools to match. Sphinx reads Google and NumPy styles through `sphinx.ext.napoleon`, and `mkdocstrings-python` selects a parser through its `docstring_style` option.

```python
def limit_velocity(value_radps: float, max_radps: float) -> float:
    """Clamp a joint velocity command to a symmetric limit.

    Args:
        value_radps: Requested velocity in rad/s.
        max_radps: Symmetric limit in rad/s; must be positive and finite.

    Returns:
        The value clamped to ``[-max_radps, max_radps]``, or ``0.0`` if
        ``value_radps`` is not finite.

    Raises:
        ValueError: If ``max_radps`` is not positive and finite.

    Example:
        >>> limit_velocity(2.0, 0.5)
        0.5
        >>> limit_velocity(float("nan"), 0.5)
        0.0
    """
    import math

    if not (math.isfinite(max_radps) and max_radps > 0.0):
        raise ValueError("max_radps must be positive and finite")
    if not math.isfinite(value_radps):
        return 0.0
    return max(-max_radps, min(max_radps, value_radps))
```

Doctest-style examples inside docstrings can be executed in CI, so they cannot silently rot.

### Doxygen

#### Workflow

```text
doxygen -g Doxyfile        # write a fully commented template configuration
doxygen Doxyfile           # extract and generate the configured outputs
```

Keep the Doxyfile in version control, and trim it to the options you change. A template contains hundreds of options, but only a few dozen matter for most projects.

#### Options That Matter

| Option | Purpose | Recommended Starting Point |
| --- | --- | --- |
| `INPUT`, `RECURSIVE`, `FILE_PATTERNS` | What to scan | Public headers only (`include/`), plus a README |
| `EXCLUDE`, `EXCLUDE_PATTERNS` | What to skip | Tests, generated code, `detail/` or `internal/` directories |
| `EXTRACT_ALL` | Document everything, even undocumented items | `NO`, so undocumented public items produce warnings |
| `EXTRACT_PRIVATE`, `EXTRACT_STATIC` | Include private or file-local items | `NO` for public API reference |
| `WARN_IF_UNDOCUMENTED`, `WARN_IF_DOC_ERROR`, `WARN_NO_PARAMDOC` | Warn on gaps and mismatches | `YES` |
| `WARN_AS_ERROR` | Turn warnings into failures | Use a variant that finishes the run and then fails; see note below |
| `WARN_LOGFILE` | Write warnings to a file | Set it, so CI can parse and archive the log |
| `GENERATE_HTML`, `GENERATE_XML`, `GENERATE_LATEX` | Output formats | HTML for standalone use; XML if Sphinx/Breathe will consume it |
| `USE_MDFILE_AS_MAINPAGE` | Use a Markdown file as the landing page | `README.md` |
| `HAVE_DOT`, `CALL_GRAPH`, `DOT_GRAPH_MAX_NODES` | Graphviz class, include, and call graphs | `HAVE_DOT = YES`; leave call graphs off unless needed, because they are slow and noisy |
| `GENERATE_TAGFILE`, `TAGFILES` | Cross-link between separate Doxygen projects | Publish a tag file per package |
| `PREDEFINED` | Preprocessor symbols seen by Doxygen | Define export macros and `DOXYGEN_RUNNING` to simplify parsing |
| `STRIP_FROM_PATH`, `STRIP_FROM_INC_PATH` | Shorten displayed paths and include names | Set to `include` |
| `ALIASES` | Custom commands | `@units`, `@frame` |
| `CLANG_ASSISTED_PARSING` | Use libclang for more accurate parsing | Optional; [Unverified] availability depends on how your Doxygen binary was built |

**Note on `WARN_AS_ERROR`:** in recent Doxygen releases, `YES` stops the run at the first warning, and a `FAIL_ON_WARNINGS` variant completes the run and then returns a failing exit status. The second form is friendlier in CI because the full warning log is available. Supported values depend on the Doxygen version, so check yours.

**Example**

```text
# Doxyfile (excerpt)
PROJECT_NAME           = "Palletizer Control"
PROJECT_NUMBER         = 2.4.0
OUTPUT_DIRECTORY       = build/doxygen
INPUT                  = include README.md
RECURSIVE              = YES
FILE_PATTERNS          = *.hpp *.h *.md
USE_MDFILE_AS_MAINPAGE = README.md
STRIP_FROM_PATH        = include

EXTRACT_ALL            = NO
EXTRACT_PRIVATE        = NO
WARN_IF_UNDOCUMENTED   = YES
WARN_IF_DOC_ERROR      = YES
WARN_NO_PARAMDOC       = YES
WARN_AS_ERROR          = FAIL_ON_WARNINGS
WARN_LOGFILE           = build/doxygen/warnings.log

GENERATE_HTML          = YES
GENERATE_XML           = YES
GENERATE_LATEX         = NO
GENERATE_TAGFILE       = build/doxygen/palletizer.tag

HAVE_DOT               = YES
CALL_GRAPH             = NO
PREDEFINED             = DOXYGEN_RUNNING
ALIASES               += "units{1}=@par Units:^^\1"
ALIASES               += "frame{1}=@par Frame:^^\1"
```

**Output**

Illustrative run (numbers are hypothetical):

```plaintext
$ doxygen Doxyfile
Doxygen version used: (version varies)
Searching for include files...
Parsing file /repo/include/palletizer/arm_controller.hpp...
Generating docs for compound palletizer::ArmController...
Generating XML output...
Generating HTML output...
lookup cache used 412/65536 hits=1980 misses=418
finished.
```

If a public function lacks a parameter description, `warnings.log` contains a line of the form `arm_controller.hpp:52: warning: parameter 'dt_s' of function compute is not documented`. Exact wording varies by version.

#### Groups, Pages, and Structure

- **Groups** (`@defgroup control Control`, then `@ingroup control` on members) create a curated "Modules" tree. This organizes reference by responsibility (control, drivers, planning) instead of by file.
- **Pages** (`@page`, or Markdown files under `INPUT`) hold narrative content. For large narrative sets, prefer Sphinx or MkDocs, which handle navigation and long-form writing better.
- **Namespaces** and **file docs** appear only when documented, so include `@file` blocks with `@brief`.
- **Diagrams:** class, include, and collaboration graphs come from Graphviz. Keep `DOT_GRAPH_MAX_NODES` bounded so large hierarchies remain legible.

#### Common Doxygen Problems

- **Macros and export attributes** (`ROBOT_API`, `[[deprecated]]` wrappers) confuse the parser. Predefine them in `PREDEFINED` with `EXPAND_AS_DEFINED` as needed.
- **Template-heavy or metaprogramming code** may render poorly. Document public entry points explicitly, and exclude internal detail namespaces.
- **Duplicate documentation** in both header and source files causes conflicts. Document declarations in headers.
- **Undocumented-but-public warnings flood** legacy code. Introduce a warning budget and ratchet it down (see the gate script below).
- **Markdown quirks:** Doxygen supports Markdown but with its own dialect. Test tables and fenced code blocks.

### Sphinx

#### Project Layout and Build

```text
docs/
├── conf.py               # configuration
├── index.rst             # landing page and root toctree
├── api/
│   ├── cpp.rst           # Breathe directives over Doxygen XML
│   └── python.rst        # autodoc / autosummary directives
├── howto/
├── explanation/
└── requirements.lock     # pinned documentation toolchain
```

```text
sphinx-quickstart docs                                        # scaffold a project
sphinx-build -b html docs docs/_build/html -W --keep-going    # warnings fail the build, but all are reported
sphinx-build -b linkcheck docs docs/_build/linkcheck          # verify external links
sphinx-build -b doctest docs docs/_build/doctest              # run doctest blocks
sphinx-autobuild docs docs/_build/html                        # live preview (separate package)
```

`-W` turns warnings into errors, and `--keep-going` finishes the build so every warning appears in one run. `-n` (nitpicky mode) additionally warns about every reference that cannot be resolved, which is valuable for API docs but noisy at first.

#### Key Extensions

| Extension | Purpose |
| --- | --- |
| `sphinx.ext.autodoc` | Import Python modules and pull in docstrings with `automodule`, `autoclass`, `autofunction` |
| `sphinx.ext.autosummary` | Generate summary tables and per-object stub pages (`autosummary_generate = True`) |
| `sphinx.ext.napoleon` | Parse Google and NumPy docstring styles |
| `sphinx.ext.viewcode` | Link to highlighted source |
| `sphinx.ext.intersphinx` | Resolve references into other projects' documentation |
| `sphinx.ext.doctest` | Run examples embedded in docs and docstrings |
| `myst_parser` | Write pages in Markdown with Sphinx directives |
| `breathe` | Render Doxygen XML as Sphinx content |
| `exhale` | Auto-generate a full C++ API page hierarchy from Doxygen XML, on top of Breathe |
| `sphinx.ext.graphviz`, `sphinxcontrib.mermaid` | Diagrams as code |

`sphinx-apidoc -o docs/api src/palletizer` generates one reST stub per module. It is a starting point, and `autosummary` with a curated `index` gives more control over what appears.

**Example**

```python
# docs/conf.py
import os
import sys

sys.path.insert(0, os.path.abspath("../src"))

project = "Palletizer Control"
author = "Motion Team"
release = os.environ.get("DOCS_VERSION", "dev")

extensions = [
    "sphinx.ext.autodoc",
    "sphinx.ext.autosummary",
    "sphinx.ext.napoleon",
    "sphinx.ext.viewcode",
    "sphinx.ext.intersphinx",
    "sphinx.ext.doctest",
    "myst_parser",
    "breathe",
]

# Python API
autosummary_generate = True
autodoc_default_options = {"members": True, "show-inheritance": True}
autodoc_typehints = "description"
# Modules that cannot be imported on the docs runner (ROS, vendor SDKs).
autodoc_mock_imports = ["rclpy", "geometry_msgs", "vendor_sdk"]
napoleon_google_docstring = True
napoleon_numpy_docstring = False

# Cross-project references
intersphinx_mapping = {"python": ("https://docs.python.org/3", None)}

# C++ API via Doxygen XML
breathe_projects = {"palletizer": "../build/doxygen/xml"}
breathe_default_project = "palletizer"
breathe_domain_by_extension = {"hpp": "cpp", "h": "cpp"}

nitpicky = True
html_theme = "furo"   # install separately; any maintained theme works
```

```rst
.. docs/index.rst

Palletizer Control
==================

.. toctree::
   :maxdepth: 2

   howto/index
   explanation/index
   api/cpp
   api/python
```

```rst
.. docs/api/cpp.rst

C++ API
=======

.. doxygenstruct:: palletizer::JointLimits
   :members:

.. doxygenclass:: palletizer::ArmController
   :members:
   :undoc-members:
```

```rst
.. docs/api/python.rst

Python API
==========

.. automodule:: palletizer.limits
   :members:
```

**Key Points**

- **Import side effects.** `autodoc` imports your modules. Module-level code that opens hardware, reads environment variables, or starts ROS nodes will run on the docs runner. Keep imports side-effect-free, or guard hardware access behind functions.
- **Mocking trade-offs.** `autodoc_mock_imports` lets the build succeed without the real packages, but mocked base classes and type annotations can render as opaque names. Where practical, build in an environment that has the real dependencies installed. [Inference] For ROS packages, sourcing the built workspace before running Sphinx usually resolves most import failures.
- **Static alternatives.** `sphinx-autoapi` and Griffe-based tools read source without importing it, which avoids these problems at the cost of less dynamic behavior.
- **Cross-reference roles** such as `:py:func:`, `:py:class:`, `:cpp:class:`, `:ref:`, and `:doc:` produce checked links. A broken target becomes a warning, which `-W` turns into a build failure.

#### Breathe and Exhale

Doxygen and Sphinx connect through Doxygen's XML output.

```mermaid
sequenceDiagram
    participant Dev as Author
    participant CI as CI job
    participant Dox as Doxygen
    participant Sph as Sphinx
    participant Br as Breathe
    Dev->>CI: Push change with header comments
    CI->>Dox: Run doxygen Doxyfile (GENERATE_XML = YES)
    Dox-->>CI: build/doxygen/xml and warnings.log
    CI->>Sph: sphinx-build with breathe_projects pointing at the XML
    Sph->>Br: Resolve doxygenclass and doxygenfunction directives
    Br-->>Sph: Rendered API content
    Sph-->>CI: HTML site, warnings reported
    CI-->>Dev: Pass or fail with logs and site artifact
```

- **Breathe** renders individual Doxygen entities through directives (`doxygenclass`, `doxygenfunction`, `doxygenstruct`, `doxygennamespace`, `doxygengroup`, `doxygenindex`). You choose what appears and where, which suits curated documentation.
- **Exhale** generates a complete page hierarchy (classes, files, namespaces) automatically and calls Breathe underneath. It is convenient for large codebases but gives less control over structure. [Unverified] Verify Exhale's maintenance status and its compatibility with your Sphinx and Breathe versions before committing a long-lived project to it.
- **Alternatives:** write `.. cpp:function::` and `.. cpp:class::` entries by hand with Sphinx's native C++ domain (accurate but laborious), or embed Doxygen HTML with Doxysphinx.

### MkDocs

MkDocs turns a folder of Markdown files and a `mkdocs.yml` into a static site. It is fast to learn and pleasant for narrative documentation. API extraction is done by plugins.

#### Python API Reference with mkdocstrings

`mkdocstrings` with its Python handler renders an object's documentation wherever a Markdown page contains a `:::` identifier line. The handler uses Griffe, which by default analyzes source code statically, so heavy imports such as `rclpy` or a vendor SDK generally do not need to be importable on the docs runner. [Inference] Some dynamic constructs still require runtime inspection, so test the build against your real package.

**Example**

```yaml
# mkdocs.yml
site_name: Palletizer Control
strict: true

theme:
  name: material          # see the status note below before choosing a theme

plugins:
  - search
  - mkdocstrings:
      handlers:
        python:
          paths: [src]
          options:
            docstring_style: google
            show_source: false
            show_signature_annotations: true
            members_order: source

nav:
  - Home: index.md
  - How-to guides: howto/index.md
  - Python API: reference/python.md
  - C++ API: reference/cpp.md
```

```markdown
<!-- docs/reference/python.md -->
# Python API

::: palletizer.limits
    options:
      show_root_heading: true
      heading_level: 2
```

```markdown
<!-- docs/reference/cpp.md -->
# C++ API

The C++ reference is generated by Doxygen and published alongside this site:
[Open the C++ API reference](../cpp-api/index.html).
```

Build steps: run `doxygen Doxyfile`, copy `build/doxygen/html` to `docs/cpp-api/` (MkDocs copies non-Markdown files in the docs directory into the site), then run `mkdocs build --strict`.

Option names and plugin configuration keys differ between `mkdocstrings-python` releases, so verify against the version you install.

#### C++ in MkDocs

MkDocs and mkdocstrings are Python-centric. Three common approaches exist:

1. **Link or embed Doxygen HTML** as shown above. It is simple and robust, but the C++ pages have a different look and search than the rest of the site.
2. **Convert Doxygen XML to Markdown** with a converter tool such as doxybook2 or moxygen. This gives a uniform look, but [Unverified] the maintenance status of such converters varies, so evaluate before adopting.
3. **Use Sphinx for the whole site** when C++ API reference is the main content.

#### Ecosystem Status: Verify Before Choosing

The MkDocs ecosystem is in transition, and it directly affects tool selection.

Material for MkDocs, the most widely used MkDocs theme, is scheduled to reach end of life on November 5, 2026, with maintenance until then limited to critical bug and security fixes. After that date, the package stays available on PyPI and GitHub, but no further maintenance is planned other than in exceptional circumstances. The same team is developing Zensical, a successor static site generator designed to read existing `mkdocs.yml` configurations, with most Material features mapping across. Separately, MkDocs 1.x maintenance has reportedly stopped in favor of a rewrite named MkDocs 2.0, and community forks of MkDocs and Material exist. [Releases · squidfunk/mkdocs-material +3](https://github.com/squidfunk/mkdocs-material/releases)

[Unverified] Third-party commentary about which fork or successor will dominate is speculative and changes quickly. For a product with a multi-year lifetime, this means:

- Pin exact versions of MkDocs, the theme, and every plugin, and keep the lock file with hashes in the repository.
- Keep sources as plain Markdown with minimal theme-specific syntax, so migration to another generator stays cheap.
- Re-check the status of MkDocs, the theme, `mkdocstrings`, and any successor before starting a new project or a major docs redesign.
- Prefer Sphinx when you need a long-term, established toolchain with PDF output and strict cross-reference checking.

### rosdoc2

#### What It Is

rosdoc2 is the documentation tool used for ROS 2 packages. It creates a default configuration for packages that have no documentation setup at all, and applies options for a consistent theme and integration with other packages. It is a convenient wrapper around Sphinx, which supports free-form documentation and Python API documentation generated from code comments, while Breathe and Exhale integrate Doxygen to include generated C++ API documentation. Because of this design, a package with correct build metadata and good comments can get useful documentation with no configuration. [ros](https://docs.ros.org/en/rolling/How-To-Guides/Documenting-a-ROS-2-Package.html)[ros2](https://repo.test.ros2.org/en/iron/How-To-Guides/Documenting-a-ROS-2-Package.html)

#### Building Documentation for One Package

To build HTML documentation for a package, run `rosdoc2 build --package-path <package-path>`. The output is written to `docs_output/<package-name>/index.html` and can be opened in a browser. Run `rosdoc2 build --help` for the options available in your installed version. Install rosdoc2 by following the upstream README for your ROS distribution, because packaging (PyPI, apt, or source) can vary. [ros](https://docs.ros.org/en/rolling/How-To-Guides/Documenting-a-ROS-2-Package.html)

```text
# From a workspace root, after building and sourcing the workspace
source install/setup.bash
rosdoc2 build --package-path src/palletizer_control
xdg-open docs_output/palletizer_control/index.html
```

Sourcing the built workspace first is good practice because Python autodoc needs the package's dependencies to be importable. [Inference] Missing dependencies are a common cause of empty or failing Python API pages.

#### The Three Configuration Locations

ROS package documentation has three configuration locations: `rosdoc2.yaml` for general settings, `conf.py` for Sphinx settings, and the `Doxyfile` for Doxygen settings. A default is assumed or generated for each when it is absent, so none is strictly required, but you will likely need to edit them to use features such as custom text pages. [ros](https://docs.ros.org/en/rolling/How-To-Guides/Documenting-a-ROS-2-Package.html)

| File | Controls | Create It When |
| --- | --- | --- |
| `rosdoc2.yaml` | Which builders run, output layout, package index, Breathe/Exhale toggles, Python source location | Defaults do not fit (Python-only package, metapackage, custom builders) |
| `conf.py` (Sphinx source directory) | Extensions, theme, intersphinx, docstring style | You add hand-written pages or need extra Sphinx extensions |
| `Doxyfile` | C++ extraction options | You need to adjust inputs, macros, or warnings for C++ |

To generate a starting `rosdoc2.yaml`, run `rosdoc2 default_config --package-path <package-path>`, then add `<rosdoc2>rosdoc2.yaml</rosdoc2>` to the `<export>` section of `package.xml`. Starting from the generated file is safer than writing one from memory, because builder keys can differ between rosdoc2 versions. [ros](https://docs.ros.org/en/rolling/How-To-Guides/Documenting-a-ROS-2-Package.html)

```xml
<!-- package.xml (excerpt) -->
<export>
  <build_type>ament_cmake</build_type>
  <rosdoc2>rosdoc2.yaml</rosdoc2>
</export>
```

#### Example Configuration for a Python-Only Package

The structure below follows a published rosdoc2 configuration for a Python package. It sets a package index, points to the Python sources relative to `package.xml`, turns off Doxygen and the Breathe and Exhale extensions, and defines a single Sphinx builder with a source directory. [github](https://github.com/ros-misc-utilities/ffmpeg_image_transport/blob/master/rosdoc2.yaml)

```yaml
# rosdoc2.yaml (Python-only package; generate a default first and compare)
type: 'rosdoc2 config'
version: 1

---
settings:
  generate_package_index: true
  python_source: 'palletizer_py'       # relative to package.xml
  always_run_doxygen: false
  enable_breathe: false
  enable_exhale: false
  # override_build_type: 'ament_python'   # only if package.xml declares a different build type

builders:
  - sphinx: {
      name: 'palletizer_py',
      sphinx_sourcedir: 'doc/',
      output_dir: ''
    }
```

For a C++ or mixed package, leave Breathe and Exhale enabled and start from the file produced by `rosdoc2 default_config`, which will include the Doxygen builder entry appropriate for your version. Doxygen-only documentation is possible by enabling only the Doxygen builder, but this is uncommon. [ros](https://docs.ros.org/en/jazzy/How-To-Guides/Documenting-a-ROS-2-Package.html)

#### Custom Pages, READMEs, and Metapackages

- **Landing page.** A Sphinx `index.rst` (or MyST `index.md`) in the package's `doc/` directory becomes the custom home page. It can include the package README with a MyST include directive.
- **Metapackages** contain no code, so rosdoc2 has nothing to extract from them. Adding tutorials or documentation to a metapackage requires a `rosdoc2.yaml`, and community practice includes disabling the package index and the Breathe and Exhale extensions and telling rosdoc2 where the source directory is. This is a workaround, so check the current rosdoc2 README for the supported method. [github](https://www.github.com/mikeferguson/ros2_cookbook/blob/main/pages/rosdoc2.md)
- **Linking between packages.** Sphinx `intersphinx` and tag files are the standard mechanisms. [Unverified] Cross-package links to documentation on the public ROS documentation site depend on the distribution name, so avoid hard-coding it where possible.

#### Publishing

When a documentation job is configured for a repository in the rosdistro, the resulting documentation is uploaded to docs.ros.org. For private or offline use, run rosdoc2 in your own CI and publish `docs_output/` as an artifact or bundle it into the robot's software image. [github](https://www.github.com/mikeferguson/ros2_cookbook/blob/main/pages/rosdoc2.md)

#### Interfaces and Parameters

Classes and functions are only part of a ROS 2 package's API. Topics, services, actions, message fields, and parameters also need reference pages with units, frames, ranges, and QoS. [Unverified] Support for rendering `.msg`, `.srv`, and `.action` definitions and parameters differs across rosdoc2 versions, so check the README of the version you use. Where it is missing, generate reference pages from the definition files with a small project script and include them in the Sphinx source tree, so the interface pages are regenerated on every build and cannot drift.

### Choosing a Tool

```mermaid
flowchart TD
    A["Start: which languages and audiences?"] --> B{"ROS 2 packages, built with ROS tooling?"}
    B -->|Yes| C["rosdoc2 with default configuration"]
    C --> D{"Custom pages or non-default layout needed?"}
    D -->|Yes| E["Add rosdoc2.yaml, Sphinx conf.py, Doxyfile as needed"]
    D -->|No| F["Keep defaults and improve comments"]
    B -->|No| G{"Mostly C or C++ API?"}
    G -->|Yes| H{"Narrative pages, PDF, or Python API also needed?"}
    H -->|Yes| I["Sphinx with Breathe over Doxygen XML"]
    H -->|No| J["Doxygen HTML alone"]
    G -->|No| K{"Mostly Python API?"}
    K -->|Yes| L{"Long-term toolchain stability and PDF needed?"}
    L -->|Yes| M["Sphinx with autodoc and napoleon"]
    L -->|No| N["MkDocs with mkdocstrings; verify theme and tool status"]
    K -->|Mixed languages| I
```

| Scenario | Recommended Approach | Reason |
| --- | --- | --- |
| Single ROS 2 package, C++ and Python | rosdoc2 with defaults | Minimal setup, consistent layout, matches ROS conventions |
| Many ROS 2 packages in one workspace, internal site | rosdoc2 per package plus an aggregator page, or one Sphinx project using Breathe | Depends on whether per-package or unified navigation is more important |
| C++ library with no ROS dependency | Doxygen alone, or Sphinx + Breathe if narrative docs matter | Doxygen is the native C++ extractor |
| Python tooling package | Sphinx autodoc or MkDocs + mkdocstrings | Both work well; choose by team preference and toolchain stability needs |
| Documentation requiring PDF manuals | Sphinx (LaTeX builder) | MkDocs has no comparable native PDF path |
| Small internal site, Markdown-first team | MkDocs, with pinned versions | Lowest authoring friction, but check ecosystem status |
| Safety documentation with strict cross-referencing and traceability | Sphinx (optionally with a requirements-as-code extension) | Strong cross-reference validation |

Selection criteria to weigh, in order: (1) which languages the API uses, (2) whether output must match a platform convention (ROS documentation), (3) required output formats, (4) long-term maintenance risk of the toolchain, and (5) contributor familiarity.

### Continuous Integration

**Example**

```yaml
# .github/workflows/api-docs.yml (illustrative; action and tool versions change)
name: api-docs
on:
  pull_request:
    paths: ["include/**", "src/**", "docs/**", "Doxyfile", "package.xml"]
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  sphinx-doxygen:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
          cache: pip

      - name: Install system tools
        run: sudo apt-get update && sudo apt-get install -y doxygen graphviz

      - name: Install pinned documentation toolchain
        run: pip install --require-hashes -r docs/requirements.lock

      - name: Doxygen (fails on warnings, keeps the log)
        run: doxygen Doxyfile

      - name: Warning budget gate
        run: python tools/doxygen_warning_gate.py build/doxygen/warnings.log

      - name: Sphinx build (warnings are errors)
        run: sphinx-build -b html docs docs/_build/html -W --keep-going

      - name: Run doctest blocks
        run: sphinx-build -b doctest docs docs/_build/doctest

      - name: Upload documentation and logs
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: api-docs
          path: |
            docs/_build/html
            build/doxygen/warnings.log

  rosdoc2-package:
    runs-on: ubuntu-latest
    container: ros:jazzy          # choose the distribution your product supports
    steps:
      - uses: actions/checkout@v4
      - name: Build workspace and docs
        shell: bash
        run: |
          apt-get update && apt-get install -y doxygen graphviz python3-pip
          # Install rosdoc2 using the method in its README for your distribution
          source /opt/ros/jazzy/setup.bash
          rosdoc2 build --package-path .
      - uses: actions/upload-artifact@v4
        with:
          name: rosdoc2-output
          path: docs_output/
```

Distribution names, rosdoc2 installation steps, and action versions change over time, so adapt the second job to your environment.

**Key Points**

- Run the extractor first (Doxygen), then the assembler (Sphinx). The Sphinx build reads Doxygen's XML, so order matters.
- Fail on warnings for reference builds, but archive the full log so authors can see every problem in one run.
- Trigger on source paths as well as docs paths, because renaming a parameter in code invalidates documentation without touching `docs/`.
- Keep the blocking job fast. Move slow checks such as external link checking to a scheduled workflow.

### Worked Example: Warning Budget Gate

Legacy code often starts with hundreds of undocumented public members, so a hard zero-warning policy blocks all work on day one. A **warning budget** freezes the existing count and fails only on increases, while tracking a category breakdown.

```python
#!/usr/bin/env python3
"""doxygen_warning_gate.py - fail CI if Doxygen warnings exceed the committed budget.

Usage: python tools/doxygen_warning_gate.py build/doxygen/warnings.log
Baseline file: docs/doxygen_warning_budget.json  {"total": 42}
"""
import json
import re
import sys
from collections import Counter
from pathlib import Path

BASELINE = Path("docs/doxygen_warning_budget.json")
CATEGORIES = {
    "undocumented": re.compile(r"is not documented", re.IGNORECASE),
    "param_mismatch": re.compile(r"(argument|parameter).*(not found|not documented)", re.IGNORECASE),
    "unresolved_ref": re.compile(r"unable to resolve reference", re.IGNORECASE),
    "other": re.compile(r".*"),
}


def categorize(line: str) -> str:
    for name, pattern in CATEGORIES.items():
        if pattern.search(line):
            return name
    return "other"


def main(log_path: str) -> int:
    log = Path(log_path)
    if not log.exists():
        print(f"Log not found: {log}")
        return 1

    warnings = [ln for ln in log.read_text(encoding="utf-8", errors="ignore").splitlines()
                if "warning:" in ln]
    by_category = Counter(categorize(w) for w in warnings)
    total = len(warnings)

    print(f"Doxygen warnings: {total}")
    for name, count in by_category.most_common():
        print(f"  {name:16} {count}")

    budget = json.loads(BASELINE.read_text())["total"] if BASELINE.exists() else total
    if total > budget:
        print(f"FAIL: {total} warnings exceeds budget {budget}. First new candidates:")
        for w in warnings[:5]:
            print(f"  {w}")
        return 1

    if total < budget:
        BASELINE.write_text(json.dumps({"total": total}, indent=2))
        print(f"Budget tightened: {budget} -> {total}. Commit {BASELINE}.")
    else:
        print("Within budget.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "build/doxygen/warnings.log"))
```

**Output**

Illustrative output (hypothetical values):

```plaintext
Doxygen warnings: 37
  undocumented     29
  param_mismatch   5
  unresolved_ref   2
  other            1
Budget tightened: 42 -> 37. Commit docs/doxygen_warning_budget.json.
```

**Key Points**

- Because a run can only improve or hold the budget, the count ratchets down over time and new undocumented public API cannot merge.
- Categorization is regex-based, and Doxygen's wording varies by version, so adjust the patterns to your logs.
- When `WARN_AS_ERROR` makes Doxygen exit non-zero, the CI step for Doxygen fails before this gate runs. Use the variant that lets the run finish and fails afterward only if your gate is meant to allow a nonzero budget, otherwise set `WARN_AS_ERROR = NO` and let the gate own the policy.

### Measuring API Documentation Quality

**API documentation coverage** measures how much of the public interface is documented:

$$C_{api} = \frac{N_{documented}}{N_{public}} \times 100$$

**Parameter completeness** catches functions with a docstring that omits parameters:

$$C_{param} = \frac{N_{params\ documented}}{N_{params\ total}} \times 100$$

**Reference resolution rate** measures broken cross-references, which nitpicky mode and `-W` expose:

$$R_{ref} = \frac{N_{resolved}}{N_{references}} \times 100$$

| Signal | Healthy | Warning |
| --- | --- | --- |
| Coverage $C_{api}$ on new code | 100% of public additions | New public items merged without docs |
| Warning budget | Flat or falling | Rising, or gate disabled |
| Nitpicky unresolved references | Zero | Growing ignore list (`nitpick_ignore`) |
| Docs build time | Minutes | Rising steadily, discouraging contributions |
| Units and frames stated on physical quantities | Every occurrence | Numbers without units in public signatures |
| Examples executed in CI | All | Examples copied by hand, never run |

Coverage numbers can be gamed by placeholder text such as "Gets the value," so pair them with periodic human review of documentation content.

### Robotics-Specific Practices

- **Document the node interface.** For each node class, list published and subscribed topics (type, rate, QoS), services and actions, parameters (default, unit, range), and the transforms it needs. A consistent structure is easy to review and to generate.
- **State real-time suitability.** Note whether a function allocates memory, blocks, or takes locks, using a fixed tag such as `@note Real-time safe` or an alias.
- **Separate public and internal API** with directory layout (`include/palletizer/` versus `include/palletizer/detail/`) and exclude internals from extraction, so reference documentation shows only supported interfaces.
- **Document hardware constraints** in the API comment where they affect usage (a drive that drops commands above 100 Hz, a gripper that needs a delay after closing).
- **Generate reference for interface definitions and parameters** from their source files, and fail the build if a field lacks a description or unit.
- **Version documentation with the software** and label pages with the software, firmware, and hardware revisions they cover.
- **Ship an offline bundle** with each release for sites without connectivity, and open it with networking disabled during release testing.
- **Do not document safety claims only in comments.** Safety functions need separate controlled documentation, and API comments should point to it.

### Common Pitfalls and Anti-Patterns

- **Extracting everything.** `EXTRACT_ALL = YES` makes every internal helper appear in the reference and hides the real public API.
- **Ignoring warnings.** A log with hundreds of tolerated warnings hides new problems. Use a budget or fail the build.
- **Undocumented units and frames.** A perfect-looking reference that never says whether a value is in metres or millimetres is dangerous.
- **Import-time side effects with autodoc.** Documentation builds that open hardware connections or start nodes fail on CI or, worse, succeed on a robot.
- **Mocking everything.** Heavy use of `autodoc_mock_imports` produces pages full of opaque types. Mock only what cannot be installed.
- **Unpinned toolchain.** A theme or plugin update breaks the docs build without any change to the code. Pin with hashes.
- **Betting a long-lived product on one fragile plugin.** Check maintenance status of themes, plugins, and successor projects, and keep sources in plain, portable text.
- **Two extraction paths for the same API.** Duplicating C++ docs in both Doxygen pages and hand-written Sphinx pages creates divergence.
- **Documenting implementation instead of contract.** Comments that restate the code body omit preconditions, error behavior, and threading.
- **Generated files edited by hand.** Anything under a generated directory is overwritten on the next build.
- **Dead links to moved pages.** Alerts and error messages that link to documentation break silently. Keep stable URLs or redirects.
- **Custom rosdoc2 configuration copied without regenerating defaults.** Keys can change between versions, so regenerate with `rosdoc2 default_config` after upgrades and compare.

### Adoption Checklist

- [ ] One comment convention per language is documented (Doxygen style, Python docstring style) and enforced in review
- [ ] Every public C++ and Python symbol has a summary, parameter and return documentation, error behavior, and units and frames
- [ ] Extraction covers only public headers and modules, with internals excluded
- [ ] Doxygen warnings are collected in a log, with a warning budget or a failing build in CI
- [ ] Sphinx builds run with `-W --keep-going`, and nitpicky mode is enabled or planned
- [ ] Python imports are side-effect-free, and any mocked modules are documented in `conf.py`
- [ ] Examples in docstrings and pages run as doctests in CI
- [ ] ROS 2 packages build with rosdoc2, with `rosdoc2.yaml` present only where defaults are insufficient
- [ ] The documentation toolchain is pinned with hashes, and tool and theme maintenance status is reviewed before major decisions
- [ ] Interface and parameter reference pages are generated from their definition files
- [ ] Documentation is built and published per release, with an offline bundle tested without network access
- [ ] Coverage, warning counts, and unresolved references are tracked over time

**Conclusion**

API documentation tools divide the work into extraction, assembly, and presentation. Doxygen is the native extractor for C and C++. Sphinx assembles API content and narrative pages with strong cross-referencing and multiple output formats, and it reaches Doxygen through Breathe or Exhale. MkDocs offers a lighter Markdown workflow, with `mkdocstrings` covering Python, though it needs a separate approach for C++ and its ecosystem is currently in transition. rosdoc2 wraps Sphinx and Doxygen for ROS 2 packages so most packages need little or no configuration. In every case, documentation quality depends on the comments: units, frames, contracts, and threading notes matter more than the choice of generator. The most reliable practice pins the toolchain, treats warnings as failures or budgets them down, runs examples in CI, generates interface and parameter references from their sources, and publishes versioned and offline documentation with each release.

**Related Topics**

- Doxygen configuration deep dive: groups, aliases, tag files, and Graphviz graphs
- Sphinx extension development and theme customization
- Breathe, Exhale, and Doxysphinx for C++ documentation in Sphinx
- mkdocstrings, Griffe, and docstring parsing conventions
- rosdoc2 configuration, metapackages, and ROS documentation site publishing
- Generating reference documentation from ROS 2 message, service, action, and parameter definitions
- Docs-as-code CI pipelines and warning budgets
- Versioned documentation hosting and offline documentation bundles
- Docstring styles and comment conventions (Google, NumPy, reST, Doxygen)
- Static analysis for missing documentation and documentation coverage tools
- Migrating between documentation generators while preserving URLs