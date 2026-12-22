## Linear Algebra with Eigen


**Eigen** is a header-only C++ template library for linear algebra: matrices, vectors, numerical solvers, decompositions, geometry (rotations, transforms), and related algorithms. It is the de facto standard linear algebra library in robotics software. ROS 2 messages are commonly converted to Eigen types (`tf2_eigen`), and Eigen underpins motion planners (MoveIt), state estimators, SLAM back ends (g2o, GTSAM, Ceres), and many control libraries (Pinocchio, Drake, OCS2).

Robotics computation is dominated by small fixed-size linear algebra (3-vectors, 3x3 rotations, 4x4 homogeneous transforms, 6x6 Jacobians and covariances) plus medium dynamic problems (least squares over hundreds of parameters, sparse pose graphs with thousands of nodes). Eigen serves both through **expression templates** that eliminate temporaries, compile-time fixed sizes that avoid heap allocation, SIMD vectorization, and optional sparse and dense solvers.

Eigen is versioned independently (3.4.x is the widely deployed stable series; a newer 5.x series exists), and behaviors, module names, and defaults change between versions. Verify specifics against the documentation for the version you use.

### Library Overview

**Key Points**

- **Header-only**: no binary to link; include `<Eigen/Dense>`, `<Eigen/Sparse>`, `<Eigen/Geometry>`, and so on. Compile-time cost is the trade-off.
- **Namespace**: everything lives in `Eigen::`.
- **Storage order**: column-major by default (Fortran/LAPACK convention); row-major is selectable per type.
- **Fixed versus dynamic sizes**: `Matrix3d` is stack-allocated and unrollable; `MatrixXd` is heap-allocated with runtime size.
- **Expression templates and lazy evaluation**: `a + b * c` builds an expression object that is evaluated when assigned, avoiding intermediate allocations.
- **Licensing**: MPL2, permissive for commercial use, with some optional modules under other licenses in older versions [verify current module licensing].

| Header | Contents |
| --- | --- |
| `<Eigen/Core>` | Matrix and array classes, basic arithmetic, blocks, reductions |
| `<Eigen/Dense>` | Core plus LU, Cholesky, QR, SVD, Eigenvalues, Geometry |
| `<Eigen/Geometry>` | Quaternion, AngleAxis, Transform, Rotation2D, cross products |
| `<Eigen/Sparse>` | Sparse matrices and sparse solvers |
| `<Eigen/SVD>`, `<Eigen/LU>`, `<Eigen/QR>`, `<Eigen/Cholesky>`, `<Eigen/Eigenvalues>` | Individual decompositions |
| `<unsupported/Eigen/...>` | Community-contributed modules (`MatrixFunctions`, `Splines`, `AutoDiff`, `NonLinearOptimization`, `Tensor`) with weaker stability guarantees |

### Installation and Build Integration

```bash
# Debian/Ubuntu
sudo apt install libeigen3-dev

# macOS
brew install eigen

# vcpkg / Conan
vcpkg install eigen3
conan install --requires=eigen/3.4.0
```

```cmake
cmake_minimum_required(VERSION 3.16)
project(eigen_demo LANGUAGES CXX)

find_package(Eigen3 3.4 REQUIRED NO_MODULE)

add_executable(demo src/main.cpp)
target_link_libraries(demo PRIVATE Eigen3::Eigen)
target_compile_features(demo PRIVATE cxx_std_17)
```

In ROS 2 packages, declare the dependency in `package.xml` and use the imported target:

```xml
<depend>eigen</depend>
```

```cmake
find_package(Eigen3 REQUIRED)
ament_target_dependencies(my_node Eigen3)   # or target_link_libraries(my_node Eigen3::Eigen)
```

Eigen `#include` paths changed historically (`<eigen3/Eigen/Dense>` versus `<Eigen/Dense>`); always use the imported CMake target instead of hard-coded paths.

### Core Types

```cpp
#include <Eigen/Dense>

// Fixed-size (stack, compile-time size, preferred for small robotics math)
Eigen::Vector3d   p;      // 3x1 double
Eigen::Vector4d   h;      // homogeneous point
Eigen::Matrix3d   R;      // 3x3 rotation or inertia
Eigen::Matrix4d   T;      // 4x4 homogeneous transform
Eigen::Matrix<double, 6, 6> Cov;   // pose covariance
Eigen::Matrix<double, 6, Eigen::Dynamic> J;  // Jacobian, dynamic joint count

// Dynamic-size (heap)
Eigen::VectorXd   q;      // joint vector, runtime size
Eigen::MatrixXd   A;      // arbitrary matrix

// Float variants
Eigen::Vector3f, Eigen::Matrix3f, Eigen::MatrixXf
```

The general template is:

```cpp
Eigen::Matrix<Scalar, Rows, Cols, Options, MaxRows, MaxCols>
```

`Options` controls storage order (`Eigen::RowMajor`, `Eigen::ColMajor`) and alignment. `Eigen::Dynamic` (a special constant) means the size is determined at runtime.

**Typedef naming**: `Matrix` + size (`2`, `3`, `4`, `X`) + scalar (`i`, `f`, `d`, `cf`, `cd`); `Vector`/`RowVector` follow the same scheme.

#### Initialization

```cpp
Eigen::Matrix3d A = Eigen::Matrix3d::Zero();
Eigen::Matrix3d I = Eigen::Matrix3d::Identity();
Eigen::MatrixXd B = Eigen::MatrixXd::Random(4, 4);     // uniform [-1, 1]
Eigen::VectorXd ones = Eigen::VectorXd::Ones(10);
Eigen::VectorXd ramp = Eigen::VectorXd::LinSpaced(11, 0.0, 1.0);
Eigen::Vector3d v(1.0, 2.0, 3.0);

// Comma initializer
Eigen::Matrix3d M;
M << 1, 2, 3,
     4, 5, 6,
     7, 8, 9;

// Brace initializer lists (Eigen 3.4+)
Eigen::Matrix2d N{{1, 2}, {3, 4}};
Eigen::Vector3d w{1.0, 2.0, 3.0};

// From raw data without copying
double buf[9] = {1,2,3,4,5,6,7,8,9};
Eigen::Map<Eigen::Matrix3d> mapped(buf);            // column-major view of buf
Eigen::Map<const Eigen::Matrix<double,3,3,Eigen::RowMajor>> row_view(buf);
```

`Eigen::Map` wraps existing memory (for example ROS message arrays, sensor buffers, or `std::vector<double>` data) as an Eigen object without copying. The lifetime of the underlying buffer must exceed that of the map.

### Basic Operations

```cpp
Eigen::Vector3d a(1, 0, 0), b(0, 1, 0);
Eigen::Matrix3d A = Eigen::Matrix3d::Random();

Eigen::Vector3d c = a + b;                 // addition
Eigen::Vector3d d = 2.5 * a - b;           // scalar multiplication
double dot        = a.dot(b);              // inner product
Eigen::Vector3d x = a.cross(b);            // cross product (3-vectors only)
double n          = a.norm();              // Euclidean norm
double n2         = a.squaredNorm();       // cheaper, no sqrt
Eigen::Vector3d u = a.normalized();        // unit vector copy
a.normalize();                             // in-place

Eigen::Matrix3d At = A.transpose();
Eigen::Matrix3d Ai = A.inverse();          // acceptable for small fixed sizes
double det         = A.determinant();
double tr          = A.trace();

Eigen::Vector3d y  = A * a;                // matrix-vector product
Eigen::Matrix3d AA = A * A;                // matrix product
```

**Key Points**

- `operator*` between matrices is **matrix multiplication**; coefficient-wise multiplication needs `.array()` or `.cwiseProduct()`.
- `A.transpose()` returns an expression, not a copy. **Aliasing pitfalls** occur when assigning `A = A.transpose()` for dynamic matrices; use `A.transposeInPlace()`.
- Prefer decompositions and solvers over explicit `inverse()` for anything but very small, well-conditioned matrices.

#### Coefficient-wise Operations and the Array Class

`Matrix` follows linear algebra semantics; `Array` follows element-wise semantics. Convert between them cheaply.

```cpp
Eigen::ArrayXd x = Eigen::ArrayXd::LinSpaced(5, 0, 1);
Eigen::ArrayXd y = x.sin() * x.exp() + x.square();

Eigen::MatrixXd M = Eigen::MatrixXd::Random(3, 3);
Eigen::MatrixXd P = M.array().abs().matrix();           // element-wise abs
Eigen::MatrixXd Q = M.cwiseProduct(M);                  // Hadamard product
Eigen::MatrixXd S = (M.array() > 0.0).select(M, 0.0);   // clamp negatives to zero
```

#### Blocks, Slicing, and Reductions

```cpp
Eigen::MatrixXd M = Eigen::MatrixXd::Random(6, 6);

auto top_left  = M.block<3,3>(0, 0);           // compile-time size, fastest
auto sub       = M.block(1, 2, 3, 2);          // (row, col, rows, cols)
auto row0      = M.row(0);
auto col2      = M.col(2);
auto head3     = M.col(0).head<3>();           // first 3 entries
auto tail3     = M.col(0).tail<3>();
auto corner    = M.topLeftCorner(2, 2);

M.block<3,3>(3, 3) = Eigen::Matrix3d::Identity();   // write through a block

// Eigen 3.4 slicing
auto evens = M(Eigen::seq(0, Eigen::last, 2), Eigen::all);
auto rev   = M.col(0)(Eigen::seq(Eigen::last, 0, Eigen::fix<-1>));

double s   = M.sum();
double mx  = M.maxCoeff();
Eigen::Index r, c;
double mn  = M.minCoeff(&r, &c);               // with index of minimum
Eigen::VectorXd col_sums = M.colwise().sum();
Eigen::VectorXd row_norm = M.rowwise().norm();
bool close = M.isApprox(M.transpose(), 1e-9);
```

Blocks are **views** into the parent object. Assigning a block to a variable declared with `auto` stores an expression object referencing the original data, which becomes invalid if the parent goes out of scope.

### Evaluation Model and the `auto` Pitfall

```cpp
Eigen::MatrixXd A = Eigen::MatrixXd::Random(1000, 1000);
Eigen::MatrixXd B = Eigen::MatrixXd::Random(1000, 1000);

// Expression: nothing computed yet, holds references to A and B
auto expr = A + B;

// Evaluated into storage
Eigen::MatrixXd C = A + B;

// Dangerous: expr refers to a temporary that has already been destroyed
auto bad = (A + B).eval();       // OK: .eval() returns a concrete matrix
auto worse = 2.0 * (A + B);      // expression referencing temporaries: safe only if A and B outlive it
```

**Key Points**

- **Do not use `auto` for Eigen expressions** unless the intent is to keep an expression (for example a function-local, immediately consumed view). Prefer explicit types such as `Eigen::MatrixXd` or `.eval()`.
- **Aliasing**: an expression whose right-hand side reads coefficients that the left-hand side overwrites (for example `A = A * A` on dynamic matrices) is evaluated with a temporary automatically for matrix products, but not for all coefficient-wise expressions such as `A.block(...) = A.block(...).transpose()`. Use `.eval()` or `.noalias()` deliberately.
- **`noalias()`** tells Eigen the destination does not alias the operands, skipping the temporary in matrix products. Use it only when true: `C.noalias() = A * B;`.
- **Function parameters**: accept `const Eigen::MatrixBase<Derived>&` to accept expressions and blocks without copying, or `const Eigen::Ref<const Eigen::MatrixXd>&` for a non-template, copy-avoiding interface.

```cpp
// Template interface: accepts matrices, blocks, expressions, maps
template <typename Derived>
double frobenius(const Eigen::MatrixBase<Derived>& M) {
  return M.norm();
}

// Non-template interface using Ref (works across a shared-library boundary)
double frobenius_ref(const Eigen::Ref<const Eigen::MatrixXd>& M) {
  return M.norm();
}
```

### Solving Linear Systems

Never compute `A.inverse() * b` for large or poorly conditioned systems. Choose a decomposition that fits the matrix structure and accuracy requirements.

```mermaid
flowchart TD
    A[Solve A x = b] --> B{Structure of A}
    B -->|Symmetric positive definite| C[LLT or LDLT Cholesky<br/>fast]
    B -->|Symmetric, indefinite or semi-definite| D[LDLT<br/>robust]
    B -->|General square, well-conditioned| E[PartialPivLU<br/>fast]
    B -->|General square, need robustness| F[FullPivLU or ColPivHouseholderQR]
    B -->|Over-determined, least squares| G{Rank deficiency or ill conditioning?}
    G -->|Full rank, good conditioning| H[HouseholderQR or normal equations with LDLT]
    G -->|Rank deficient or ill-conditioned| I[ColPivHouseholderQR / CompleteOrthogonalDecomposition / BDCSVD]
    B -->|Sparse| J[SimplicialLDLT / SparseQR / CG / BiCGSTAB]
```

| Decomposition | Requirements | Speed | Accuracy | Rank-revealing |
| --- | --- | --- | --- | --- |
| `PartialPivLU` | Invertible square | Very fast | Good | No |
| `FullPivLU` | Any square | Slow | Very good | Yes |
| `LLT` | Symmetric positive definite | Fastest | Good | No |
| `LDLT` | Symmetric (semi-definite ok) | Fast | Good | Partial |
| `HouseholderQR` | Any | Fast | Average | No |
| `ColPivHouseholderQR` | Any | Moderate | Good | Yes |
| `CompleteOrthogonalDecomposition` | Any | Moderate | Very good | Yes; gives minimum-norm solution |
| `JacobiSVD` | Any (small matrices) | Slow | Excellent | Yes |
| `BDCSVD` | Any (larger matrices) | Faster than Jacobi for big sizes | Excellent | Yes |

This ranking follows Eigen's own decomposition comparison table; actual performance depends on size, hardware, and compiler [Inference for specific workloads without benchmarking].

```cpp
#include <Eigen/Dense>
#include <iostream>

int main() {
  Eigen::Matrix3d A;
  A << 4, 1, 0,
       1, 3, 1,
       0, 1, 2;
  Eigen::Vector3d b(1, 2, 3);

  // SPD system
  Eigen::Vector3d x1 = A.llt().solve(b);

  // General system
  Eigen::Vector3d x2 = A.partialPivLu().solve(b);

  // Robust
  Eigen::Vector3d x3 = A.colPivHouseholderQr().solve(b);

  // Verify residual
  double rel_err = (A * x1 - b).norm() / b.norm();
  std::cout << "relative residual: " << rel_err << "\n";

  // Check decomposition success (LLT reports failure on non-SPD input)
  Eigen::LLT<Eigen::Matrix3d> llt(A);
  if (llt.info() != Eigen::Success) {
    std::cerr << "Cholesky failed\n";
  }
}
```

#### Least Squares

Given an over-determined system $Ax \approx b$, the least-squares solution minimizes $\lVert Ax - b \rVert_2^2$. The normal equations are:

$$A^\top A\, x = A^\top b$$

Forming $A^\top A$ squares the condition number: $\kappa(A^\top A) = \kappa(A)^2$. QR or SVD avoids this.

```cpp
Eigen::MatrixXd A = Eigen::MatrixXd::Random(100, 6);
Eigen::VectorXd b = Eigen::VectorXd::Random(100);

// Recommended default: QR with column pivoting
Eigen::VectorXd x_qr = A.colPivHouseholderQr().solve(b);

// Rank-deficient safe, minimum-norm solution
Eigen::VectorXd x_cod = A.completeOrthogonalDecomposition().solve(b);

// SVD (most robust, slowest)
Eigen::VectorXd x_svd = A.bdcSvd(Eigen::ComputeThinU | Eigen::ComputeThinV).solve(b);

// Fast, only for well-conditioned problems
Eigen::VectorXd x_ne = (A.transpose() * A).ldlt().solve(A.transpose() * b);
```

For `BDCSVD` and `JacobiSVD`, the `ComputeThinU | ComputeThinV` options are required to call `.solve()`. In Eigen 3.4 these are passed as constructor or method arguments; newer versions may change the option mechanism [verify for your version].

### Decompositions and Spectral Analysis

#### Eigenvalues and Eigenvectors

For a symmetric matrix (covariances, inertia tensors, Hessians), use `SelfAdjointEigenSolver`, which returns real eigenvalues in ascending order and orthonormal eigenvectors.

```cpp
Eigen::Matrix3d Cov;
Cov << 4.0, 1.2, 0.3,
       1.2, 2.0, 0.1,
       0.3, 0.1, 1.0;

Eigen::SelfAdjointEigenSolver<Eigen::Matrix3d> es(Cov);
if (es.info() != Eigen::Success) { /* handle */ }

Eigen::Vector3d lambdas = es.eigenvalues();     // ascending
Eigen::Matrix3d V       = es.eigenvectors();    // columns are eigenvectors

// Uncertainty ellipsoid semi-axes at 1-sigma
Eigen::Vector3d semi_axes = lambdas.cwiseSqrt();

// Verify: Cov * v = lambda * v
double err = (Cov * V.col(2) - lambdas(2) * V.col(2)).norm();
```

For non-symmetric matrices use `EigenSolver` (complex results possible) or `ComplexEigenSolver`.

#### Singular Value Decomposition

The SVD factors $A = U \Sigma V^\top$ with orthogonal $U$, $V$ and non-negative singular values on the diagonal of $\Sigma$. The 2-norm condition number is $\kappa(A) = \sigma_{\max} / \sigma_{\min}$.

```cpp
Eigen::MatrixXd J = Eigen::MatrixXd::Random(6, 7);   // manipulator Jacobian (6 x n)
Eigen::JacobiSVD<Eigen::MatrixXd> svd(J, Eigen::ComputeThinU | Eigen::ComputeThinV);

const auto& sv = svd.singularValues();               // descending
double cond = sv(0) / sv(sv.size() - 1);
double manipulability = sv.prod();                    // Yoshikawa measure (for 6 x 6)
```

The Moore-Penrose pseudoinverse follows from the SVD with small singular values truncated:

```cpp
template <typename Derived>
Eigen::MatrixXd pseudo_inverse(const Eigen::MatrixBase<Derived>& A, double tol = 1e-8) {
  Eigen::JacobiSVD<Eigen::MatrixXd> svd(A, Eigen::ComputeThinU | Eigen::ComputeThinV);
  const auto& s = svd.singularValues();
  Eigen::VectorXd s_inv = (s.array() > tol * s(0)).select(s.cwiseInverse(), 0.0);
  return svd.matrixV() * s_inv.asDiagonal() * svd.matrixU().transpose();
}
```

#### Cholesky, LU, QR Direct Use

```cpp
Eigen::MatrixXd S = Eigen::MatrixXd::Random(4, 4);
S = (S * S.transpose()).eval() + 4.0 * Eigen::MatrixXd::Identity(4, 4);   // SPD

Eigen::LLT<Eigen::MatrixXd> llt(S);
Eigen::MatrixXd L = llt.matrixL();                  // S = L * L^T

// Sample from N(0, S)
Eigen::VectorXd z = Eigen::VectorXd::Random(4);     // replace with a Gaussian generator
Eigen::VectorXd sample = L * z;

// Log-determinant from the Cholesky factor (stable for likelihoods)
double logdet = 2.0 * L.diagonal().array().log().sum();
```

`Eigen::MatrixXd::Random` draws uniform values, not Gaussian; for proper Gaussian sampling use `std::normal_distribution` with `NullaryExpr`.

### Geometry Module for Robotics

`#include <Eigen/Geometry>` provides the rotation and transform types used throughout robotics.

#### Rotation Representations

| Type | Representation | Notes |
| --- | --- | --- |
| `Eigen::Matrix3d` | Rotation matrix $R \in SO(3)$ | Composition by multiplication, easy to apply to vectors, 9 numbers with 6 constraints |
| `Eigen::Quaterniond` | Unit quaternion | Compact, no gimbal lock, efficient composition and interpolation (`slerp`) |
| `Eigen::AngleAxisd` | Axis-angle | Intuitive, singular near zero rotation for conversion back |
| `Eigen::Rotation2Dd` | Planar rotation angle | 2D robots |
| Euler angles | Sequence of three rotations | Not a class; gimbal lock, convention-dependent |

```cpp
#include <Eigen/Geometry>

// Construction
Eigen::AngleAxisd aa(M_PI / 4, Eigen::Vector3d::UnitZ());
Eigen::Quaterniond q(aa);              // from angle-axis
q.normalize();                         // guard against numerical drift
Eigen::Matrix3d R = q.toRotationMatrix();

// From RPY (ROS REP 103 convention: extrinsic fixed-axis roll about X, pitch about Y, yaw about Z)
double roll = 0.1, pitch = 0.2, yaw = 0.3;
Eigen::Quaterniond q_rpy =
    Eigen::AngleAxisd(yaw,   Eigen::Vector3d::UnitZ()) *
    Eigen::AngleAxisd(pitch, Eigen::Vector3d::UnitY()) *
    Eigen::AngleAxisd(roll,  Eigen::Vector3d::UnitX());

// Rotate a vector
Eigen::Vector3d v(1, 0, 0);
Eigen::Vector3d v_rot = q * v;         // quaternion-vector rotation

// Composition and inverse
Eigen::Quaterniond q_total = q_rpy * q;      // apply q first, then q_rpy
Eigen::Quaterniond q_inv   = q.inverse();    // conjugate for unit quaternions

// Interpolation
Eigen::Quaterniond q_mid = q.slerp(0.5, q_rpy);

// Angle between two orientations
double angle = q.angularDistance(q_rpy);
```

**Key Points**

- Eigen's `Quaterniond` constructor takes `(w, x, y, z)` while its `coeffs()` memory layout is `(x, y, z, w)`. ROS `geometry_msgs::msg::Quaternion` uses `(x, y, z, w)`. Confusing these orderings is a frequent bug.
- Quaternions $q$ and $-q$ represent the same rotation; take care with interpolation and error metrics (choose the shorter arc with the sign of the dot product).
- Normalize quaternions after repeated multiplications; drift accumulates.
- Euler angle extraction (`R.eulerAngles(2, 1, 0)`) returns angles within restricted ranges and is not unique; prefer quaternions or rotation matrices internally and convert only for display.

#### Rigid Transforms

`Eigen::Isometry3d` is a rigid transform (rotation plus translation, no scale or shear) stored as a 4x4 matrix. `Eigen::Affine3d` allows scale and shear; `Eigen::Projective3d` allows perspective.

```cpp
// T_world_base: pose of the base frame expressed in the world frame
Eigen::Isometry3d T_world_base = Eigen::Isometry3d::Identity();
T_world_base.linear()      = q.toRotationMatrix();
T_world_base.translation() = Eigen::Vector3d(1.0, 2.0, 0.5);

Eigen::Isometry3d T_base_tool = Eigen::Isometry3d::Identity();
T_base_tool.translate(Eigen::Vector3d(0.0, 0.0, 0.3));
T_base_tool.rotate(Eigen::AngleAxisd(M_PI / 2, Eigen::Vector3d::UnitX()));

// Chain: world <- base <- tool
Eigen::Isometry3d T_world_tool = T_world_base * T_base_tool;

// Transform a point from the tool frame into the world frame
Eigen::Vector3d p_tool(0.0, 0.0, 0.1);
Eigen::Vector3d p_world = T_world_tool * p_tool;

// Inverse: exploits the structure R^T and -R^T t
Eigen::Isometry3d T_tool_world = T_world_tool.inverse();

// Homogeneous matrix access
Eigen::Matrix4d H = T_world_tool.matrix();
```

Transform composition is written with **frame-naming conventions** that make chaining self-checking:

$${}^{A}T_{C} = {}^{A}T_{B}\; {}^{B}T_{C}, \qquad {}^{A}p = {}^{A}T_{B}\; {}^{B}p$$

The inner frame subscripts and superscripts must match when reading the product left to right. Name variables `T_a_b` (or `a_T_b`) consistently.

`Isometry3d` composition accumulates rounding error in the rotation part; over many compositions, re-orthonormalize (for example convert to a quaternion, normalize, convert back).

```cpp
void Reorthonormalize(Eigen::Isometry3d& T) {
  Eigen::Quaterniond q(T.linear());
  q.normalize();
  T.linear() = q.toRotationMatrix();
}
```

#### Hat, Vee, and Skew-Symmetric Matrices

The cross product can be expressed as a matrix operation using the skew-symmetric (hat) operator:

$$[\omega]_\times = \begin{bmatrix} 0 & -\omega_z & \omega_y \\ \omega_z & 0 & -\omega_x \\ -\omega_y & \omega_x & 0 \end{bmatrix}, \qquad [\omega]_\times v = \omega \times v$$

```cpp
inline Eigen::Matrix3d Skew(const Eigen::Vector3d& w) {
  Eigen::Matrix3d S;
  S <<     0, -w.z(),  w.y(),
       w.z(),      0, -w.x(),
      -w.y(),  w.x(),      0;
  return S;
}

inline Eigen::Vector3d Vee(const Eigen::Matrix3d& S) {
  return Eigen::Vector3d(S(2, 1), S(0, 2), S(1, 0));
}
```

#### Exponential and Logarithm Maps on SO(3)

The Rodrigues formula maps an axis-angle vector $\omega = \theta \hat{n}$ to a rotation matrix:

$$R = I + \frac{\sin\theta}{\theta}[\omega]_\times + \frac{1 - \cos\theta}{\theta^2}[\omega]_\times^2$$

```cpp
Eigen::Matrix3d ExpSO3(const Eigen::Vector3d& w) {
  const double theta = w.norm();
  if (theta < 1e-8) {
    return Eigen::Matrix3d::Identity() + Skew(w);         // first-order approximation
  }
  const Eigen::Vector3d axis = w / theta;
  return Eigen::AngleAxisd(theta, axis).toRotationMatrix();
}

Eigen::Vector3d LogSO3(const Eigen::Matrix3d& R) {
  Eigen::AngleAxisd aa(R);                                // angle in [0, pi]
  return aa.angle() * aa.axis();
}
```

Libraries such as **Sophus**, **manif**, and **GTSAM** provide complete, numerically careful Lie group implementations (`SO3`, `SE3`) with Jacobians built on Eigen; prefer them over hand-rolled versions for estimation and optimization code.

### Robotics Application Examples

#### Forward Kinematics with Denavit-Hartenberg Parameters

```cpp
// Standard DH: a (link length), alpha (link twist), d (link offset), theta (joint angle)
Eigen::Isometry3d DhTransform(double a, double alpha, double d, double theta) {
  const double ct = std::cos(theta), st = std::sin(theta);
  const double ca = std::cos(alpha), sa = std::sin(alpha);
  Eigen::Matrix4d H;
  H << ct, -st * ca,  st * sa, a * ct,
       st,  ct * ca, -ct * sa, a * st,
        0,       sa,       ca,      d,
        0,        0,        0,      1;
  Eigen::Isometry3d T;
  T.matrix() = H;
  return T;
}

struct DhRow { double a, alpha, d, theta_offset; };

Eigen::Isometry3d ForwardKinematics(const std::vector<DhRow>& dh,
                                    const Eigen::VectorXd& q) {
  Eigen::Isometry3d T = Eigen::Isometry3d::Identity();
  for (std::size_t i = 0; i < dh.size(); ++i) {
    T = T * DhTransform(dh[i].a, dh[i].alpha, dh[i].d, q(i) + dh[i].theta_offset);
  }
  return T;
}
```

#### Damped Least-Squares Inverse Kinematics

Given the task-space error $e \in \mathbb{R}^6$ and the manipulator Jacobian $J \in \mathbb{R}^{6 \times n}$, the damped least-squares (Levenberg-Marquardt style) update is:

$$\Delta q = J^\top \left( J J^\top + \lambda^2 I \right)^{-1} e$$

The damping factor $\lambda > 0$ keeps the step bounded near singularities at the cost of accuracy.

```cpp
Eigen::VectorXd DampedLeastSquaresStep(const Eigen::MatrixXd& J,
                                       const Eigen::VectorXd& e,
                                       double lambda) {
  const Eigen::Index m = J.rows();
  Eigen::MatrixXd JJt = J * J.transpose();
  JJt.diagonal().array() += lambda * lambda;
  // SPD system: LDLT is fast and robust
  return J.transpose() * JJt.ldlt().solve(e);
}

// Iteration sketch
Eigen::VectorXd SolveIk(Eigen::VectorXd q,
                        const Eigen::Isometry3d& target,
                        int max_iter = 100, double tol = 1e-6) {
  for (int k = 0; k < max_iter; ++k) {
    Eigen::Isometry3d current = ForwardKinematics(kDh, q);
    Eigen::Vector6d e;                                    // typedef below
    e.head<3>() = target.translation() - current.translation();
    Eigen::Matrix3d R_err = target.linear() * current.linear().transpose();
    e.tail<3>() = LogSO3(R_err);                          // orientation error in world frame
    if (e.norm() < tol) break;
    Eigen::MatrixXd J = ComputeJacobian(q);               // user-provided
    q += DampedLeastSquaresStep(J, e, 0.05);
  }
  return q;
}
```

`Eigen::Vector6d` is not predefined in every Eigen version; define it yourself:

```cpp
namespace Eigen { using Vector6d = Matrix<double, 6, 1>; using Matrix6d = Matrix<double, 6, 6>; }
```

Adding aliases to namespace `Eigen` is technically discouraged since it modifies a third-party namespace; prefer your own namespace (`using Vector6d = Eigen::Matrix<double, 6, 1>;`).

#### Kalman Filter Update

For state $x$ with covariance $P$, measurement $z = Hx + v$ with noise covariance $R$, the update is:

$$K = P H^\top (H P H^\top + R)^{-1}, \quad x^+ = x + K(z - Hx), \quad P^+ = (I - KH)P(I - KH)^\top + K R K^\top$$

The last expression (Joseph form) preserves symmetry and positive semi-definiteness better than $(I - KH)P$.

```cpp
struct KalmanFilter {
  Eigen::VectorXd x;
  Eigen::MatrixXd P;

  void Predict(const Eigen::MatrixXd& F, const Eigen::MatrixXd& Q) {
    x = F * x;
    P = F * P * F.transpose() + Q;
  }

  void Update(const Eigen::VectorXd& z,
              const Eigen::MatrixXd& H,
              const Eigen::MatrixXd& R) {
    const Eigen::MatrixXd S = H * P * H.transpose() + R;          // innovation covariance
    // K = P H^T S^{-1}: solve S^T K^T = H P^T instead of inverting S
    const Eigen::MatrixXd K = S.ldlt().solve(H * P).transpose();
    x += K * (z - H * x);
    const Eigen::MatrixXd I_KH = Eigen::MatrixXd::Identity(P.rows(), P.cols()) - K * H;
    P = I_KH * P * I_KH.transpose() + K * R * K.transpose();      // Joseph form
    P = 0.5 * (P + P.transpose()).eval();                         // enforce symmetry
  }
};
```

This solves with `S` (symmetric) rather than forming `S.inverse()`. For a fixed-size real-time filter, template the class on state and measurement dimensions so all storage is stack-allocated.

#### Point Cloud Alignment (Kabsch/Umeyama)

Given corresponding point sets, `Eigen::umeyama` estimates the similarity (or rigid) transform:

```cpp
#include <Eigen/Geometry>

// src and dst are 3 x N matrices of corresponding points
Eigen::Matrix4d T = Eigen::umeyama(src, dst, /*with_scaling=*/false);
Eigen::Isometry3d T_iso(T);      // rigid transform mapping src into dst
```

For point clouds with unknown correspondences, ICP variants (PCL, Open3D, `small_gicp`) iterate correspondence search and this alignment step.

#### Covariance Propagation Through a Transform

For $y = f(x)$ with Jacobian $J = \partial f / \partial x$, first-order propagation gives:

$$\Sigma_y \approx J \Sigma_x J^\top$$

```cpp
Eigen::Matrix3d PropagateCovariance(const Eigen::Matrix3d& J, const Eigen::Matrix3d& Sigma_x) {
  Eigen::Matrix3d Sigma_y = J * Sigma_x * J.transpose();
  return 0.5 * (Sigma_y + Sigma_y.transpose());       // symmetrize against rounding
}
```

### Sparse Linear Algebra

Large pose graphs, bundle adjustment, and finite-element problems produce sparse systems.

```cpp
#include <Eigen/Sparse>

using SpMat   = Eigen::SparseMatrix<double>;           // column-major CSC by default
using Triplet = Eigen::Triplet<double>;

std::vector<Triplet> triplets;
triplets.reserve(3 * n);
for (int i = 0; i < n; ++i) {
  triplets.emplace_back(i, i, 2.0);
  if (i > 0)     triplets.emplace_back(i, i - 1, -1.0);
  if (i < n - 1) triplets.emplace_back(i, i + 1, -1.0);
}

SpMat A(n, n);
A.setFromTriplets(triplets.begin(), triplets.end());   // duplicates are summed
A.makeCompressed();

Eigen::VectorXd b = Eigen::VectorXd::Ones(n);

// Direct sparse Cholesky (SPD)
Eigen::SimplicialLDLT<SpMat> solver;
solver.compute(A);                                     // symbolic + numeric factorization
if (solver.info() != Eigen::Success) { /* handle */ }
Eigen::VectorXd x = solver.solve(b);

// Iterative alternative
Eigen::ConjugateGradient<SpMat, Eigen::Lower | Eigen::Upper> cg;
cg.setTolerance(1e-10);
cg.compute(A);
Eigen::VectorXd x_cg = cg.solve(b);
```

**Key Points**

- Assemble with **triplets**, then compress; inserting entries one by one into a compressed matrix is very slow.
- For repeated solves with the same sparsity pattern (nonlinear optimization iterations), call `analyzePattern` once and `factorize` for each new set of values.
- Optional wrappers to third-party solvers (`CholmodSupport`, `UmfPackSupport`, `SuiteSparseQRSupport`, `PardisoSupport`) can be much faster on large problems but bring separate licenses and dependencies.
- Ceres, g2o, GTSAM, and other graph optimizers use Eigen sparse types internally.

### Memory, Alignment, and Real-Time Considerations

#### Fixed-Size Vectorizable Types and Alignment

SIMD instructions prefer aligned memory. Fixed-size Eigen types whose size is a multiple of 16 bytes (for example `Vector2d`, `Vector4f`, `Matrix2d`, `Matrix4d`) are "fixed-size vectorizable" and historically required 16-byte (or 32/64-byte with AVX/AVX-512) alignment.

- **C++17 and later**: aligned `new` is used automatically, so heap allocations of such types are correctly aligned in most cases.
- **C++11/14**: heap allocation of objects containing these members needs `EIGEN_MAKE_ALIGNED_OPERATOR_NEW` in the class and `Eigen::aligned_allocator` for STL containers.
- **Passing by value** of fixed-size vectorizable types is unsafe on some ABIs; pass by `const&`.

```cpp
// Pre-C++17 pattern
struct State {
  Eigen::Vector4d pos_quat;
  EIGEN_MAKE_ALIGNED_OPERATOR_NEW
};

std::vector<Eigen::Vector4d, Eigen::aligned_allocator<Eigen::Vector4d>> points;
```

#### Avoiding Heap Allocation in Real-Time Loops

```cpp
class JacobianController {
 public:
  explicit JacobianController(Eigen::Index dof)
      : J_(6, dof), Jt_(dof, 6), qdot_(dof) {}        // allocate once in the constructor

  // Allocation-free update (assuming sizes match and no resizing is triggered)
  void Step(const Eigen::Ref<const Eigen::VectorXd>& q,
            const Eigen::Ref<const Eigen::Matrix<double, 6, 1>>& twist) {
    UpdateJacobian(q, J_);
    Jt_.noalias() = J_.transpose();
    JJt_.noalias() = J_ * Jt_;
    JJt_.diagonal().array() += damping_ * damping_;
    qdot_.noalias() = Jt_ * JJt_.ldlt().solve(twist);   // see note below
  }

 private:
  Eigen::MatrixXd J_, Jt_;
  Eigen::Matrix<double, 6, 6> JJt_;
  Eigen::VectorXd qdot_;
  double damping_ = 0.05;
};
```

**Key Points**

- Dynamic-size objects allocate on construction and on resizing. Preallocate and reuse them in real-time paths; use `resize` or assignment only during initialization.
- Some decompositions (`LDLT`, `LLT`) constructed from a dynamic-size matrix allocate internally. For hard real-time use, prefer fixed sizes (`Matrix<double, 6, 6>`), preallocated decomposition objects with `compute()` reuse, or verify allocation freedom with tools such as Eigen's `EIGEN_RUNTIME_NO_MALLOC` macro.
- `EIGEN_RUNTIME_NO_MALLOC` with `Eigen::internal::set_is_malloc_allowed(false)` asserts if Eigen allocates inside a guarded region, which helps find hidden allocations during testing.
- Use `Eigen::Matrix<double, 6, Eigen::Dynamic, 0, 6, 20>` to bound a dynamic dimension with stack storage (`MaxRows`, `MaxCols` template parameters).

```cpp
#define EIGEN_RUNTIME_NO_MALLOC
#include <Eigen/Dense>

void RealtimeSection() {
  Eigen::internal::set_is_malloc_allowed(false);
  // ... run the control step, any Eigen heap allocation now triggers an assertion ...
  Eigen::internal::set_is_malloc_allowed(true);
}
```

#### Vectorization and Compiler Flags

Eigen selects SIMD paths at compile time from the target instruction set.

```cmake
# Enable native SIMD on the build machine (do not use for binaries shipped to other hardware)
target_compile_options(demo PRIVATE -O3 -march=native)

# Portable alternative: choose an explicit baseline
# target_compile_options(demo PRIVATE -O3 -mavx2 -mfma)
```

**Key Points**

- Eigen's performance relies on optimization: **debug builds can be one to two orders of magnitude slower**. Profile only optimized builds.
- `-DNDEBUG` disables Eigen's runtime assertions (bounds checks, size checks); keep assertions enabled during development and testing, and decide deliberately for production.
- `-march=native` can embed instructions unavailable on a different robot computer; specify the actual target architecture when cross-compiling (for example `-mcpu=cortex-a72` on ARM).
- Fused multiply-add and vectorization can change floating-point results slightly between builds; use tolerance-based comparisons in tests.
- Behavior and performance vary by compiler, version, and hardware; benchmark on target [Unverified for any specific workload without measurement].

#### Multithreading

Eigen can parallelize large dense matrix products with OpenMP when enabled.

```cmake
find_package(OpenMP REQUIRED)
target_link_libraries(demo PRIVATE OpenMP::OpenMP_CXX)
```

```cpp
Eigen::setNbThreads(1);    // disable internal parallelism in latency-critical code
```

In real-time systems, set the thread count to 1 to keep timing predictable and avoid contention with the control threads. Eigen objects are not internally synchronized; concurrent read access is safe, concurrent modification requires external synchronization.

### Numerical Robustness

| Issue | Symptom | Mitigation |
| --- | --- | --- |
| Ill-conditioning | Large residuals, noisy solutions | Check condition number via SVD, scale variables, regularize (Tikhonov), use QR/SVD |
| Loss of symmetry | Covariance no longer symmetric, Cholesky fails | Symmetrize `0.5 * (P + P.transpose())`, use Joseph-form updates |
| Loss of positive definiteness | `LLT` reports `NumericalIssue` | Add a small diagonal jitter, project eigenvalues to a floor, use square-root filters |
| Rotation drift | Matrix no longer orthonormal | Re-orthonormalize via quaternion or SVD projection |
| Singular configurations | Jacobian near rank-deficient, huge joint velocities | Damped least squares, singular value truncation, task prioritization |
| Catastrophic cancellation | Small differences of large numbers | Reformulate, use higher precision (`long double`) for offline analysis |
| NaN/Inf propagation | One bad sensor sample poisons the state | Validate inputs with `allFinite()` at trust boundaries |

```cpp
// Project a nearly-orthonormal matrix onto SO(3) via SVD
Eigen::Matrix3d ProjectToSO3(const Eigen::Matrix3d& M) {
  Eigen::JacobiSVD<Eigen::Matrix3d> svd(M, Eigen::ComputeFullU | Eigen::ComputeFullV);
  Eigen::Matrix3d R = svd.matrixU() * svd.matrixV().transpose();
  if (R.determinant() < 0) {                       // fix reflection
    Eigen::Matrix3d U = svd.matrixU();
    U.col(2) *= -1.0;
    R = U * svd.matrixV().transpose();
  }
  return R;
}

// Guard against invalid data
if (!measurement.allFinite()) { /* reject sample */ }
```

Floating-point tolerances such as `1e-8` above are illustrative and should be chosen from the problem's scaling and required accuracy.

### Interoperability

#### ROS 2 and tf2

```cpp
#include <tf2_eigen/tf2_eigen.hpp>
#include <geometry_msgs/msg/transform_stamped.hpp>
#include <geometry_msgs/msg/pose.hpp>

// geometry_msgs::Pose <-> Eigen::Isometry3d
geometry_msgs::msg::Pose pose_msg;
Eigen::Isometry3d T;
tf2::fromMsg(pose_msg, T);
geometry_msgs::msg::Pose back = tf2::toMsg(T);

// TransformStamped <-> Isometry3d
geometry_msgs::msg::TransformStamped ts;
Eigen::Isometry3d T2 = tf2::transformToEigen(ts);
```

Header names and function availability differ between ROS 2 distributions (`tf2_eigen.h` versus `.hpp`); verify for your distribution.

#### Raw Buffers, OpenCV, and Other Libraries

```cpp
#include <opencv2/core/eigen.hpp>

cv::Mat cv_mat;
Eigen::MatrixXd eigen_mat;
cv::cv2eigen(cv_mat, eigen_mat);
cv::eigen2cv(eigen_mat, cv_mat);

// Zero-copy view of a std::vector
std::vector<double> data(9);
Eigen::Map<Eigen::Matrix3d> view(data.data());

// Mapping sensor_msgs PointCloud2 or a float array
const float* xyz = reinterpret_cast<const float*>(cloud_bytes);
Eigen::Map<const Eigen::Matrix<float, 3, Eigen::Dynamic>> points(xyz, 3, num_points);
```

Row-major versus column-major layout mismatches are the most common bug when mapping externally-owned buffers; specify the storage order explicitly in the `Map` type.

Other integration points include **Sophus** and **manif** (Lie groups), **Ceres Solver** and **g2o** (nonlinear optimization), **PCL** and **Open3D** (point clouds), **Pinocchio** and **Drake** (rigid-body dynamics), **OSQP-Eigen** and **qpOASES** (quadratic programming for MPC), and **pybind11** with `pybind11/eigen.h` for Python bindings.

```cpp
#include <pybind11/pybind11.h>
#include <pybind11/eigen.h>

Eigen::Matrix3d rotate_z(double theta) {
  return Eigen::AngleAxisd(theta, Eigen::Vector3d::UnitZ()).toRotationMatrix();
}

PYBIND11_MODULE(robotmath, m) { m.def("rotate_z", &rotate_z); }
```

pybind11 converts Eigen types to NumPy arrays, copying by default; use `Eigen::Ref` to expose views without copies. Column-major and row-major NumPy layouts affect whether a copy occurs.

### Testing Linear Algebra Code

```cpp
#include <gtest/gtest.h>
#include <Eigen/Dense>

TEST(Geometry, InverseRecoversIdentity) {
  Eigen::Isometry3d T = Eigen::Isometry3d::Identity();
  T.rotate(Eigen::AngleAxisd(0.7, Eigen::Vector3d(1, 2, 3).normalized()));
  T.pretranslate(Eigen::Vector3d(0.3, -0.4, 1.2));

  Eigen::Matrix4d I = (T * T.inverse()).matrix();
  EXPECT_TRUE(I.isApprox(Eigen::Matrix4d::Identity(), 1e-12));
}

TEST(Solver, ResidualIsSmall) {
  Eigen::MatrixXd A = Eigen::MatrixXd::Random(50, 5);
  Eigen::VectorXd x_true = Eigen::VectorXd::Random(5);
  Eigen::VectorXd b = A * x_true;
  Eigen::VectorXd x = A.colPivHouseholderQr().solve(b);
  EXPECT_LT((x - x_true).norm(), 1e-9);
}
```

- Use `isApprox` (relative comparison) for general matrices and `isMuchSmallerThan` or explicit absolute tolerances when comparing to zero, since `isApprox` against a zero matrix is ill-defined.
- Test properties (orthogonality $R^\top R = I$, $\det R = 1$, symmetry of covariances, residual norms) rather than only hard-coded numbers.
- Test at edge cases: identity rotations, rotations by exactly $\pi$, near-singular Jacobians, zero-length vectors passed to `normalized()`.
- Run sanitizers (ASan, UBSan) and, for real-time code, the `EIGEN_RUNTIME_NO_MALLOC` guard in a test build.

### Performance Guidance

```mermaid
flowchart TD
    A[Slow Eigen code?] --> B{Optimized build?<br/>-O2/-O3, NDEBUG}
    B -->|No| C[Rebuild optimized]
    B -->|Yes| D{Fixed sizes possible?}
    D -->|Yes| E[Use fixed-size types and block&lt;R,C&gt;]
    D -->|No| F{Temporaries in hot loop?}
    F -->|Yes| G[Preallocate, use noalias, Ref parameters]
    F -->|No| H{Large dense products?}
    H -->|Yes| I[Enable SIMD flags; consider BLAS/OpenMP backend]
    H -->|No| J{Sparse structure?}
    J -->|Yes| K[Use Sparse module and reuse symbolic factorization]
    J -->|No| L[Profile with perf / VTune / callgrind]
```

**Key Points**

- Prefer **fixed-size** types for anything of dimension up to roughly 4x4 and often up to 6x6 or beyond; loop unrolling and stack allocation dominate performance for these sizes.
- Use `.noalias()` for matrix products only when the destination does not alias an operand.
- Choose **column-major** storage unless interoperating with row-major data, and iterate in storage order.
- Avoid repeated `inverse()`; factor once and solve multiple right-hand sides in one call (`solve(B)` with a matrix `B`).
- Consider `EIGEN_USE_BLAS` or `EIGEN_USE_MKL_ALL` to delegate large dense operations to an optimized BLAS/LAPACK backend [verify supported functions and licensing].
- Evaluate expressions once with `.eval()` when a subexpression is reused, otherwise it is recomputed at each use.
- Measure before optimizing; use micro-benchmarks (Google Benchmark) on target hardware.

### Common Pitfalls

- **`auto` with Eigen expressions**: yields dangling references or repeated evaluation. Use explicit types or `.eval()`.
- **Aliasing**: `x = x.transpose()` or overlapping block assignments produce wrong results silently for dynamic matrices. Use `transposeInPlace()` or `.eval()`.
- **Quaternion coefficient order**: constructor `(w, x, y, z)` versus storage and ROS `(x, y, z, w)`.
- **Unnormalized quaternions**: rotation and conversion functions assume unit norm; normalize after arithmetic and after deserialization.
- **Euler angle ambiguity**: `eulerAngles()` conventions and ranges surprise users; avoid Euler angles in internal state.
- **`Matrix * Array` mixing**: mixing `Matrix` and `Array` operands in one expression is a compile error; convert explicitly with `.array()` and `.matrix()`.
- **Explicit inversion**: `A.inverse() * b` is slower and less accurate than a decomposition solve for larger systems.
- **Dynamic allocation in control loops**: constructing `MatrixXd` or decomposition objects inside the real-time callback.
- **Debug-build benchmarks**: misleading by large factors.
- **Alignment assertions** in pre-C++17 code with fixed-size vectorizable members in heap-allocated classes or STL containers.
- **Uninitialized matrices**: `Eigen::Matrix3d M;` contains garbage; initialize with `Zero()`, `Identity()`, or explicit values.
- **Mixed scalar types**: `double` and `float` operands do not mix implicitly; cast with `.cast<float>()`.
- **Dangling maps**: `Eigen::Map` over a buffer that is freed or moved.
- **Comparing floating-point results exactly**: use tolerance-based comparison.
- **Row-major buffer read as column-major**: silent transposition when mapping externally supplied data.
- **Pass-by-value of Eigen types in functions** on some ABIs or as non-const, forcing copies; pass by `const&` or `Eigen::Ref`.
- **Ignoring solver status**: `LLT`/`LDLT` `info()` is not checked, and failures propagate as garbage.
- **Assuming `-ffast-math` is harmless**: it can break NaN checks (`allFinite`) and change numerical behavior; test carefully if enabled.

### Conclusion

Eigen provides the linear algebra vocabulary of modern robotics C++: fixed-size vectors and matrices for kinematics and control, decompositions for least squares and estimation, a geometry module for rotations and rigid transforms, and sparse solvers for large optimization problems. Its expression-template design delivers strong performance when used with awareness of evaluation, aliasing, storage order, alignment, and allocation behavior. Reliable robotics code pairs Eigen with explicit frame-naming conventions, solver selection driven by matrix structure and conditioning, allocation-free real-time paths, tolerance-based testing, and vetted Lie-group libraries where estimation demands them.

**Next Steps**

- Implement forward kinematics for a 6-DOF arm with `Isometry3d`, verify against a known configuration, and test the composition and inverse properties with GoogleTest.
- Build a damped least-squares IK solver, then compare `LDLT`, `ColPivHouseholderQR`, and SVD-based pseudoinverse solutions near a singular configuration.
- Write an allocation-free extended Kalman filter templated on state and measurement dimensions, and enforce it with `EIGEN_RUNTIME_NO_MALLOC`.
- Assemble a 2D pose graph in `SparseMatrix` with triplets, solve it with `SimplicialLDLT`, and reuse the symbolic factorization across iterations.
- Benchmark fixed-size versus dynamic-size operations and different compiler flags on the actual robot hardware.
- Bind a small Eigen-based kinematics library to Python with pybind11 and verify layout and copy behavior.

**Related Topics**

- Lie groups and Lie algebras for robotics (SO(3), SE(3), Sophus, manif)
- Rigid-body dynamics libraries (Pinocchio, Drake, RBDL)
- Nonlinear least squares and factor graphs (Ceres, g2o, GTSAM)
- Quadratic programming and model predictive control (OSQP, qpOASES, acados)
- Kalman filtering, EKF, UKF, and error-state formulations
- Numerical linear algebra fundamentals (conditioning, backward stability)
- BLAS, LAPACK, and vendor-optimized math libraries
- SIMD programming and auto-vectorization in C++
- Real-time C++ practices (allocation-free design, lock-free structures)
- Transform management with tf2 and frame conventions (REP 103, REP 105)
- Python bindings with pybind11 and NumPy interoperability
- Point cloud processing with PCL and Open3D