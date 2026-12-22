## Packaging and Environment Management (pyproject, venv, uv, Conda)


### Overview

**Packaging** is the process of turning source code into an installable, versioned, distributable unit (a *distribution*) and describing its dependencies. **Environment management** is the practice of controlling which interpreter and which package versions a program runs against, so results are reproducible across a laptop, CI, a Docker image, and a robot's onboard computer.

Robotics projects stress this area more than typical Python projects:

- They mix pure-Python code with compiled dependencies (NumPy, OpenCV, PyTorch, C++ extensions built with pybind11 or nanobind).
- They run on several targets: x86-64 workstations, ARM boards (Jetson, Raspberry Pi), simulators, and containers.
- They often coexist with a system-managed Python owned by a ROS 2 installation or an OS package manager.
- Field deployments may be offline or air-gapped, so installation must be repeatable without internet access.

**Key Points**

- Modern Python packaging is standardized around **`pyproject.toml`** (PEP 517, 518, 621, and later PEPs). It declares the build backend, project metadata, dependencies, and tool configuration in one file.
- A **virtual environment** (`venv`) isolates a project's packages from the system interpreter. It is the baseline unit of isolation.
- **`uv`** is a fast, Rust-based tool from Astral that combines project management, dependency resolution, lockfiles, Python version installation, and a `pip`-compatible interface.
- **Conda** (and its relatives Mamba, Micromamba, and Pixi) manages language-agnostic binary packages, including Python itself, C/C++ libraries, CUDA runtimes, and, through RoboStack, ROS packages.
- A **lockfile** records exact resolved versions (and ideally hashes) so that two machines install identical dependencies. A `pyproject.toml` states *intent*, and a lockfile records *outcome*.
- Tool behavior, defaults, and flags change between versions. Pin tool versions in CI and verify commands against your installed release.

### Concepts and Vocabulary

| Term | Meaning |
| --- | --- |
| **Distribution** | A packaged release of a project, either an sdist or a wheel |
| **sdist** | Source distribution (`.tar.gz`). Installing it requires running a build step |
| **Wheel** (`.whl`) | Prebuilt binary or pure-Python archive. Installation is mostly unpacking files |
| **Wheel tags** | Filename suffix `python-abi-platform`, for example `cp312-cp312-manylinux_2_28_x86_64` |
| **Index** | A server hosting distributions, most commonly PyPI (the Python Package Index) |
| **Resolver** | Algorithm that picks a mutually compatible set of versions |
| **Build backend** | Library that turns source into a wheel or sdist (setuptools, hatchling, scikit-build-core, maturin) |
| **Build frontend** | Tool that invokes the backend (`pip`, `python -m build`, `uv build`) |
| **Extras** | Optional dependency groups of a published package, installed as `pkg[extra]` |
| **Dependency group** | Development-only dependency lists in `[dependency-groups]` (PEP 735), not published as package metadata |
| **Editable install** | Installs a project so that source edits take effect without reinstalling |
| **Environment marker** | Conditional dependency expression, for example `; sys_platform == "linux"` |
| **Lockfile** | Machine-generated file of exact versions, and sometimes hashes, for reproducible installs |

**PEP 440 version specifiers** used in dependency declarations:

```plaintext
numpy>=1.26              # at least 1.26
numpy>=1.26,<3           # range (a common library-friendly style)
scipy~=1.11.0            # compatible release: >=1.11.0, ==1.11.*
opencv-python-headless==4.10.0.84   # exact pin (applications and lockfiles)
pyserial; sys_platform != "emscripten"   # environment marker
```

**Convention:** libraries declare *loose* ranges so they compose with other packages. Applications (a robot's deployed software) install from a *lockfile* of exact versions.

### Landscape

```mermaid
flowchart TD
    SRC[Project source + pyproject.toml] --> BE[Build backend: hatchling / setuptools / scikit-build-core]
    BE --> WHL[Wheel / sdist]
    WHL --> IDX[Index: PyPI / private index / local wheelhouse]
    IDX --> INST[Installer: pip / uv]
    INST --> ENV[Environment: venv / conda env / container]
    LOCK[Lockfile: uv.lock / requirements.txt with hashes / conda-lock / pixi.lock] --> INST
    PY[Python interpreter: system / uv-managed / conda-provided] --> ENV
    ENV --> RUN[Robot application, tests, tools]
```

```mermaid
flowchart TD
    Q1{Need non-Python native libs, CUDA, or ROS from one package manager?}
    Q1 -->|Yes| C[Conda family: Miniforge, Micromamba, Pixi, RoboStack]
    Q1 -->|No| Q2{Pure PyPI ecosystem with wheels available?}
    Q2 -->|Yes| U[uv project with pyproject.toml and uv.lock]
    Q2 -->|Constrained: no extra tools allowed| V[python -m venv + pip + pip-tools]
    U --> Q3{Must share the system Python, for example an apt-installed ROS 2?}
    V --> Q3
    Q3 -->|Yes| SS[venv with --system-site-packages, or run inside the ROS container]
    Q3 -->|No| ISO[Fully isolated environment]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 270" width="660" height="270" font-family="monospace" font-size="12">
<text x="330" y="20" text-anchor="middle" font-weight="bold">From Intent to Reproducible Environment (svg_diagram)</text>
<rect x="20" y="45" width="170" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="105" y="70" text-anchor="middle">pyproject.toml</text>
<text x="105" y="90" text-anchor="middle">intent: ranges</text>
<rect x="245" y="45" width="170" height="60" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="330" y="70" text-anchor="middle">Resolver</text>
<text x="330" y="90" text-anchor="middle">picks exact versions</text>
<rect x="470" y="45" width="170" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="555" y="70" text-anchor="middle">Lockfile</text>
<text x="555" y="90" text-anchor="middle">outcome: pins + hashes</text>
<line x1="190" y1="75" x2="245" y2="75" stroke="#111" />
<line x1="415" y1="75" x2="470" y2="75" stroke="#111" />
<rect x="470" y="165" width="170" height="60" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="555" y="190" text-anchor="middle">Environment</text>
<text x="555" y="210" text-anchor="middle">venv / conda / image</text>
<line x1="555" y1="105" x2="555" y2="165" stroke="#111" />
<rect x="245" y="165" width="170" height="60" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="330" y="190" text-anchor="middle">Interpreter</text>
<text x="330" y="210" text-anchor="middle">pinned Python version</text>
<line x1="415" y1="195" x2="470" y2="195" stroke="#111" stroke-dasharray="4" />
<text x="105" y="160" text-anchor="middle" font-size="11">Same lockfile</text>
<text x="105" y="176" text-anchor="middle" font-size="11">on laptop, CI,</text>
<text x="105" y="192" text-anchor="middle" font-size="11">container, robot</text>
</svg>

### Virtual Environments with `venv`

A **virtual environment** is a directory containing a copy or symlink of a Python interpreter, a `site-packages` directory, and activation scripts. Packages installed while it is active land in that directory, not in the system Python.

```bash
python3 -m venv .venv                 # create
source .venv/bin/activate             # Linux and macOS
# .venv\Scripts\Activate.ps1          # Windows PowerShell
python -m pip install --upgrade pip
python -m pip install numpy scipy
python -c "import sys; print(sys.prefix, sys.base_prefix)"   # differ inside a venv
deactivate
```

**Key Points**

- Always invoke pip as `python -m pip` so that the interpreter and the installer are guaranteed to match.
- Do not move or copy a venv to another path or machine. Scripts contain absolute paths. Recreate it from a lockfile instead.
- Keep `.venv/` out of version control (`.gitignore`) and commit the manifest and lockfile.
- A venv does **not** isolate system libraries (shared objects such as `libusb` or `libGL`). Those still come from the OS.
- **PEP 668 (externally managed environments):** recent Debian and Ubuntu releases mark the system Python as externally managed, so `pip install` outside a venv fails with an `externally-managed-environment` error. This is intentional protection for OS packages. Use a venv, `pipx`, or `uv tool` instead of `--break-system-packages`.

#### `--system-site-packages` and ROS 2

ROS 2 installed from apt places its Python packages (`rclpy`, message packages) under the system interpreter. An isolated venv cannot import them.

```bash
source /opt/ros/<distro>/setup.bash
python3 -m venv --system-site-packages .venv       # venv can see system packages
source .venv/bin/activate
python -m pip install "numpy>=1.26"                 # venv copy takes precedence over the system copy
python -c "import rclpy, numpy; print(numpy.__version__)"
```

Points to verify for your ROS distribution and installation method:

- The venv must be created with the **same Python minor version** that the ROS distribution was built against. Compiled ROS extension modules are ABI-specific.
- Installing a package into the venv that shadows a ROS dependency (for example a different NumPy or `empy` version) can break ROS tooling. Keep the venv's additions minimal and pin them.
- `colcon build` uses the interpreter that runs it, so invoke it as `python -m colcon build` from within the intended environment, or use a container that fixes the whole stack.
- **Alternatives:** run ROS and the application in a Docker image built from an official ROS base image, or use RoboStack (see the Conda section) to get ROS packages as conda packages.

### pip Essentials

```bash
python -m pip install "requests>=2.31,<3"        # install with range
python -m pip install -e .                       # editable install of the current project
python -m pip install -e ".[dev]"                # editable plus an extra
python -m pip install -r requirements.txt
python -m pip freeze > requirements.lock.txt     # capture every installed package
python -m pip check                              # verify installed dependency consistency
python -m pip list --outdated
python -m pip show numpy                         # metadata and file locations
python -m pip install --only-binary=:all: numpy  # refuse source builds
```

**Reproducible installs with hashes**

```plaintext
# requirements.txt (generated, do not hand-edit)
numpy==1.26.4 \
    --hash=sha256:...
pyyaml==6.0.2 \
    --hash=sha256:...
```

```bash
python -m pip install --require-hashes -r requirements.txt
```

`--require-hashes` rejects any distribution whose SHA-256 does not match, which protects against tampered or substituted files. It requires that all dependencies (including transitive ones) be pinned with hashes.

**Constraints files** cap versions without forcing installation:

```bash
python -m pip install -r requirements.in -c constraints.txt
```

**pip-tools** (`pip-compile`, `pip-sync`) compiles loose requirements into a pinned file:

```bash
python -m pip install pip-tools
pip-compile --generate-hashes requirements.in -o requirements.txt
pip-sync requirements.txt        # make the environment match exactly
```

**Offline and air-gapped installation** (common for robots without internet):

```bash
# On a connected machine of the same OS, architecture, and Python version:
python -m pip download -r requirements.txt -d wheelhouse/
# Copy wheelhouse/ to the robot, then:
python -m pip install --no-index --find-links wheelhouse/ -r requirements.txt
```

Wheels are platform specific. Download on a machine that matches the target's OS, CPU architecture, libc, and Python version, or use `--platform`, `--python-version`, and `--only-binary=:all:` flags to fetch wheels for a different target.

### `pyproject.toml`

`pyproject.toml` has three main parts: the `[build-system]` table (how to build), the `[project]` table (what the project is), and `[tool.*]` tables (configuration for other tools).

```toml
[build-system]
requires = ["hatchling>=1.24"]
build-backend = "hatchling.build"

[project]
name = "robot-tools"
version = "0.3.0"
description = "Calibration and kinematics utilities for a 6-DOF arm"
readme = "README.md"
requires-python = ">=3.10"
license = "MIT"                    # SPDX expression (PEP 639); older backends use { text = "MIT" }
authors = [{ name = "Robotics Team", email = "robotics@example.com" }]
keywords = ["robotics", "kinematics"]
classifiers = [
    "Programming Language :: Python :: 3",
    "Operating System :: POSIX :: Linux",
    "Typing :: Typed",
]
dependencies = [
    "numpy>=1.26",
    "scipy>=1.11",
    "pyyaml>=6",
    "pyserial>=3.5",
    "tomli>=2; python_version < '3.11'",
]

[project.optional-dependencies]      # extras: published, users may request them
viz = ["matplotlib>=3.8"]
ros = ["transforms3d>=0.4"]

[dependency-groups]                  # PEP 735: not published, for development workflows
dev = ["pytest>=8", "pytest-cov", "ruff", "mypy", "hypothesis"]
docs = ["mkdocs-material"]

[project.scripts]                    # creates a console command on install
robot-calibrate = "robot_tools.cli:main"

[project.entry-points."robot_tools.drivers"]   # plugin discovery group
serial = "robot_tools.drivers.serial:SerialDriver"

[project.urls]
Homepage = "https://example.com/robot-tools"
Issues = "https://example.com/robot-tools/issues"

[tool.hatch.build.targets.wheel]
packages = ["src/robot_tools"]

[tool.pytest.ini_options]
addopts = "-ra --strict-markers"
markers = ["hardware: needs a physical device"]

[tool.ruff]
line-length = 100

[tool.mypy]
strict = true
```

**Key Points**

- `[project]` is the standard metadata table (PEP 621). Fields can be declared `dynamic` when the backend computes them (for example the version from git tags with `hatch-vcs` or `setuptools-scm`).
- **Extras vs dependency groups:** extras become part of the published metadata (`pip install robot-tools[viz]`). Dependency groups (`[dependency-groups]`) are local development lists that are not published. Support for them in installers depends on version. `uv` supports them directly, and recent `pip` releases can install a group with `--group` (verify on your version).
- **Entry points** allow plugin discovery through `importlib.metadata`, which fits hardware driver registries:

```python
from importlib.metadata import entry_points

def load_drivers() -> dict[str, type]:
    eps = entry_points(group="robot_tools.drivers")   # 3.10+ selection API
    return {ep.name: ep.load() for ep in eps}
```

- Use the **`src/` layout** (`src/robot_tools/...`) so that tests run against the installed package and not against the working directory by accident.
- Ship a `py.typed` marker file inside the package so that type checkers treat the package as typed.
- The `requires-python` field is enforced by installers and used by resolvers, so set it deliberately.

#### Build backends

| Backend | Good for | Notes |
| --- | --- | --- |
| `hatchling` | Pure-Python projects | Modern defaults, plugin system, simple config |
| `setuptools` | Legacy and mixed projects, C extensions via `setup.py` | Most widely supported; `pyproject.toml` config is supported in current versions |
| `flit-core` | Tiny pure-Python packages | Minimal |
| `pdm-backend`, `poetry-core` | Projects using PDM or Poetry | Tied to those tools' conventions |
| `scikit-build-core` | C++ extensions built with CMake (pybind11, nanobind) | Integrates CMake and Ninja with wheel building |
| `meson-python` | Extensions built with Meson | Used by the scientific Python stack |
| `maturin` | Rust extensions (PyO3) | Produces wheels for Rust code |

**Compiled extension example (scikit-build-core with nanobind):**

```toml
[build-system]
requires = ["scikit-build-core>=0.10", "nanobind>=2.0"]
build-backend = "scikit_build_core.build"

[project]
name = "robotkit"
version = "0.1.0"
requires-python = ">=3.9"
dependencies = ["numpy"]

[tool.scikit-build]
cmake.build-type = "Release"
wheel.packages = ["python/robotkit"]
# wheel.py-api = "cp312"      # stable ABI wheel for CPython 3.12+ (nanobind option, version dependent)
```

### Building, Versioning, and Publishing

```bash
python -m pip install build twine
python -m build                    # creates dist/*.tar.gz and dist/*.whl in an isolated build env
python -m twine check dist/*       # validate metadata and README rendering
python -m twine upload --repository testpypi dist/*
```

With uv:

```bash
uv build
uv publish        # supports token or trusted publishing; verify options on your version
```

**Versioning practice**

- Follow **semantic versioning** for libraries: PATCH for fixes, MINOR for backward-compatible additions, MAJOR for breaking changes.
- Derive the version from git tags (`hatch-vcs`, `setuptools-scm`) to avoid mismatched tags and metadata.
- Use pre-release and local version identifiers (`1.2.0rc1`, `1.2.0+gitabc123`) for testing builds.

**Publishing security**

- Prefer **Trusted Publishing** (OpenID Connect between your CI and the index) over long-lived API tokens where the index supports it.
- Enable two-factor authentication on the index account.
- Use a **private index** (Artifactory, devpi, a cloud registry) for internal robot packages, and configure index priority carefully to avoid **dependency confusion**, where a public package with the same name as an internal one is installed by mistake.

**Wheels for many platforms**

- **manylinux** wheels target a baseline glibc so that one wheel runs across many Linux distributions. `auditwheel repair` checks compliance and bundles external shared libraries.
- **`cibuildwheel`** builds wheels across Linux, macOS, and Windows in CI, including ARM (aarch64) via emulation or native runners.
- **abi3 (stable ABI)** wheels work across several CPython versions, at some cost in features and speed.
- **musllinux** targets Alpine and other musl libc systems. Many scientific wheels are unavailable there, which is a frequent reason to avoid Alpine-based images for numerical robotics code.

### uv

`uv` is a single binary that replaces several separate tools: `pip`, `pip-tools`, `virtualenv`, `pipx`, `pyenv`-style interpreter installers, and much of what Poetry or PDM do for projects. Vendor benchmarks report large speedups over pip for resolution and installation, and results depend on cache state, network, and project. [Inference: gains are largest for cold installs of many packages and for repeated environment creation from a warm cache.]

#### Installation

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh    # standalone installer (review scripts before piping to a shell)
pipx install uv                                     # or via pipx
pip install uv                                      # or into an existing environment
uv --version
uv self update                                      # for standalone installs
```

Pin the uv version in CI and Docker builds. Lockfile format and some behaviors evolve between releases.

#### Project workflow

```bash
uv init robot-tools --package       # creates pyproject.toml, src layout, and .python-version
cd robot-tools
uv add numpy scipy pyyaml           # edits [project.dependencies], resolves, updates uv.lock, syncs .venv
uv add --dev pytest ruff mypy       # adds to the dev dependency group
uv add --optional viz matplotlib    # adds to an extra
uv remove scipy
uv lock                             # re-resolve and write uv.lock
uv sync                             # make .venv match uv.lock (installs the project editable)
uv run pytest                       # run a command inside the project environment
uv run python -m robot_tools.cli --help
uv tree                             # dependency tree
uv lock --upgrade-package numpy     # upgrade one package within constraints
uv lock --upgrade                   # upgrade everything within constraints
```

**Locked and frozen installs**

```bash
uv sync --locked      # fail if uv.lock is out of date with pyproject.toml (use in CI)
uv sync --frozen      # install exactly uv.lock without checking for staleness
uv sync --no-dev      # production install without development groups
uv sync --extra viz   # include an extra
```

**Key Points**

- `uv.lock` is a **universal** (cross-platform) lockfile: one file records resolutions for multiple platforms and Python versions declared by `requires-python` and environment markers. Commit it to version control.
- `uv run` automatically creates or updates the project environment before running, so a fresh clone needs only `uv run <command>`.
- `uv sync --locked` in CI catches a forgotten lockfile update. `--frozen` skips that check, so use it when you deliberately trust the file.

#### Managing Python versions

```bash
uv python list                   # available and installed interpreters
uv python install 3.12           # downloads a managed CPython build
uv python pin 3.12               # writes .python-version
uv venv --python 3.11            # create a venv with a specific version
uv run --python 3.13 pytest      # test on another version without changing the project
```

uv-managed interpreters come from prebuilt standalone distributions. They are convenient for developer machines and CI. On production robots, verify that the target OS, libc, and architecture are supported, or pin to a system interpreter with `--python /usr/bin/python3` or a container image.

#### The pip-compatible interface

```bash
uv venv
uv pip install -r requirements.txt
uv pip compile requirements.in -o requirements.txt --generate-hashes
uv pip sync requirements.txt
uv pip install -e ".[dev]"
```

This interface drops into existing pip workflows with minimal change. Behavior is close to pip's but has documented differences (for example default index strategy and how resolution across indexes is handled), so verify against the uv documentation.

#### Tools and scripts

```bash
uvx ruff check .                       # run a tool in a temporary isolated environment (alias for uv tool run)
uv tool install ruff                   # persistent, isolated tool installation
uv tool list
uv run --with rich python demo.py      # add a dependency for a single run
```

**Single-file scripts with inline metadata (PEP 723)** are useful for lab utilities and one-off robot diagnostics:

```python
# /// script
# requires-python = ">=3.10"
# dependencies = [
#     "pyserial>=3.5",
#     "numpy>=1.26",
# ]
# ///
import serial
import numpy as np

with serial.Serial("/dev/ttyUSB0", 115200, timeout=0.5) as port:
    data = np.frombuffer(port.read(64), dtype=np.uint8)
    print(data.mean())
```

```bash
uv run read_port.py        # resolves and creates a cached environment on the fly
uv add --script read_port.py "scipy>=1.11"    # edits the inline block
```

#### Sources, indexes, and workspaces

```toml
[tool.uv.sources]
robot-msgs = { path = "../robot-msgs", editable = true }         # local path dependency
internal-lib = { git = "https://example.com/team/internal-lib.git", tag = "v1.4.0" }
torch = { index = "pytorch-cu121" }                                # route a package to a specific index

[[tool.uv.index]]
name = "pytorch-cu121"
url = "https://download.pytorch.org/whl/cu121"
explicit = true                                                    # only used for packages that name it

[tool.uv.workspace]
members = ["packages/*"]                                           # monorepo: several packages, one lockfile
```

- A **workspace** manages multiple packages (for example `robot-msgs`, `robot-control`, `robot-vision`) in one repository with a single shared lockfile and consistent versions.
- Index URLs for accelerator builds (CUDA versions) change over time, so copy the current URL from the vendor's install page.
- Do not put credentials in `pyproject.toml`. Use environment variables or a keyring for private index authentication.

#### Docker with uv

```dockerfile
FROM python:3.12-slim AS build
# Example tag: pin to a version you have tested
COPY --from=ghcr.io/astral-sh/uv:0.8 /uv /uvx /bin/
WORKDIR /app
ENV UV_LINK_MODE=copy UV_COMPILE_BYTECODE=1
# Install dependencies first for layer caching
COPY pyproject.toml uv.lock ./
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --locked --no-install-project --no-dev
COPY src ./src
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --locked --no-dev

FROM python:3.12-slim
WORKDIR /app
COPY --from=build /app/.venv /app/.venv
ENV PATH="/app/.venv/bin:$PATH"
CMD ["robot-calibrate", "--help"]
```

The two-step sync separates the slow dependency layer (rebuilt only when `pyproject.toml` or `uv.lock` change) from the fast source layer. The runtime image contains only the finished `.venv`, and both stages must use the same base Python minor version and OS.

### Conda and the Conda Ecosystem

**Conda** is a cross-platform package and environment manager whose packages are *language-agnostic binaries*. A conda environment can contain the Python interpreter itself, compiled libraries (OpenCV, HDF5, CUDA toolkit components), and non-Python tools. Environments are isolated directories with their own prefix.

| Tool | Description |
| --- | --- |
| **conda** | Reference manager. Uses the libmamba solver by default in current releases |
| **Miniforge** | Minimal installer preconfigured for the community `conda-forge` channel |
| **Mamba / Micromamba** | Fast C++ reimplementations. Micromamba is a single static binary suited to CI and containers |
| **Pixi** | Project-oriented manager with a lockfile (`pixi.lock`), conda-forge packages, and PyPI packages resolved through uv |
| **conda-lock** | Generates multi-platform lockfiles from `environment.yml` |
| **RoboStack** | Distributes ROS packages through conda channels for Linux, macOS, and Windows |

**Channels** are package repositories. `conda-forge` is a large community channel. Anaconda's `defaults` channel is governed by Anaconda's terms of service, which can require a paid license for some organizations, so check the current terms and consider Miniforge with conda-forge only.

```yaml
# environment.yml
name: robot-env
channels:
  - conda-forge
dependencies:
  - python=3.11
  - numpy>=1.26
  - scipy
  - opencv
  - pytorch            # variant selection depends on platform and CUDA support
  - pip
  - pip:
      - pyserial>=3.5  # PyPI-only packages go last
```

```bash
conda config --set channel_priority strict      # avoid mixing incompatible channels
conda env create -f environment.yml
conda activate robot-env
conda list --explicit > spec-file.txt           # exact URLs for one platform
conda env export --from-history > environment.yml   # only explicitly requested packages
conda install -c conda-forge ffmpeg
conda deactivate
conda env remove -n robot-env
```

```bash
# Micromamba in CI or containers
micromamba create -y -n robot-env -f environment.yml
micromamba run -n robot-env pytest
```

**Pixi example**

```toml
# pixi.toml (or [tool.pixi.*] inside pyproject.toml)
[project]
name = "robot-tools"
channels = ["conda-forge"]
platforms = ["linux-64", "linux-aarch64", "osx-arm64"]

[dependencies]
python = "3.11.*"
numpy = ">=1.26"
opencv = "*"

[pypi-dependencies]
robot-tools = { path = ".", editable = true }

[tasks]
test = "pytest"
```

```bash
pixi install         # resolve and create the environment, write pixi.lock
pixi run test
pixi add scipy
```

**Mixing pip inside conda**

1. Install everything possible with conda first.
2. Run pip last, and only for packages missing from conda channels.
3. Avoid going back to conda after pip has modified the environment, since conda is not aware of pip's changes and may produce an inconsistent state.
4. Prefer `pip install --no-deps` for packages whose dependencies conda already provides, then run `pip check`.

**When conda-based tools are the better choice**

- Native dependencies matter: CUDA, cuDNN, GDAL, HDF5, FFmpeg, PCL, OpenCV builds with specific options.
- You need consistent binaries on Windows and macOS where wheels for a given package are missing.
- You want ROS and Python in one managed environment (RoboStack) without root access or a system installation.
- Your team already uses conda for data science and simulation.

**When plain PyPI tooling is the better choice**

- Dependencies are all available as wheels.
- You want the smallest environments and fastest installs for services and containers.
- You publish libraries to PyPI. Conda is a consumer channel, and PyPI metadata remains the source of truth.

### Tool Comparison

| Capability | `venv` + pip | pip-tools | `uv` | Conda / Mamba | Pixi |
| --- | --- | --- | --- | --- | --- |
| Creates isolated environments | Yes | (uses venv) | Yes | Yes | Yes |
| Installs Python interpreters | No | No | Yes | Yes | Yes |
| Native (non-Python) libraries | No | No | No | Yes | Yes |
| Lockfile | No (`freeze` only) | Yes (`requirements.txt`) | Yes (`uv.lock`) | Via `conda-lock` or explicit specs | Yes (`pixi.lock`) |
| Cross-platform lock | No | Per-platform | Yes (universal) | Via `conda-lock` | Yes |
| Project and dependency editing | Manual | Manual | `uv add`, `uv remove` | Manual (`environment.yml`) | `pixi add` |
| Runs one-off tools | via `pipx` | No | `uvx` | No | tasks |
| Builds and publishes packages | via `build`, `twine` | No | `uv build`, `uv publish` | `conda-build`, `rattler-build` | Limited |
| Installation speed | Baseline | Baseline | Typically much faster (vendor-reported) | Fast with libmamba | Fast |

### Robotics-Specific Guidance

#### Reproducibility across dev, CI, and robot

- Choose one **source of truth** for dependency resolution (`uv.lock` or `pixi.lock`), commit it, and install from it with a "fail if stale" flag in CI.
- Record the **whole stack**: Python version, OS image, CPU architecture, GPU driver and CUDA version, and system libraries. A lockfile of Python packages cannot describe those on its own, so containers or conda packages fill the gap.
- Build the **deployment artifact** (a wheel, a container image, or a wheelhouse plus lockfile) in CI, and deploy that artifact to the robot. Avoid resolving dependencies on the robot at boot.

#### ROS 2 interplay

- ROS 2 Python nodes usually run under the system interpreter that the ROS installation targets. Treat the ROS-provided packages as part of the environment and avoid overriding them.
- Options in order of increasing isolation: (1) install extra pure-Python dependencies with `rosdep` and apt, (2) use a `--system-site-packages` venv, (3) run in a container from a ROS base image, (4) use RoboStack with conda or Pixi.
- Python ROS packages (`ament_python`) have traditionally used `setup.py` and `setup.cfg`, and support for `pyproject.toml` in the ROS build tooling depends on the ROS and `colcon` versions. Check the current documentation for your distribution before migrating.
- `rosdep` maps declared dependency keys to apt or pip packages. Use it for ROS-managed dependency installation, and use `pyproject.toml` for libraries that are independent of ROS.

#### Compiled dependencies and ARM

- Prefer packages that publish **wheels for your target** (for example `manylinux_2_28_aarch64`). A missing wheel triggers a source build that needs a compiler, headers, and often several minutes to hours on a small board.
- On NVIDIA Jetson and similar boards, GPU-enabled builds of PyTorch and related libraries come from vendor-specific indexes or containers, and versions must match the installed JetPack or driver stack. Follow the vendor's documentation for the exact index and version.
- Cross-build wheels in CI (cibuildwheel, QEMU, or native ARM runners) and publish them to a private index or wheelhouse.
- Pin `numpy` and other ABI-sensitive packages together: a compiled extension built against one NumPy major version may not import under another.

#### Security and supply chain

- Use **hash-checked** installs (`--require-hashes`, or uv's lockfile hashes) for production images.
- Scan dependencies with tools such as `pip-audit` and generate an **SBOM** (Software Bill of Materials) in formats such as CycloneDX or SPDX for regulated deployments.
- Restrict indexes: use `explicit` index routing or a proxy that mirrors approved packages, and never let an internal package name resolve on a public index by default.
- Do not run `pip install` from unreviewed URLs or `curl | sh` installers on a production robot.

### CI Example

```yaml
# .github/workflows/ci.yml
name: ci
on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        python-version: ["3.10", "3.11", "3.12"]
    steps:
      - uses: actions/checkout@v4
      - uses: astral-sh/setup-uv@v6        # check the current major version; pin by commit SHA for supply-chain safety
        with:
          enable-cache: true
      - run: uv python install ${{ matrix.python-version }}
      - run: uv sync --locked --python ${{ matrix.python-version }}
      - run: uv run ruff check .
      - run: uv run mypy src
      - run: uv run pytest -q -m "not hardware"

  build:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: astral-sh/setup-uv@v6
      - run: uv build
      - uses: actions/upload-artifact@v4
        with:
          name: dist
          path: dist/
```

The same structure works with pip: create a venv, run `pip install --require-hashes -r requirements.txt`, then run the checks. Cache the package cache keyed on the lockfile hash, not on wall-clock time.

### Worked Example: A Reproducible Robotics Project

**Layout**

```plaintext
robot-tools/
├── pyproject.toml
├── uv.lock
├── .python-version
├── README.md
├── src/
│   └── robot_tools/
│       ├── __init__.py
│       ├── py.typed
│       ├── kinematics.py
│       └── cli.py
└── tests/
    └── test_kinematics.py
```

**`src/robot_tools/kinematics.py`**

```python
from __future__ import annotations

import numpy as np
from numpy.typing import NDArray


def fk_2link(l1: float, l2: float, q: NDArray[np.float64]) -> NDArray[np.float64]:
    """Planar 2-link forward kinematics. q has shape (N, 2) in radians."""
    if l1 <= 0 or l2 <= 0:
        raise ValueError("link lengths must be positive")
    a, b = q[:, 0], q[:, 1]
    x = l1 * np.cos(a) + l2 * np.cos(a + b)
    y = l1 * np.sin(a) + l2 * np.sin(a + b)
    return np.stack([x, y], axis=1)
```

**`src/robot_tools/cli.py`**

```python
from __future__ import annotations

import argparse

import numpy as np

from robot_tools.kinematics import fk_2link


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(prog="robot-calibrate")
    p.add_argument("--l1", type=float, default=1.0)
    p.add_argument("--l2", type=float, default=1.0)
    args = p.parse_args(argv)
    print(fk_2link(args.l1, args.l2, np.zeros((1, 2))))
    return 0
```

**Commands from a fresh clone**

```bash
git clone https://example.com/robot-tools.git && cd robot-tools
uv sync --locked            # creates .venv with the exact locked versions
uv run robot-calibrate --l1 0.5 --l2 0.3
uv run pytest -q
uv build                    # wheel and sdist in dist/
```

**Output**

```plaintext
[[0.8 0. ]]
```

**Equivalent with pip and venv only**

```bash
python3 -m venv .venv && source .venv/bin/activate
python -m pip install --require-hashes -r requirements.txt    # compiled earlier by pip-compile --generate-hashes
python -m pip install --no-deps -e .
robot-calibrate --l1 0.5 --l2 0.3
```

**Deploying to an offline robot**

```bash
# CI, on a machine matching the robot's OS/arch/Python:
uv export --format requirements-txt --no-dev -o requirements.txt   # pinned, with hashes by default
python -m pip download -r requirements.txt -d wheelhouse/ --only-binary=:all:
python -m build --wheel -o wheelhouse/
tar czf robot-tools-bundle.tar.gz wheelhouse requirements.txt

# On the robot:
python3 -m venv /opt/robot/venv
/opt/robot/venv/bin/python -m pip install --no-index --find-links wheelhouse -r requirements.txt
/opt/robot/venv/bin/python -m pip install --no-index --find-links wheelhouse --no-deps robot-tools
```

Export flags and hash behavior vary between uv versions, so confirm the generated file before relying on it.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| `externally-managed-environment` | System Python protected by PEP 668 | Use a venv, `uv`, or `pipx` |
| `ModuleNotFoundError` after install | Installed into a different interpreter | Use `python -m pip`, check `which python` and `sys.executable` |
| Build fails with "Failed building wheel" | No wheel for your platform, missing compiler or headers | Use a supported Python version, install build tools, or use conda-forge binaries |
| `ImportError: numpy.core.multiarray failed to import` | Extension built against a different NumPy ABI | Reinstall with consistent, pinned NumPy and dependent packages |
| Different results on laptop and robot | Different resolved versions | Install from a lockfile with `--locked` or `--require-hashes` |
| `ResolutionImpossible` or "no solution found" | Conflicting version constraints | Inspect with `uv tree` or `pip install -v`, loosen ranges, check `requires-python` |
| ROS package not importable in venv | Isolated venv cannot see system packages | Use `--system-site-packages` or a ROS-aware container |
| `libGL.so.1` or `libusb` not found | Missing OS-level shared library | Install via apt in the image, or use conda packages, or a `-headless` variant such as `opencv-python-headless` |
| Slow install on ARM board | Building from source | Prebuild wheels in CI and ship a wheelhouse |
| Lockfile churn in pull requests | Different tool versions regenerate files | Pin the tool version, regenerate in CI or with a single documented command |
| Conda environment breaks after `pip install` | pip overwrote conda-managed files | Install with conda first, pip last, use `pip check`, rebuild from spec |

### Design Guidance

1. **Declare intent in `pyproject.toml`**, and generate exact versions into a committed lockfile.
2. **Use the `src/` layout**, a `py.typed` marker, console `scripts`, and entry points for plugins.
3. **Set `requires-python` and test on every supported minor version** in CI.
4. **Separate runtime, optional, and development dependencies** using dependencies, extras, and dependency groups.
5. **Pin the toolchain**: uv, pip, build backend, and base image versions.
6. **Choose the environment tool by dependency type**: PyPI wheels only, use uv or pip. Native libraries or ROS in one manager, use Conda, Pixi, or RoboStack.
7. **Ship artifacts, not instructions**: build a wheel, container image, or wheelhouse in CI and deploy the identical artifact.
8. **Use hashes and audits** for production and safety-relevant software.
9. **Never modify the system Python.** Isolate with venv, uv, conda, or containers.
10. **Document the one-command bootstrap** (`uv sync --locked`, `pixi install`, or `make setup`) in the README and test it in CI from a clean checkout.

### Common Pitfalls

1. **Committing `.venv/` or copying a venv** between machines. Recreate from the lockfile.
2. **Treating `pip freeze` as a lock strategy.** It captures the local machine's transitive set, including unrelated packages, with no platform markers or hashes.
3. **Unpinned production dependencies**, causing a robot to behave differently after a routine redeploy.
4. **Over-tight pins in libraries**, which make them impossible to install alongside other packages. Use lower bounds and sensible upper bounds.
5. **Mixing `conda install` and `pip install` repeatedly** in one environment.
6. **Global `sudo pip install`** or `--break-system-packages`, which can break OS tools that depend on system Python packages.
7. **Forgetting the package data**: non-Python files (calibration YAMLs, meshes) must be included through backend configuration, or they will be missing from the wheel.
8. **Testing against the working directory instead of the installed package** because of a flat layout. The `src/` layout avoids this.
9. **Ignoring ABI and architecture**: wheels built on x86-64 do not run on aarch64, and musl wheels differ from glibc wheels.
10. **Leaking credentials** in `pyproject.toml`, `requirements.txt`, or Docker layers (index URLs with tokens). Use secret mounts and environment variables.
11. **Not testing the built wheel.** Tests that import from the source tree can pass while the wheel is missing modules. Install the built wheel into a clean environment in CI and run a smoke test.
12. **Dependency confusion** when a private package name also exists on a public index.
13. **Assuming tool flags are stable.** Fast-moving tools (uv, Pixi, `pip` dependency-group support) add and change options, so re-check the documentation when upgrading.

**Conclusion**

Reliable Python delivery for robotics rests on a small set of habits: describe the project declaratively in `pyproject.toml`, isolate every environment (venv, uv-managed, conda, or container), resolve dependencies once into a committed lockfile, build artifacts in CI, and deploy those artifacts unchanged to robots. `uv` provides a fast, unified workflow for PyPI-based projects, including interpreter management and universal lockfiles. Conda-family tools are the right choice when native libraries, CUDA, or ROS must be managed alongside Python. The plain `venv` and `pip` pair remains a dependable baseline, especially with hash-checked, offline installs. Whichever tools you choose, pin their versions, verify behavior on the actual target hardware, and treat reproducibility as a tested property of the build pipeline rather than an assumption.

**Related Topics**

- PEP 517, 518, 621, 639, 668, 723, and 735 and the Python Packaging User Guide
- `scikit-build-core`, `meson-python`, and `maturin` for compiled extensions
- `cibuildwheel`, `auditwheel`, and manylinux/musllinux wheel policies
- Private indexes, mirrors, and dependency-confusion defenses
- `pip-audit`, SBOM generation (CycloneDX, SPDX), and SLSA provenance
- Trusted Publishing and signed releases
- RoboStack and ROS 2 packaging with `ament_python`, `colcon`, and `rosdep`
- Docker and Dev Containers for robotics development environments
- Nix and Guix for fully reproducible system-level environments
- Poetry, PDM, and Hatch as alternative project managers
- GPU dependency management: CUDA toolkit versions, PyTorch index URLs, and Jetson-specific stacks