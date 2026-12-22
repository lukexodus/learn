## Numerical Libraries: Eigen, BLAS and Sparse Solvers


### Introduction

Nearly every layer of a robotics software stack reduces to numerical linear algebra: kinematics compose $4 \times 4$ homogeneous transforms, state estimators propagate covariance matrices, trajectory optimizers solve structured least-squares problems, SLAM back-ends factor large sparse systems, and perception pipelines multiply dense matrices on every frame. The choice and use of numerical libraries therefore determines both the **correctness** (conditioning, stability) and the **timing** (latency, determinism) of the whole system.

Three library families dominate native robotics code:

| Family | Role | Typical examples |
| --- | --- | --- |
| **Template expression libraries** | Ergonomic, type-safe C++ linear algebra with compile-time sizing | Eigen, Blaze, Armadillo, xtensor |
| **BLAS / LAPACK implementations** | Standardized low-level kernels and dense factorizations | OpenBLAS, Intel oneMKL, BLIS, ATLAS, Apple Accelerate, reference BLAS/LAPACK |
| **Sparse direct and iterative solvers** | Large systems with mostly zero entries | SuiteSparse (CHOLMOD, KLU, SPQR, UMFPACK), Eigen Sparse modules, Intel MKL PARDISO, Ceres, g2o, GTSAM back-ends |

**Key Points**

- **Eigen** is a header-only C++ template library that offers fixed-size and dynamic-size matrices, expression templates, decompositions, and a sparse module. It is widely used in ROS, MoveIt, Pinocchio, GTSAM, Ceres, and many other robotics projects.
- **BLAS** (Basic Linear Algebra Subprograms) is a *specification* of vector and matrix kernels in three levels. Implementations differ in speed by large factors, but the API is stable, so the implementation can be swapped without code changes.
- **LAPACK** builds dense factorizations (LU, Cholesky, QR, SVD, eigenvalue solvers) on top of BLAS.
- **Sparse solvers** exploit structure: in robotics the dominant structure comes from graphs (poses and landmarks) and banded or block-banded problems (trajectory optimization), and they reduce memory and time dramatically compared with dense treatment.
- Performance figures depend heavily on the CPU, compiler flags, library versions, threading, and problem size. [Unverified] Any speedup number quoted without measurement on the target hardware should be treated as indicative only.

---

### Numerical Foundations

#### Floating-Point Arithmetic

Robotics code uses IEEE 754 binary floating point, normally `float` (32-bit) or `double` (64-bit). The **machine epsilon** $\varepsilon_{\text{mach}}$ is the gap between 1 and the next representable number:

| Type | Significand bits | $\varepsilon_{\text{mach}}$ (approx.) |
| --- | --- | --- |
| `float` | 24 | $1.19 \times 10^{-7}$ |
| `double` | 53 | $2.22 \times 10^{-16}$ |

Rounding errors accumulate, and operations such as subtraction of nearly equal numbers (**catastrophic cancellation**) amplify relative error.

#### Conditioning and Stability

The **condition number** of a matrix $A$ in the 2-norm is

$$\kappa(A) = \lVert A \rVert_2 \, \lVert A^{-1} \rVert_2 = \frac{\sigma_{\max}(A)}{\sigma_{\min}(A)}$$

where $\sigma$ denotes singular values. For a linear system $Ax = b$, a relative perturbation in $b$ can be amplified by up to $\kappa(A)$ in the solution:

$$\frac{\lVert \delta x \rVert}{\lVert x \rVert} \lesssim \kappa(A)\,\frac{\lVert \delta b \rVert}{\lVert b \rVert}$$

As a rule of thumb, one loses about $\log_{10} \kappa(A)$ decimal digits of accuracy. With `double`, a system with $\kappa \approx 10^{10}$ retains roughly 6 reliable digits, and with `float` it retains almost none.

**Normal equations squared conditioning.** For least squares $\min_x \lVert Ax - b \rVert_2$, forming $A^\top A$ squares the condition number:

$$\kappa(A^\top A) = \kappa(A)^2$$

This is why QR or SVD is preferred over the normal equations when $A$ is ill-conditioned, and why Cholesky on $A^\top A$ should be used only when $A$ is well-conditioned or when the speed gain is essential and validated.

A **stable algorithm** produces results that are the exact answers to slightly perturbed problems. Whether a given method is stable or fast enough depends on the problem, so the usual tradeoff is as follows:

| Method (least squares) | Cost (dense $m \times n$, $m \ge n$) | Robustness |
| --- | --- | --- |
| Normal equations + Cholesky | $\approx m n^2 + n^3/3$ | Fastest, squares conditioning |
| QR (Householder) | $\approx 2 m n^2 - \tfrac{2}{3} n^3$ | Good general-purpose choice |
| Column-pivoted QR | Slightly more than QR | Handles rank deficiency |
| SVD | $\approx 4 m n^2 + 8 n^3$ (order of magnitude) | Most robust, slowest, reveals rank |

Cost constants vary with algorithm variants and are approximate.

---

### BLAS and LAPACK

#### BLAS Levels

BLAS defines three levels, distinguished by arithmetic intensity (floating-point operations per byte moved).

| Level | Operations | Examples | Work vs. data | Performance character |
| --- | --- | --- | --- | --- |
| **Level 1** | Vector-vector, $O(n)$ | `axpy` ($y \leftarrow \alpha x + y$), `dot`, `nrm2`, `scal` | $O(n)$ work on $O(n)$ data | Memory-bound |
| **Level 2** | Matrix-vector, $O(n^2)$ | `gemv`, `trsv`, `ger` | $O(n^2)$ work on $O(n^2)$ data | Memory-bound |
| **Level 3** | Matrix-matrix, $O(n^3)$ | `gemm`, `trsm`, `syrk` | $O(n^3)$ work on $O(n^2)$ data | Compute-bound; cache blocking pays off |

The general matrix multiply is the central kernel:

$$C \leftarrow \alpha\, \operatorname{op}(A)\,\operatorname{op}(B) + \beta\, C$$

where $\operatorname{op}(X)$ is $X$, $X^\top$, or $X^H$. Its arithmetic intensity grows with matrix size, which lets optimized implementations approach a large fraction of peak hardware throughput. High-performance libraries achieve this with **cache blocking**, **register tiling**, **SIMD vectorization**, and **multithreading**.

**Naming convention.** Routine names start with a precision prefix: `s` (single), `d` (double), `c` (complex single), `z` (complex double). Examples: `sgemm`, `dgemm`, `dpotrf`.

#### Storage Order and Leading Dimension

BLAS and LAPACK originate in Fortran and assume **column-major** storage. C interfaces (CBLAS, LAPACKE) accept an order flag.

```plaintext
Matrix A (3x3):        Column-major memory:     Row-major memory:
 a11 a12 a13           a11 a21 a31 a12 ...      a11 a12 a13 a21 ...
 a21 a22 a23
 a31 a32 a33
```

The **leading dimension** (`lda`) is the stride between consecutive columns (column-major) in memory, which is at least the number of rows. It allows operating on a sub-block of a larger array without copying.

#### Calling CBLAS Directly

```cpp
#include <cblas.h>
#include <vector>

int main() {
    const int m = 3, n = 2, k = 4;
    std::vector<double> A(m * k, 1.0);   // m x k, row-major
    std::vector<double> B(k * n, 2.0);   // k x n, row-major
    std::vector<double> C(m * n, 0.0);   // m x n, row-major

    // C = 1.0 * A * B + 0.0 * C
    cblas_dgemm(CblasRowMajor, CblasNoTrans, CblasNoTrans,
                m, n, k,
                1.0, A.data(), k,        // lda = k for row-major A
                     B.data(), n,        // ldb = n
                0.0, C.data(), n);       // ldc = n
}
```

Every entry of `C` equals $1.0 \times 2.0 \times 4 = 8.0$.

#### LAPACK Dense Routines

| Task | Routine family | Notes |
| --- | --- | --- |
| General linear solve | `gesv` (LU with partial pivoting) | $\approx \tfrac{2}{3}n^3$ flops |
| SPD linear solve | `posv`, `potrf` + `potrs` (Cholesky) | $\approx \tfrac{1}{3}n^3$ flops; fails if not positive definite |
| Least squares | `gels` (QR/LQ), `gelsy` (pivoted QR), `gelsd` (SVD) | `gelsd` handles rank deficiency |
| Eigenvalues (symmetric) | `syev`, `syevd` | Real eigenvalues, orthonormal eigenvectors |
| Eigenvalues (general) | `geev` | May be complex |
| SVD | `gesvd`, `gesdd` | `gesdd` divide-and-conquer is often faster |

#### BLAS/LAPACK Implementations

| Implementation | Notes |
| --- | --- |
| **Reference BLAS/LAPACK** (Netlib) | Correct and portable, not optimized |
| **OpenBLAS** | Open source, hand-tuned kernels for many architectures, based on GotoBLAS2 |
| **BLIS** | Framework with a small set of micro-kernels and an object API plus a BLAS compatibility layer |
| **Intel oneMKL** | Vendor-optimized for x86, includes sparse and FFT routines, free to use under Intel's licensing terms |
| **Apple Accelerate** | Platform library on macOS and iOS |
| **ATLAS** | Auto-tuned at build time, less common today |
| **cuBLAS / rocBLAS / clBLAST** | GPU implementations (NVIDIA, AMD, OpenCL) |
| **ARM Performance Libraries / NVPL** | Optimized for ARM servers and some embedded Linux platforms |

On Linux, the active implementation is commonly selectable through the alternatives system (for example `update-alternatives` on Debian-based distributions), and linking can be done against the generic `libblas`/`liblapack` interfaces. Exact packaging varies by distribution.

**Threading caution.** Multithreaded BLAS spawns its own thread pool. Inside an application that already uses threads (a ROS 2 multi-threaded executor, for example), oversubscription can inflate latency. Control it explicitly with environment variables such as `OPENBLAS_NUM_THREADS`, `MKL_NUM_THREADS`, or `OMP_NUM_THREADS`, and for real-time threads prefer single-threaded kernels.

---

### Eigen

#### Overview

Eigen is a C++ template library for linear algebra: matrices, vectors, numerical solvers, and related algorithms. It is **header-only** (no library to link for the core), supports **fixed-size** types resolved at compile time, uses **expression templates** to avoid temporaries, and vectorizes with SSE, AVX, AVX-512, NEON, and other instruction sets depending on compiler flags. It can optionally call BLAS/LAPACK/MKL for selected operations.

Eigen's module layout:

| Module header | Contents |
| --- | --- |
| `<Eigen/Core>` | Matrix and array classes, basic operations |
| `<Eigen/Dense>` | Core + LU, Cholesky, QR, SVD, Eigenvalues, Geometry |
| `<Eigen/Geometry>` | Rotations, quaternions, transforms (`Isometry3d`, `Affine3d`) |
| `<Eigen/Sparse>` | Sparse matrices and sparse solvers |
| `<Eigen/Eigenvalues>` | Eigen and generalized eigen solvers |
| `<unsupported/Eigen/...>` | Community modules: `MatrixFunctions`, `AutoDiff`, `Splines`, `Tensor`, `NonLinearOptimization`, and others |

#### Matrix Types and Template Parameters

The core type is

```cpp
Eigen::Matrix<Scalar, Rows, Cols, Options, MaxRows, MaxCols>
```

Common typedefs:

| Typedef | Meaning |
| --- | --- |
| `Eigen::Vector3d` | Fixed $3 \times 1$ of `double` |
| `Eigen::Matrix4d` | Fixed $4 \times 4$ of `double` |
| `Eigen::VectorXd` | Dynamic-size column vector of `double` |
| `Eigen::MatrixXd` | Dynamic-size matrix of `double` |
| `Eigen::Matrix<double, 6, Eigen::Dynamic>` | 6 rows, runtime column count (typical Jacobian) |
| `Eigen::Matrix<float, 3, 3, Eigen::RowMajor>` | Row-major storage |

**Storage order.** Eigen defaults to **column-major**, matching BLAS/LAPACK conventions. Mixing row-major and column-major operands is allowed but can trigger copies or slower paths.

**Fixed versus dynamic.**

| Aspect | Fixed-size | Dynamic-size |
| --- | --- | --- |
| Allocation | Stack (no heap), loops unrolled for small sizes | Heap |
| Real-time suitability | Excellent | Allocation on construction or resize |
| Recommended size range | Small (rule of thumb: up to about 16 elements for stack/unrolling benefit, and not much larger) | Any |
| Compile-time dimension checks | Yes | Runtime assertions in debug builds |

#### Basic Usage

```cpp
#include <Eigen/Dense>
#include <iostream>

int main() {
    using namespace Eigen;

    Vector3d p(1.0, 2.0, 3.0);
    Matrix3d R = AngleAxisd(M_PI / 2, Vector3d::UnitZ()).toRotationMatrix();

    Vector3d q = R * p;                       // rotate point
    double d   = (q - p).norm();              // Euclidean distance
    Vector3d c = p.cross(q);                  // cross product (fixed size 3 only)

    MatrixXd A = MatrixXd::Random(4, 4);
    VectorXd b = VectorXd::Ones(4);
    VectorXd x = A.colPivHouseholderQr().solve(b);

    std::cout << "residual: " << (A * x - b).norm() << "\n";
}
```

#### Rigid-Body Geometry

```cpp
#include <Eigen/Geometry>

Eigen::Isometry3d make_pose(const Eigen::Vector3d& t, const Eigen::Quaterniond& q) {
    Eigen::Isometry3d T = Eigen::Isometry3d::Identity();
    T.linear()      = q.normalized().toRotationMatrix();   // 3x3 rotation block
    T.translation() = t;                                   // 3x1 translation
    return T;
}

// Frame composition: world_T_tool = world_T_base * base_T_tool
Eigen::Isometry3d compose(const Eigen::Isometry3d& world_T_base,
                          const Eigen::Isometry3d& base_T_tool) {
    return world_T_base * base_T_tool;
}

// Inverse is cheap for rigid transforms
Eigen::Isometry3d inv = compose(a, b).inverse();
```

The homogeneous transform composition is

$${}^{A}T_{C} = {}^{A}T_{B}\,{}^{B}T_{C},\qquad
T = \begin{bmatrix} R & t \\ 0 & 1 \end{bmatrix},\qquad
T^{-1} = \begin{bmatrix} R^\top & -R^\top t \\ 0 & 1 \end{bmatrix}$$

Quaternion normalization matters: after repeated multiplications, floating-point drift makes a quaternion deviate from unit length, so renormalize periodically. Eigen's `Quaterniond` stores components internally in the order $(x, y, z, w)$ in memory, while its constructor takes `(w, x, y, z)`, which is a frequent source of integration bugs when exchanging data with other libraries.

#### Expression Templates and Lazy Evaluation

Writing `D = A + B + C` does not create two temporaries. Eigen builds a compile-time expression tree and evaluates it in one fused loop on assignment. This improves speed, but it introduces an **aliasing** hazard.

```cpp
Eigen::MatrixXd A = Eigen::MatrixXd::Random(3, 3);

A = A.transpose();            // ALIASING BUG: A is read while being overwritten
A = A.transpose().eval();     // correct: evaluate into a temporary first
A.transposeInPlace();         // correct: dedicated in-place operation
```

Matrix products are the exception. By default, Eigen assumes `C = A * B` may alias and evaluates the product into a temporary first for safety. If you know there is no aliasing, `C.noalias() = A * B;` skips the temporary and is faster.

```cpp
C.noalias() = A * B;          // no temporary for the product
C.noalias() += A.transpose() * B;
```

**The `auto` pitfall.** Storing an expression with `auto` keeps the expression object, which holds references to its operands. If the operands die or change, the result is wrong or undefined.

```cpp
auto e = A * B;               // e is an expression, NOT a matrix; may dangle later
Eigen::MatrixXd M = A * B;    // evaluates now
auto e2 = (A * B).eval();     // explicit evaluation, safe
```

#### Linear System Solvers in Eigen

| Decomposition | Class / call | Requirements | Speed | Accuracy | Rank-revealing |
| --- | --- | --- | --- | --- | --- |
| Partial-pivot LU | `partialPivLu()` | Invertible square | Fast | Good | No |
| Full-pivot LU | `fullPivLu()` | Any square | Slow | Very good | Yes |
| Cholesky (LLT) | `llt()` | Symmetric positive definite | Fastest | Good for well-conditioned SPD | No |
| Robust Cholesky (LDLT) | `ldlt()` | Symmetric positive or negative semi-definite | Fast | Good, handles semi-definite | Partially |
| Householder QR | `householderQr()` | Any | Fast | Good | No |
| Column-pivot QR | `colPivHouseholderQr()` | Any | Medium | Very good | Yes |
| Complete orthogonal | `completeOrthogonalDecomposition()` | Any | Medium | Very good | Yes (min-norm solution) |
| Bidiagonal SVD | `bdcSvd()` | Any | Medium to slow | Excellent | Yes |
| Jacobi SVD | `jacobiSvd()` | Small matrices | Slow | Excellent | Yes |

Eigen's documentation provides a comparison table of these decompositions, and the speed and accuracy ordering follows it. Exact timings depend on matrix size and hardware.

```cpp
// Solving J * dq = dx in the least-squares sense with damping (Levenberg-Marquardt style)
Eigen::VectorXd damped_ls(const Eigen::MatrixXd& J, const Eigen::VectorXd& dx, double lambda) {
    const int n = J.cols();
    Eigen::MatrixXd H = J.transpose() * J;
    H.diagonal().array() += lambda * lambda;           // add damping to the diagonal
    Eigen::VectorXd g = J.transpose() * dx;
    Eigen::LDLT<Eigen::MatrixXd> ldlt(H);
    if (ldlt.info() != Eigen::Success) return Eigen::VectorXd::Zero(n);
    return ldlt.solve(g);
}
```

Always check `info()` on a decomposition, and check the residual $\lVert Ax - b \rVert / \lVert b \rVert$ when the matrix could be singular or ill-conditioned.

**Damped least squares for inverse kinematics.** The damped pseudo-inverse used near singularities is

$$\Delta q = J^\top\left(J J^\top + \lambda^2 I\right)^{-1}\Delta x$$

which remains bounded as $\sigma_{\min}(J) \to 0$ at the cost of tracking error. The damping factor $\lambda$ trades accuracy against stability.

**SVD-based pseudo-inverse.**

```cpp
Eigen::MatrixXd pinv(const Eigen::MatrixXd& A, double tol = 1e-9) {
    Eigen::BDCSVD<Eigen::MatrixXd> svd(A, Eigen::ComputeThinU | Eigen::ComputeThinV);
    const auto& s = svd.singularValues();
    Eigen::VectorXd s_inv = (s.array() > tol * s(0)).select(s.array().inverse(), 0.0);
    return svd.matrixV() * s_inv.asDiagonal() * svd.matrixU().transpose();
}
```

Note that in recent Eigen releases the thin/full flags may be given as compile-time template options for fixed-size or performance-sensitive cases, and the exact SVD API has evolved between Eigen 3.3 and 3.4, so consult the installed version's documentation.

#### Memory Alignment and Fixed-Size Vectorizable Types

Eigen's vectorized fixed-size types (such as `Vector4d`, `Matrix4d`, `Vector2d`) historically required 16-byte (or 32-byte with AVX) aligned storage.

| Context | Guidance |
| --- | --- |
| C++17 or later with Eigen 3.4 | Over-aligned `new` is handled by the language, so most historical alignment problems are resolved |
| Pre-C++17 | Use `EIGEN_MAKE_ALIGNED_OPERATOR_NEW` in classes with fixed-size vectorizable members, and use `Eigen::aligned_allocator` for STL containers |
| Passing by value | Avoid; pass by `const&` |
| Static-size members in structs | Place fixed-size vectorizable members first and be mindful of struct layout |

Alignment violations in older toolchains could cause assertion failures at runtime, and the rules depend on compiler standard and Eigen version.

#### Map: Zero-Copy Views over Existing Memory

`Eigen::Map` wraps an external buffer (a ROS message array, a camera frame, a C array) as an Eigen object without copying.

```cpp
#include <Eigen/Dense>
#include <vector>

void normalize_columns(double* data, int rows, int cols) {
    Eigen::Map<Eigen::MatrixXd> M(data, rows, cols);   // no copy, column-major
    for (int j = 0; j < cols; ++j) M.col(j).normalize();
}

// Strided map: view every k-th element, or a row-major buffer
using RowMajorMat = Eigen::Matrix<double, Eigen::Dynamic, Eigen::Dynamic, Eigen::RowMajor>;
Eigen::Map<const RowMajorMat> view(const double* p, int r, int c) { return {p, r, c}; }
```

The mapped buffer must outlive the `Map`, and the layout (storage order and strides) must match what was declared.

#### Block Operations, Arrays, and Broadcasting

```cpp
Eigen::MatrixXd J(6, 7);
J.block<3, 7>(0, 0) = Jv;                  // fixed-size block, compile-time sized
J.bottomRows(3)     = Jw;                  // dynamic-size convenience
J.col(2).setZero();

Eigen::ArrayXd a = Eigen::ArrayXd::LinSpaced(5, 0.0, 1.0);
Eigen::ArrayXd b = a.sin() * a.square();   // coefficient-wise (Array), not matrix semantics

Eigen::MatrixXd P(3, 100);                 // 100 points as columns
Eigen::Vector3d centroid = P.rowwise().mean();
P.colwise() -= centroid;                   // subtract centroid from each column (broadcasting)
```

`Matrix` uses linear-algebra semantics (`*` is matrix product), while `Array` uses coefficient-wise semantics (`*` is element-wise). Convert with `.array()` and `.matrix()`.

#### Compile and Build Configuration

```cmake
cmake_minimum_required(VERSION 3.16)
project(nl_demo CXX)
set(CMAKE_CXX_STANDARD 17)

find_package(Eigen3 3.3 REQUIRED NO_MODULE)
add_executable(demo main.cpp)
target_link_libraries(demo PRIVATE Eigen3::Eigen)

# Release flags: Eigen performance depends strongly on optimization and SIMD flags
target_compile_options(demo PRIVATE
    $<$<CONFIG:Release>:-O3>
    $<$<CONFIG:Release>:-march=native>)   # not portable across machines
```

| Flag or macro | Effect |
| --- | --- |
| `-O2` or `-O3` | Required for good performance; debug builds can be dramatically slower |
| `-march=native` | Enables the host's SIMD (AVX2, AVX-512, NEON); binaries may not run on older CPUs |
| `-DNDEBUG` | Disables Eigen's runtime assertions (bounds, dimension checks) |
| `EIGEN_NO_MALLOC` | Triggers an assertion if Eigen allocates heap memory, useful for validating real-time sections |
| `EIGEN_USE_BLAS`, `EIGEN_USE_LAPACKE` | Route supported operations to an external BLAS or LAPACK |
| `EIGEN_USE_MKL_ALL` | Use Intel MKL where supported |
| `EIGEN_DONT_PARALLELIZE` | Disable Eigen's own OpenMP multithreading |

**Real-time use.** Combine fixed-size types, `noalias()`, preallocated dynamic matrices sized once at initialization, and `Eigen::internal::set_is_malloc_allowed(false)` (available when `EIGEN_RUNTIME_NO_MALLOC` is defined) to detect accidental allocations inside a control loop.

---

### Sparse Matrices and Solvers

#### Why Sparsity Matters

A matrix is **sparse** when most entries are zero. The **fill** of a matrix is its number of nonzeros (nnz), and the density is $\text{nnz} / (m n)$. Robotics produces sparse systems naturally:

| Problem | Source of sparsity |
| --- | --- |
| Pose-graph SLAM | Each constraint couples two poses, so the information matrix has one block per edge |
| Bundle adjustment | Each observation couples one camera and one landmark (arrow-shaped structure) |
| Trajectory optimization (direct collocation, MPC) | Dynamics couple only adjacent time steps (banded/block-banded) |
| Finite-element and mesh problems | Local stencils |
| Occupancy and graph algorithms | Adjacency matrices |

For a pose graph with $N$ poses of 6 degrees of freedom and bounded degree, the dense $6N \times 6N$ information matrix stores $36N^2$ values, while the sparse form stores $O(N)$ blocks. At $N = 10^5$ the dense form needs roughly $36 \times 10^{10}$ entries (about 2.9 TB in `double`), which is infeasible, whereas the sparse form is easily tractable.

#### Sparse Storage Formats

| Format | Structure | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **COO** (coordinate / triplet) | Lists of `(row, col, value)` | Easy to build, accepts duplicates (summed) | Slow arithmetic, no random access |
| **CSR** (compressed sparse row) | `values`, `col_indices`, `row_ptr` | Fast row access, fast `A*x` | Slow column access and insertion |
| **CSC** (compressed sparse column) | `values`, `row_indices`, `col_ptr` | Fast column access, standard for direct solvers | Slow row access |
| **BSR / block formats** | Dense blocks as units | Cache-efficient for block structure (such as $6 \times 6$ pose blocks) | Fixed block size |
| **DIA / banded** | Diagonals stored as vectors | Very compact for banded problems | Only suits banded structure |

Worked CSC example for

$$A = \begin{bmatrix} 5 & 0 & 0 \\ 0 & 8 & 3 \\ 6 & 0 & 4 \end{bmatrix}$$

```plaintext
values      = [5, 6, 8, 3, 4]      // nonzeros listed column by column
row_indices = [0, 2, 1, 1?, ...]   // see corrected listing below
```

Corrected listing, column by column:

| Column | Nonzeros (row, value) |
| --- | --- |
| 0 | (0, 5), (2, 6) |
| 1 | (1, 8) |
| 2 | (1, 3), (2, 4) |

```plaintext
values      = [5, 6, 8, 3, 4]
row_indices = [0, 2, 1, 1, 2]
col_ptr     = [0, 2, 3, 5]         // column j occupies values[col_ptr[j] .. col_ptr[j+1])
```

Eigen's `SparseMatrix` defaults to **column-major (CSC)** and supports a row-major variant (`SparseMatrix<double, RowMajor>`). It stores in a **compressed** mode with the fastest arithmetic, and a temporarily **uncompressed** mode used during insertion.

#### Building Sparse Matrices Efficiently in Eigen

Inserting entries one at a time with `insert()` can be slow if storage is not reserved. The recommended approach is the **triplet** list.

```cpp
#include <Eigen/Sparse>
#include <vector>

using SpMat = Eigen::SparseMatrix<double>;
using Trip  = Eigen::Triplet<double>;

SpMat build_chain_laplacian(int n) {
    std::vector<Trip> t;
    t.reserve(3 * n);                       // preallocate to avoid reallocations
    for (int i = 0; i < n; ++i) {
        t.emplace_back(i, i, 2.0);
        if (i > 0)     t.emplace_back(i, i - 1, -1.0);
        if (i < n - 1) t.emplace_back(i, i + 1, -1.0);
    }
    SpMat L(n, n);
    L.setFromTriplets(t.begin(), t.end());  // duplicates are summed
    L.makeCompressed();
    return L;
}
```

When the sparsity **pattern** repeats across iterations with only values changing (as in Gauss-Newton), reusing the pattern and the symbolic analysis saves significant time.

#### Direct Sparse Solvers

A sparse direct solver factors $A$ into triangular factors and solves by substitution. The process has distinct phases:

```mermaid
flowchart LR
    A[Sparse matrix A] --> O[Fill-reducing ordering<br/>AMD, COLAMD, METIS, nested dissection]
    O --> S[Symbolic factorization<br/>determine fill pattern]
    S --> N[Numeric factorization<br/>compute L, U or L, D]
    N --> V[Triangular solves<br/>forward and back substitution]
    V --> X[Solution x]
    N -.reuse symbolic analysis when pattern is unchanged.-> S
```

**Fill-in** is the creation of new nonzeros during factorization. The factor of a sparse matrix can be much denser than the matrix itself, and the **ordering** of rows and columns strongly controls how much. Finding the ordering that minimizes fill is NP-hard in general, so heuristics are used:

| Ordering | Idea | Typical use |
| --- | --- | --- |
| **AMD** (approximate minimum degree) | Greedily eliminate low-degree nodes | Symmetric systems, the default in many solvers |
| **COLAMD** | Column variant for unsymmetric matrices | LU, QR |
| **Nested dissection (METIS, SCOTCH)** | Recursively partition the graph | Large 2D/3D meshes, parallel factorization |
| **Reverse Cuthill-McKee** | Reduce bandwidth | Banded structure, some iterative preconditioners |

For a pose graph, the elimination ordering resembles variable elimination in a factor graph, and a good ordering keeps the Cholesky factor sparse.

**Eigen's sparse direct solvers**

| Solver | Matrix type | Notes |
| --- | --- | --- |
| `SimplicialLLT`, `SimplicialLDLT` | SPD / symmetric | Built-in sparse Cholesky, good default without external dependencies |
| `SparseLU` | General square | Built-in supernodal LU |
| `SparseQR` | General, rectangular | Least squares and rank detection |
| `CholmodSupernodalLLT` | SPD | Wrapper around SuiteSparse CHOLMOD, usually fastest for large SPD |
| `UmfPackLU` | General | Wrapper around SuiteSparse UMFPACK |
| `SuperLU`, `PardisoLLT` / `PardisoLU` | General / SPD | Wrappers for SuperLU and Intel MKL PARDISO |
| `SPQR` | General, rectangular | Wrapper around SuiteSparse SPQR |

**Example**: solving a sparse SPD system, with symbolic reuse

```cpp
#include <Eigen/Sparse>
#include <iostream>

int main() {
    const int n = 1000;
    SpMat L = build_chain_laplacian(n);
    L.diagonal().array() += 0.01;                    // make strictly positive definite

    Eigen::VectorXd b = Eigen::VectorXd::Ones(n);

    Eigen::SimplicialLDLT<SpMat> solver;
    solver.analyzePattern(L);                        // ordering + symbolic phase (pattern only)
    solver.factorize(L);                             // numeric phase (values)
    if (solver.info() != Eigen::Success) {
        std::cerr << "factorization failed\n";
        return 1;
    }
    Eigen::VectorXd x = solver.solve(b);
    std::cout << "residual " << (L * x - b).norm() << "\n";

    // Values changed, same pattern: skip analyzePattern, refactorize only
    // L.coeffRef(0, 0) += 1.0;
    // solver.factorize(L);
}
```

**Complexity intuition.** For a 2D grid of $n$ unknowns, nested dissection gives factorization cost of order $O(n^{3/2})$ and fill of order $O(n \log n)$, while a banded 1D chain costs $O(n)$. In 3D the exponents are worse. These asymptotics are for model problems, and general graphs vary.

#### Iterative Sparse Solvers

Iterative methods build a sequence of approximations using only matrix-vector products, which suits very large systems and matrix-free operators.

| Method | Matrix requirement | Notes |
| --- | --- | --- |
| **Conjugate Gradient (CG)** | Symmetric positive definite | Optimal in the Krylov sense for SPD |
| **MINRES** | Symmetric indefinite |  |
| **GMRES** | General | Memory grows with iterations unless restarted |
| **BiCGSTAB** | General | Short recurrences, irregular convergence |
| **LSQR / LSMR** | Rectangular least squares | Avoid forming $A^\top A$ |

CG convergence is governed by the condition number:

$$\lVert e_k \rVert_A \le 2\left(\frac{\sqrt{\kappa}-1}{\sqrt{\kappa}+1}\right)^{k}\lVert e_0 \rVert_A$$

so roughly $O(\sqrt{\kappa})$ iterations are needed to reduce the error by a fixed factor. A **preconditioner** $M \approx A$ transforms the system to one with a smaller effective condition number.

| Preconditioner | Idea |
| --- | --- |
| Jacobi (diagonal) | Scale by the diagonal, cheap, modest benefit |
| Block-Jacobi | Invert diagonal blocks, effective for block-structured SLAM problems |
| Incomplete Cholesky / ILU | Factor while dropping small fill |
| Algebraic multigrid | Hierarchy of coarse problems, very effective for PDE-like systems |
| Schur-complement-based | Eliminate one variable class to reduce the system |

```cpp
#include <Eigen/IterativeLinearSolvers>

Eigen::ConjugateGradient<SpMat, Eigen::Lower | Eigen::Upper,
                         Eigen::IncompleteCholesky<double>> cg;
cg.setTolerance(1e-8);
cg.setMaxIterations(500);
cg.compute(L);
Eigen::VectorXd x = cg.solve(b);
if (cg.info() != Eigen::Success) { /* did not converge within limits */ }
// cg.iterations(), cg.error() report convergence behavior
```

Incomplete Cholesky can fail for matrices that are SPD but not diagonally dominant enough. Eigen's implementation supports an initial diagonal shift, and robustness depends on the problem.

**Choosing direct versus iterative**

| Criterion | Direct | Iterative |
| --- | --- | --- |
| Robustness | High | Depends on conditioning and preconditioner |
| Multiple right-hand sides | Excellent (factor once, solve many) | Re-solve each time |
| Memory | Can be large due to fill | Small |
| Predictable runtime | Yes (given the pattern) | Depends on convergence, so tolerance and iteration caps are needed for real-time use |
| Matrix-free operators | No | Yes |
| Very large 3D problems | Fill becomes prohibitive | Often the only option |

For most robotics back-ends (SLAM, bundle adjustment, moderate-size optimization), sparse **direct Cholesky** is the standard, and iterative methods are used when problems are huge or matrices are implicit.

---

### Nonlinear Least Squares and the Sparse Normal Equations

Many robotics estimation problems have the form

$$\min_x \; \tfrac12 \sum_i \lVert r_i(x) \rVert^2_{\Sigma_i}$$

Gauss-Newton linearizes the residuals as $r(x + \delta) \approx r(x) + J\delta$, giving the **normal equations**

$$J^\top \Sigma^{-1} J \,\delta = -J^\top \Sigma^{-1} r$$

Levenberg-Marquardt adds damping:

$$\left(H + \lambda\, D\right)\delta = -g,\qquad H = J^\top \Sigma^{-1} J,\; g = J^\top \Sigma^{-1} r$$

where $D$ is the identity or the diagonal of $H$. The Hessian approximation $H$ inherits the **graph structure** of the problem: block $(i,j)$ is nonzero only if variables $i$ and $j$ appear together in some residual.

#### Schur Complement for Bundle Adjustment

In bundle adjustment, cameras ($c$) and landmarks ($l$) form an arrow-structured system:

$$\begin{bmatrix} B & E \\ E^\top & C \end{bmatrix}\begin{bmatrix}\delta_c \\ \delta_l\end{bmatrix} = \begin{bmatrix} v \\ w\end{bmatrix}$$

where $C$ is block diagonal (one small block per landmark) and therefore cheap to invert. Eliminating the landmarks yields the **reduced camera system**

$$\left(B - E\, C^{-1} E^\top\right)\delta_c = v - E\, C^{-1} w$$

after which the landmark updates follow by back-substitution: $\delta_l = C^{-1}(w - E^\top \delta_c)$. This reduces the system size from all variables to just the cameras, and is the core trick in libraries such as Ceres (`SCHUR` linear solvers), g2o, and GTSAM.

```mermaid
flowchart TD
    R[Residual blocks r_i x] --> JAC[Evaluate Jacobians block-wise]
    JAC --> H[Assemble sparse H = J^T W J and g]
    H --> DAMP[Apply LM damping to diagonal]
    DAMP --> SOLVE{Linear solver}
    SOLVE -->|moderate size| CHOL[Sparse Cholesky<br/>CHOLMOD, Simplicial LDLT]
    SOLVE -->|bundle adjustment| SCH[Schur complement<br/>+ dense or sparse reduced solve]
    SOLVE -->|very large| PCG[Preconditioned CG]
    CHOL --> UPD[Update x, evaluate cost]
    SCH --> UPD
    PCG --> UPD
    UPD --> CHK{Cost decreased?}
    CHK -->|yes| JAC
    CHK -->|no, raise lambda| DAMP
```

#### Manifold Updates

Poses live on a manifold (such as $SE(3)$), not a vector space. Optimizers therefore solve for a **tangent-space** increment $\delta \in \mathbb{R}^6$ and apply it with a retraction:

$$T \leftarrow T \cdot \exp(\hat{\delta}^{\wedge})$$

The linear algebra sees only the vector $\delta$, so the sparse solvers operate on ordinary matrices, while the library handles the exponential map and the choice of local parameterization (for example Ceres `Manifold`, GTSAM's retractions, or Sophus/Manif for Lie group types).

---

### Higher-Level Robotics Libraries Built on These Foundations

| Library | Domain | Numerical backbone |
| --- | --- | --- |
| **Ceres Solver** | Nonlinear least squares | Eigen, optionally SuiteSparse (CHOLMOD, SPQR), CUDA |
| **g2o** | Graph optimization | Eigen, CHOLMOD, CSparse, PCG |
| **GTSAM** | Factor graphs, smoothing and mapping | Eigen, Boost, optional MKL/TBB, built-in sparse Cholesky and iSAM2 |
| **Pinocchio** | Rigid-body dynamics | Eigen, templated scalar types for autodiff |
| **Drake** | Multibody dynamics, optimization | Eigen, solver interfaces (OSQP, SNOPT, Gurobi, and others) |
| **OSQP, qpOASES, HPIPM, Clarabel** | Quadratic programming for MPC and whole-body control | Sparse or structured linear algebra, many with no dynamic allocation in the solve phase |
| **Sophus, Manif** | Lie groups $SO(3)$, $SE(3)$ | Eigen |
| **PCL, Open3D** | Point clouds | Eigen, optional BLAS/GPU |
| **NumPy / SciPy** (Python) | Prototyping, offline analysis | BLAS/LAPACK (dense), SuiteSparse and ARPACK (sparse) |

Some libraries (for example OSQP) generate or support allocation-free code paths for embedded targets, but this depends on the specific solver and configuration.

---

### Python Interfaces

NumPy and SciPy delegate dense work to the BLAS/LAPACK discovered at build time, so the same threading and implementation considerations apply.

```python
import numpy as np
import scipy.sparse as sp
import scipy.sparse.linalg as spla

# Dense: LAPACK-backed
A = np.random.rand(200, 200)
b = np.random.rand(200)
x = np.linalg.solve(A, b)                       # LU (gesv)
U, s, Vt = np.linalg.svd(A)                     # SVD (gesdd)
cond = s[0] / s[-1]                             # 2-norm condition number

# Least squares with rank handling
J = np.random.rand(6, 7)
dq, residuals, rank, sv = np.linalg.lstsq(J, np.random.rand(6), rcond=None)

# Sparse: CSC format, direct factorization, then iterative CG
n = 1000
main = 2.0 * np.ones(n) + 0.01
off  = -1.0 * np.ones(n - 1)
L = sp.diags([off, main, off], [-1, 0, 1], format="csc")
rhs = np.ones(n)

x_direct = spla.spsolve(L, rhs)                 # SuperLU or UMFPACK backend, depending on the build
lu = spla.splu(L)                               # reuse factorization for many right-hand sides
x2 = lu.solve(rhs)

x_cg, info = spla.cg(L, rhs, rtol=1e-8)         # info == 0 means converged
```

Keyword names and defaults (such as `rtol` versus the older `tol` in `scipy.sparse.linalg.cg`) differ across SciPy versions.

---

### Performance Engineering

#### Choosing the Right Granularity

| Problem size | Recommended approach |
| --- | --- |
| Tiny ($\le 4 \times 4$, $6 \times 6$) | Eigen fixed-size types, fully unrolled and inlined |
| Small to medium dense (tens to a few hundred) | Eigen dynamic or fixed, single thread |
| Large dense (hundreds to thousands) | Optimized BLAS (OpenBLAS, MKL, BLIS) via Eigen or direct calls, possibly multithreaded |
| Batches of many small matrices | Batched interfaces (MKL batched `gemm`, cuBLAS batched) or SIMD across the batch |
| Sparse with block structure | Block-sparse formats and solvers (CHOLMOD supernodal, GTSAM, g2o block solvers) |
| Embedded, no heap | Fixed-size types, static buffers, solvers designed for allocation-free operation |

External BLAS offers little benefit, and can be slower because of call overhead and threading, for very small matrices. Eigen's own kernels are typically competitive at small sizes.

#### Roofline Reasoning

Performance of a kernel is bounded by the lesser of peak compute and memory bandwidth times arithmetic intensity:

$$P \le \min\left(P_{\text{peak}},\; I \cdot B_{\text{mem}}\right),\qquad I = \frac{\text{flops}}{\text{bytes moved}}$$

For `gemm` of $n \times n$ matrices, $I$ grows roughly as $O(n)$ with good blocking, so large products become compute-bound. For `axpy`, $I$ is a small constant, so it is memory-bound regardless of the implementation. Optimizing a memory-bound routine means reducing data movement (fusing operations, improving locality, using `float`), not adding arithmetic efficiency.

**Operation counting example.** Multiplying a $6 \times 7$ Jacobian by its transpose costs about $2 \cdot 6 \cdot 7 \cdot 6 = 504$ flops. At a sustained $10^9$ flops/s on one core this is about 0.5 microseconds, so the algorithmic overhead of allocation, branching, and function calls can dominate over arithmetic at these sizes.

#### Practical Tuning Checklist

| Item | Action |
| --- | --- |
| Build type | Optimize (`-O2`/`-O3`), disable debug assertions with `-DNDEBUG` for production |
| Instruction set | Match to deployment CPU; verify the binary uses AVX2/AVX-512/NEON where available |
| Temporaries | Use `noalias()`, `.eval()` only where needed, avoid `auto` with expressions |
| Allocation | Preallocate dynamic matrices, resize once, use `EIGEN_NO_MALLOC` during testing |
| Memory layout | Match storage order across operands, prefer contiguous access in the inner loop |
| Threads | Set BLAS/OpenMP thread counts deliberately, one pool owner per process |
| Precision | Consider `float` where accuracy permits (smaller memory, higher SIMD throughput), but validate numerically |
| Sparse reuse | Reuse the symbolic analysis and sparsity pattern between iterations |
| Profiling | Measure with a profiler (`perf`, VTune, Tracy) on target hardware, not on a developer laptop |
| Regression | Add numerical and timing benchmarks to CI |

---

### Numerical Robustness Practices in Robotics

| Practice | Rationale |
| --- | --- |
| Check `info()` / return codes of every factorization | Factorizations fail silently otherwise (non-positive-definite matrix, singularity) |
| Prefer QR or SVD for ill-conditioned least squares | Avoids squaring the condition number |
| Monitor $\kappa(J)$ or the smallest singular value near singularities | Triggers damping or task-space prioritization |
| Symmetrize covariance matrices: $P \leftarrow \tfrac12 (P + P^\top)$ | Prevents loss of symmetry from rounding in Kalman filters |
| Use the Joseph form or square-root filters for covariance update | Preserves positive semi-definiteness better than the simple form |
| Add small diagonal jitter ("regularization") to near-singular SPD matrices | Allows Cholesky to proceed, but document the value and effect |
| Renormalize quaternions and re-orthonormalize rotation matrices | Controls drift on the group manifold |
| Avoid explicit matrix inverses | Solve linear systems directly, which is faster and more accurate |
| Compare floating-point values with tolerances | Exact equality is rarely meaningful |
| Scale variables to similar magnitudes | Improves conditioning (for example mix of meters and radians) |
| Guard against NaN/Inf propagation | One NaN in a state estimate can contaminate everything downstream; assert or check finiteness at boundaries |

**Example**: Kalman filter covariance update in Joseph form

```cpp
// P = (I - K H) P (I - K H)^T + K R K^T
Eigen::MatrixXd I = Eigen::MatrixXd::Identity(P.rows(), P.cols());
Eigen::MatrixXd A = I - K * H;
P = A * P * A.transpose() + K * R * K.transpose();
P = 0.5 * (P + P.transpose()).eval();     // enforce symmetry; eval avoids aliasing
```

**Example**: checking positive definiteness before use

```cpp
bool is_spd(const Eigen::MatrixXd& M) {
    Eigen::LLT<Eigen::MatrixXd> llt(M);
    return M.isApprox(M.transpose()) && llt.info() == Eigen::Success;
}
```

---

### Testing Numerical Code

| Technique | Description |
| --- | --- |
| **Residual checks** | After solving, verify $\lVert Ax - b \rVert / (\lVert A\rVert \lVert x \rVert + \lVert b \rVert)$ is near machine precision |
| **Finite-difference Jacobian checks** | Compare analytic derivatives with numerical ones, a standard guard against derivative bugs |
| **Known-solution tests** | Construct $A$ and $x_{\text{true}}$, form $b = A x_{\text{true}}$, then solve and compare |
| **Round trips** | `exp(log(T)) == T`, `inverse(inverse(T)) == T` within tolerance |
| **Property-based tests** | Random inputs verifying invariants (orthonormality of $R$, symmetry of $P$, determinant of rotations) |
| **Ill-conditioned stress cases** | Hilbert-like matrices, near-singular Jacobians, near-gimbal-lock configurations |
| **Cross-implementation comparison** | Compare Eigen against NumPy/SciPy or a reference solver on the same data |
| **Sanitizers and `EIGEN_NO_MALLOC`** | Catch memory errors and unintended allocation |
| **Performance regression benchmarks** | Track timing across commits on fixed hardware |

```cpp
// Central finite-difference Jacobian check
Eigen::MatrixXd numerical_jacobian(const std::function<Eigen::VectorXd(const Eigen::VectorXd&)>& f,
                                   const Eigen::VectorXd& x, double h = 1e-6) {
    Eigen::VectorXd f0 = f(x);
    Eigen::MatrixXd J(f0.size(), x.size());
    for (int j = 0; j < x.size(); ++j) {
        Eigen::VectorXd xp = x, xm = x;
        xp(j) += h; xm(j) -= h;
        J.col(j) = (f(xp) - f(xm)) / (2.0 * h);
    }
    return J;
}
```

The step $h$ balances truncation error (shrinks as $h$ decreases, order $h^2$ for central differences) against rounding error (grows as $h$ decreases), and a typical choice near $\varepsilon_{\text{mach}}^{1/3}$ scaled by the magnitude of $x$ is a reasonable starting point.

---

### Selection Guide

| Need | Suggested choice |
| --- | --- |
| Frame transforms, kinematics, small dense algebra in C++ | Eigen fixed-size types |
| Dense factorizations on moderately large matrices in C++ | Eigen decompositions, optionally with `EIGEN_USE_LAPACKE`/MKL |
| Very large dense products or factorizations | Direct BLAS/LAPACK (OpenBLAS, MKL, BLIS), or GPU libraries |
| Sparse SPD systems (SLAM, estimation) | CHOLMOD via Eigen wrapper, or `SimplicialLDLT` if avoiding dependencies |
| General sparse or rectangular systems | `SparseLU`, UMFPACK, SPQR |
| Huge systems or implicit operators | Preconditioned CG, LSQR/LSMR |
| Nonlinear least squares | Ceres, g2o, GTSAM |
| Real-time QP (MPC, whole-body control) | OSQP, HPIPM, qpOASES, Clarabel, depending on structure and allocation requirements |
| Rapid prototyping and offline analysis | NumPy/SciPy |
| Embedded target with no heap | Fixed-size Eigen, or code-generated or allocation-free solvers |

---

**Conclusion**

Numerical libraries form the computational substrate of robotics software. BLAS and LAPACK supply the standardized, hardware-tuned kernels and dense factorizations. Eigen layers an expressive, type-safe C++ interface on top, with fixed-size types that suit real-time kinematics and expression templates that remove temporaries. Sparse direct and iterative solvers exploit the graph structure of SLAM, bundle adjustment, and trajectory optimization to make otherwise infeasible problems tractable. Reliable results depend on more than choosing the right library: awareness of conditioning, correct handling of aliasing and lifetimes, deliberate threading and allocation control, symbolic reuse for sparse problems, and systematic testing on target hardware.

**Related Topics**

- Lie group libraries and manifold optimization (Sophus, Manif, GTSAM retractions)
- Ceres Solver, g2o, and GTSAM architecture and linear solver options
- Quadratic programming solvers for MPC and whole-body control
- Automatic differentiation (Eigen AutoDiff, CppAD, CasADi) for Jacobians
- GPU linear algebra (cuBLAS, cuSOLVER, cuSPARSE) and embedded accelerators
- Fixed-point and mixed-precision arithmetic for microcontrollers
- Kalman filter variants and square-root filtering
- Graph partitioning and fill-reducing orderings (AMD, METIS, nested dissection)