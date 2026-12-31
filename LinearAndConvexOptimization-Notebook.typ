#set text(lang: "zh", region: "cn")
#import "template.typ": *
#set text(font: (font-en, font-song))
#show strong: set text(font: (font-en, font-hei), weight: "regular")
#show emph: text.with(font: (font-en, font-kai), style: "normal")
#show: frame-style(styles.hint)
#show: ilm.with(
  title: [线性优化与凸优化],
  author: "Closure",
  figure-index: (enabled: true),
  raw-text: (
    custom-font: ("JetBrains Mono", "Noto Sans SC"),
  ),
)
#set math.equation(numbering: none)

= Introduction
== Linear Least Squares Regression
$ min_(w in RR^n, b in RR) sum_(i=1)^m (x_i^T w + b - y_i)^2 = min_(w in RR^n, b in RR) norm(X w + b - y)^2 $
== Binary Classification
$ cases(f(x_i) > 0 "iff" y_i = 1, f(x_i) < 0 "iff" y_i = -1) <=> y_i f(x_i) > 0 $
=== Logistic Regression
$ p (y | x) = sigma(y f(x)) = sigma(y(w^T x + b)) $
$ sigma(z) = 1 / (1 + e^(-z)) $
$ max_(w,b) L(w, b) = product_(i=1)^m p(y_i | x_i) $
$ min_(w,b) "NLL"(w, b) = - log L(w, b) = sum_(i=1)^m log(1 + e^(-y_i (x_i^T w + b))) $
=== Support Vector Machine
Assume data is linearly separable, i.e. exists hyperplane $w^T x + b = 0$ s.t. $ y_i (w^T x_i + b) > 0, forall i $
- distance from $x_i$ to $P$
$ "dist"(x_i, P) = abs(w^T x_i + b) / norm(w) $
- margin
$ min_(1 <=i <=m) abs(w^T x_i + b) / norm(w) $
- SVM
$ max_(w, b) min_(1<=i<=m) abs(w^T x_i + b) / norm(w) $
$ y_i (w^T x_i + b) > 0 $
Not easy to solve in this form.

Problem equivalent to
$ min_(tilde(w), tilde(b)) 1/2 norm(tilde(w))^2 $
$ y_i (tilde(w)^T x_i + tilde(b)) >= 1 $

#proof[][
  $ max_(w, b) min_(1<=i<=m) abs(w^T x_i + b) / norm(w) = max_(w, b) (min_(1<=i<=m) abs(w^T x_i + b)) / norm(w) $

  Try to get rid of $min_(1<=i<=m) abs(w^T x_i + b) = min_(1<=i<=m) y_i (w^T x_i + b)$

  For $alpha > 0$, $tilde(w) = alpha w$ and $tilde(b) = alpha b$ determine the same hyperplane $P$

  Choosing $alpha$ properly, we can assume $min_(1<=i<=m) y_i (tilde(w)^T x_i + tilde(b)) = 1$

  Note that now $y_i (tilde(w)^T x_i + tilde(b)) > 0$ is redundant

  Also note that $max_(tilde(w),tilde(b)) 1/norm(w)$ is equivalent to $min_(tilde(w), tilde(b)) 1/2 norm(tilde(w))^2$

  The problem is thus equivalent to problem $P_1$:

  $ min_(w,b) 1/2 norm(tilde(w))^2 $
  $ Omega_1: min_(1<=i<=m) y_i (tilde(w)^T x_i + tilde(b)) = 1 $

  We now prove $P_1$ is equivalent to $P_2$:
  $ min_(tilde(w), tilde(b)) 1/2 norm(tilde(w))^2 $
  $ Omega_2: y_i (tilde(w)^T x_i + tilde(b)) >= 1 $

  Note that $Omega_1 subset.eq Omega_2$

  We only need to prove $forall (tilde(w), tilde(b)) in Omega_2 \\ Omega_1, (tilde(w), tilde(b))$ must not be optimal in $P_2$

  Suppose $exists (w^*, b^*) in Omega_2 \\ Omega_1, (w^*, b^*)$ is optimal in $P_2$

  $ min_(1<=i<=m) y_i (w^(*T) x_i + b^*) = c > 1 $

  $ w^' = w^* / c, b^' = b^* / c $

  $ min_(1<=i<=m) y_i (w^('T) x_i + b^') = 1 $

  $(w^', b^') in Omega_1$, but $norm(w^') < norm(w^*)$, $(w^', b^')$ is better than $(w^*, b^*)$, contradiction!
]

Hard margin SVM requires linear separability. When not linearly separable, use soft margin SVM
introducing slack variables $xi = (xi_1, dots, xi_m)$
$ min_(w,b,xi) 1/2 norm(w)^2 + C sum_(i=1)^m xi_i $
$ y_i (w^T x_i + b) >= 1 - xi_i $
$ xi >= 0 $
=
== Existence of Solution
#theorem[Extreme Value Theorem][

  If $f$ is continuous on a nonempty compact set $K$, then $f$ attains its maximum
  and minimum on $K$, i.e. there exist $x_1, x_2 in K$ s.t.
  $ f(x_1) <= f(x) <= f(x_2), forall x in K $
]

#definition[Coercive][A function $f$ is called coercive if $f(x) -> + infinity$ as $norm(x) -> infinity$]

#corollary[][

  If $f$ if continuous on $RR^n$ and coercive, then the global min exists
  i.e. there exists $x^*$ s.t.
  $ f(x^*) <= f(x), forall x $
]


#definition[Local Minimum][

  $x^* in Omega$ is a local minimum if $exists epsilon > 0$
  $ f(x^*) <= f(x), forall x in Omega inter B(x^*,epsilon) $
  $x^*$ is a strict local minimum if strict inequality holds for $x != x^*$
]
== First-Order Condition for Unconstrained Problems
#theorem[First-Order Necessary Condition for Unconstrained Problems][

  If $x^*$ is a local minimum and $f$ is differentiable,
  $ nabla f(x^*) = 0 $
]
#proof[][

  Let $d in RR^n$ and take sufficiently small $t > 0$.
  $ g(t) = f(x^* + t d) $
  $ g(t) >= g(0) => (g(t) - g(0))/t >= 0 => g^' (0) >= 0 => d^T nabla f(x^*) >= 0 $
  Let $d = - nabla f(x^*)$
  $ norm(nabla f(x^*))^2 <= 0 => nabla f(x^*) = 0 $

]
#definition[Stationary Point][
  $nabla f(x^*) = 0$]

#theorem[First-Order Necessary Condition for Constrained Problems][

  If $x^*$ is a local minimum,

  If $x^*$ is in the interior of $Omega$, then $nabla f (x^*) = 0$

  Otherwise, $d^T nabla f(x^*) >= 0$ for any feasible direction $d$ at $x^*$
]
== Second-Order Condition for Unconstrained Problems
#proposition[Rayleigh Quotient][

  $A$ is symmetric, $x != 0$
  $ lambda_min <= (x^T A x) / (x^T x) <= lambda_max $
]
#proof[][
  $ x^T A x = x^T Q Lambda Q^T x = tilde(x)^T Lambda tilde(x) = sum_i lambda_i tilde(x)_i^2 $
]

#theorem[Second-Order Necessary Condition][

  If $x^*$ is a local minimum and $f$ is twice continuously differentiable,
  $ nabla^2 f(x^*) succ.eq 0 $
]
#proof[][
  $ f(x^* + t d) = f(x^*) + t^2/2 d^T nabla^2 f(x^*) d + o(t^2 norm(d)^2) >= f(x^*) $
  $ 1/2 d^T nabla^2 f(x^*) d + o(norm(d)^2) >= 0, t->0 $
  Taking $t->0$ yields $ d^T nabla^2 f (x^*) d >= 0 $
]
#theorem[Second-Order Sufficient Condition][

  $f$ is twice continuously differentiable.
  + $nabla f(x^*) = 0$
  + $nabla^2 f(x^*) succ 0$
  then $x^*$ is a local minimum.
]
#proof[][

  Suppose $d != 0$
  $
    f(x^* + d) & = f(x^*) + 1/2 d^T nabla^2 f(x^*) d + o(norm(d)^2) \
               & >= f(x^*) + 1/2 lambda_min norm(d)^2 - epsilon norm(d)^2 \
               & > f(x^*)
  $

]
#note[][
  The second condition $nabla^2 f(x^*) succ 0$ cannot be replaced by $nabla^2 f(x^*) succ.eq 0$
]
=
== Convex Sets
#note[][Often use notation $overline(theta) = 1 - theta$]
#note[Lines, Line Segments and Rays][

  Given $x != y in RR^n$
  - line $ theta x + overline(theta) y, theta in RR $
  - ray $ theta x + overline(theta) y, theta >= 0 $
  - line segment $ theta x + overline(theta) y, 0 <= theta <= 1 $
]



#definition[Convex Sets][

  $C$ is convex if
  $ x in C, y in C, theta in [0, 1] => theta x + overline(theta) y in C $
  i.e. $C$ is closed under convex combination.
]

#note[Examples of Convex Sets][
  - $emptyset$, $RR^n$, points, lines, line segments, rays
  - hyperplane $P = {x in RR^n : w^T x = b}$
  - halfspace $H = {x in RR^n : w^T x <= b}$
]

#proposition[Set Intersection Preserves Convexity][

  The intersection of convex sets is convex.
]

#note[Examples of Convex Sets][
  - affine space $S = {x in RR^n: A x = b}$
  - polyhedron $P = {x in RR^n: A x <= b}$ or more generally ${x in RR^n: A x <= b, C x = d}$
]

#proposition[Norm Balls Are Convex][

  A closed ball $overline(B) (x_0, r) = {x in RR^n : norm(x - x_0) <= r}$ is convex.
]

#proof[][
  $
    norm((theta x_1 + overline(theta) x_2) - x_0) & = norm(theta(x_1 - x_0) + overline(theta)(x_2 - x_0)) \
                                                  & <= norm(theta(x_1 - x_0)) + norm(overline(theta)(x_2 - x_0)) \
                                                  & <= theta r + overline(theta) r \
                                                  & = r
  $
]

#note[][
  True for any norm $norm(dot)$.
]

#note[][
  Open balls are also convex.
]

#proposition[Ellipsoids Are Convex][

  An ellipsoid $cal(E) = {x_0 + A u: norm(u)_2 <= 1}, A in RR^(n times n), A succ O$ is convex.
]

#proof[][
  Using affine transformation preserves convexity, $cal(E)$ is convex.
]
#note[][Often written as $cal(E) = {x: (x - x_0)^T P^(-1) (x-x_0) <= 1}, P = A A^T succ 0$]

#proposition[Affine Transformation Preserves Convexity][

  If $C$ is convex, $f$ is an affine transformation, then $f(C)$ is convex.
]

#proof[][

  Affine transformation satisfies
  $ f(theta x_1 + overline(theta) x_2) = theta f(x_1) + overline(theta) f(x_2) $
  $ x_1, x_2 in C => theta x_1 + overline(theta) x_2 in C $
  $
    theta y_1 + overline(theta) y_2 & = theta f(x_1) + overline(theta) f(x_2) \
                                    & = f(theta x_1 + overline(theta) x_2) in f(C)
  $
]
#proposition[Affine Transformation Preserves Convexity][

  If $C$ is convex, $f$ is an affine transformation, then $f^(-1) (C)$ is convex.
]

#proof[][

  Affine transformation satisfies
  $ f(theta x_1 + overline(theta) x_2) = theta f(x_1) + overline(theta) f(x_2) $
  $ y_1, y_2 in C => theta y_1 + overline(theta) y_2 in C $
  $
    f(theta x_1 + overline(theta) x_2) & = theta f(x_1) + overline(theta) f(x_2) \
                                       & = theta y_1 + overline(theta) y_2 in C
  $
  $ theta x_1 + overline(theta) x_2 in f^(-1) (C) $

]

#definition[Convex Combination][
  $ sum_(i=1)^m theta_i x_i = theta_1 x_1 + theta_2 x_2 + dots + theta_m x_m $
  where $theta_i >= 0$ and $sum_(i=1)^m theta_i = 1$
]

#theorem[][

  If $C$ is convex, $x_i in C$, then any convex combination $sum_(i=1)^m theta_i x_i in C$
]

#proof[][

  $y_1 = x_1$
  $ y_k = sigma_(k-1) / sigma_k y_(k-1) + theta_k / sigma_k x_k, k>= 2 $
  where
  $ sigma_k = sum_(i=1)^k theta_i $
  Note
  $ y_m = sum_(i=1)^m theta_i x_i $
]
#definition[Convex Hull][

  The convex hull of a set $S$, denoted $"conv" S$, is the smallest convex set containing $S$, i.e.
  + $S subset "conv" S$
  + $"conv" S$ is convex
  + If $S subset S^'$ and $S^'$ is convex, then $"conv" S subset S^'$
]

#theorem[][

  $"conv" S$ is the set of all convex combinations of points in $S$, i.e.
  $ "conv" S = {sum_(i=1)^m theta_i x_i: m in NN; x_i in S; theta_i >=0; sum_(i=1)^m theta_i = 1} $
]
#proof[][

  + Let $m=1$. Trivial.
  + $
      theta x + overline(theta) x^' = theta sum_(i=1)^m theta_i x_i + overline(theta) sum_(i=1)^n theta_i^' x_i^' = sum_(i=1)^m theta theta_i x_i + sum_(i=1)^n overline(theta) theta_i^' x_i^'
    $
    where $ sum_(i=1)^m theta theta_i + sum_(i=1)^n overline(theta) theta_i^' = 1 $
  + If $S subset S^'$ and $S^'$ is convex,

    $forall x in "conv" S$, $x = sum_(i=1)^m theta_i x_i$

    Since $x_i in S subset S^'$, $S^'$ is convex, thus

    $x = sum_(i=1)^m theta_i x_i in S^'$

    $"conv" S subset S^'$
]

#definition[Affinely Independent Points][

  $m+1$ points $x_0, x_1, dots, x_m in RR^n$ are affinely independent if $x_1 - x_0, dots, x_m - x_0$ are linearly independent.
]

#proposition[][

  $x_0, x_1, dots, x_m in RR^n$ are affinely independent iff
  $ sum_(i=0)^m c_i x_i = 0 "and" sum_(i=0)^m c_i = 0 => c_i = 0 $
]

#note[][

  In $RR^n$, the maximum number of affinely independent points is $n+1$.
]

#definition[Simplex][

  An m-simplex is the convex hull of $m+1$ affinely independent points.
  $ "conv"{x_0, dots, x_m} = {theta_0 x_0 + dots + theta_m x_m: theta >=0, 1^T theta = 1} $
]

#definition[Examples of Simplexes][
  - Probability n-simplex in $RR^(n+1)$
    $ Delta_n = {theta in RR^(n+1): theta >= 0, 1^T theta = 1} $
  - Unit n-simplex in $RR^n$
    $ Delta_n^' = {theta^' in RR^(n): theta^' >= 0, 1^T theta^' <= 1} $
]

#definition[Cone][

  A set $C$ is a cone if $x in C, theta >=0 => theta x in C$
]


#proposition[][

  A set $C$ is a convex cone iff
  $ x_1, x_2 in C, theta_1, theta_2 >=0 => theta_1 x_1 + theta_2 x_2 in C $
  i.e. $C$ is closed under conic combination.
]

#proof[][

  $=>$
  $
    theta_1 x_1 + theta_2 x_2 = (theta_1 + theta_2)(theta_1 / (theta_1 + theta_2) x_1 + theta_2 / (theta_1 + theta_2) x_2)
  $
  $
    x_1, x_2 in C &=>^("convexity") theta_1 / (theta_1 + theta_2) x_1 + theta_2 / (theta_1 + theta_2) x_2 in C \ &=>^("conic") (theta_1 + theta_2)(theta_1 / (theta_1 + theta_2) x_1 + theta_2 / (theta_1 + theta_2) x_2) in C
  $

  $arrow.l.double$ is trivial.
]

#definition[Conic Hull][

  The conic hull of a set $S$, denoted $"cone"(S)$, is the smallest convex cone containing $S$.
  + $S subset "cone" S$
  + $"cone" S$ is a convex cone
  + If $S subset S^'$ and $S^'$ is a convex cone, then $"cone" S subset S^'$
]

#proposition[][

  $"cone"(S)$ is the set of all conic combinations of points in $S$, i.e.
  $ "cone"(S) = {sum_(i=1)^m theta_i x_i: m in NN; x_i in S; theta_i >= 0} $
]
== Projection & Separation
All norms are Euclidean norm in this section.
#definition[Point-Set Distance][

  $ "dist"(x, C) = inf_(z in C) norm(x - z) $
]
#theorem[Projection][

  If $C$ is nonempty, closed and convex, then $forall x$, there is a unique $hat(x) in C$ s.t.
  $ "dist"(x, C) = norm(x - hat(x)) $
  $hat(x)$ is called the projection of $x$ onto $C$ and denoted by $hat(x) = cal(P)_C (x)$
]

#proof[][

  First show existence.

  Let $z_0 in C$. Then $"dist"(x, C) <= norm(x - z_0)$

  $ K = {z in C: norm(x - z) <= norm(x - z_0)} = C inter overline(B)(x, norm(x - z_0)) $
  $norm(x - z)$ is continuous (1-Lipschitz continuous) in $K$, $K$ compact $=>$ Existence of minimizer.

  Then show uniqueness.

  Suppose $hat(x)_1, hat(x)_2 in C$ satisfy $"dist"(x, C) = norm(x - hat(x)_1) = norm(x - hat(x)_2)$

  $hat(x)_c = (hat(x)_1 + hat(x)_2)/2 in C$ by convexity
  $ norm(x - hat(x)_c) >= "dist"(x, C) $
  Using the identity
  $ norm(y + z)^2 + norm(y - z)^2 = 2 norm(y)^2 + 2 norm(z)^2 $
  $
    norm(hat(x)_1 - hat(x)_2)^2 & = 2 norm(x - hat(x)_1)^2 + 2 norm(x - hat(x)_2)^2
                                  - norm(2x - (hat(x)_1 + hat(x)_2))^2 \
                                & = 4 "dist"(x, C)^2 - 4 norm(x - x_c)^2 <= 0
  $
  $ hat(x)_1 = hat(x)_2 $
]
#note[][
  $ cal(P)_C (x) = x <=> x in C $
]

#proposition[][

  Let $C subset RR^n$ be nonempty, closed and convex. Given $hat(x) in C, hat(x) = cal(P)_C (x)$ iff
  $ chevron(x-hat(x)"," z - hat(x)) <= 0, forall z in C $
]
#proof[][
  #intuition[][Introduce $t$ to make $norm(z - hat(x))^2$ a higher-order term as $t->0$.]
  Note $hat(x) + t(z - hat(x)) in C$, $forall z in C, t in [0, 1]$.

  $
    hat(x) = cal(P)_C (x) & <=> norm(x - hat(x) - t(z - hat(x)))^2 >= norm(x - hat(x))^2,
                            quad forall z in C, t in [0, 1] \
                          & <=> -2t chevron(x - hat(x)"," z - hat(x))
                            + t^2 norm(z - hat(x))^2 >= 0,
                            quad forall z in C, t in [0, 1] \
                          & <=> chevron(x - hat(x)"," z - hat(x)) <= 0,
                            quad forall z in C
  $
]
#proof[][

  $hat(x)$ is the minimizer of $f(z) = 1/2 norm(z - x)^2$

  Using the first-order necessary condition for constrained problems,

  $d^T nabla f(hat(x)) >= 0$ for any feasible direction $d$ at $hat(x)$.
  Let $d = z - hat(x)$
  $ nabla f(z) = z - x $
  $ (z - hat(x))^T (hat(x) - x)) >= 0 $
  $ chevron(x-hat(x)"," z - hat(x)) <= 0, forall z in C $
]
#corollary[Nonexpansiveness of Projection][

  $ norm(cal(P)_C (x) - cal(P)_C (y)) <= norm(x - y) $
]
#proof[][

  Let $hat(x) = cal(P)_C (x)$, $hat(y) = cal(P)_C (y)$.

  $
    norm(x - y)^2 & = norm(hat(x) - hat(y))^2
                    + norm(x - y - (hat(x) - hat(y)))^2
                    + 2 chevron(x - y - (hat(x) - hat(y))"," hat(x) - hat(y)) \
                  & >= norm(hat(x) - hat(y))^2
                    - 2 underbrace(chevron(y - hat(y)"," hat(x) - hat(y)), <= 0)
                    - 2 underbrace(chevron(x - hat(x)"," hat(y) - hat(x)), <= 0) \
                  & >= norm(hat(x) - hat(y))^2
  $
]

#corollary[Strict Separation][

  Let $C subset RR^n$ be nonempty, closed and convex. For $x_0 in.not C$, there exists a  $w in RR^n \\ {0}$ s.t.
  $ sup_(x in C) chevron(w"," x)<chevron(w"," x_0) $
]

#proof[][

  Let $hat(x)_0 = cal(P)_C (x_0)$ and $w = x_0 - hat(x)_0$.
  Since $x_0 in.not C$ and $hat(x)_0 in C$, $w != 0$.


  $
    chevron(w"," x - hat(x)_0) <= 0
  $

  Thus,

  $
    chevron(w"," x)
    <= chevron(w"," hat(x)_0)
    = chevron(w"," x_0) - chevron(w"," w)
  $

  Taking supremum over $C$,

  $
    sup_(x in C) chevron(w"," x)
    <= chevron(w"," x_0) - chevron(w"," w)
    < chevron(w"," x_0)
  $
]


#definition[Boundary][
  $ partial C = overline(C) \\ "int" C $

]

#theorem[Supporting Hyperplane Theorem][

  If $C$ is nonempty, convex set and $x_0 in partial C$, then there exists $w in RR^n \\ {0}$ s.t.
  $ chevron(w"," x) <= chevron(w"," x_0), forall x in C $
  $P = {x: w^T x = w^T x_0}$ is called a supporting hyperplane to $C$ at $x_0$
]
#proof[][
  #lemma[][If $C$ is convex, then $"int" C = "int" overline(C), partial C = partial overline(C)$]
  $x_0 in partial C => x_0 in partial overline(C)$

  $exists {x_k} "s.t." x_k in.not overline(C), x_k -> x_0 "as" k -> infinity$

  $exists w_k != 0$ s.t.$chevron(w_k"," x) < chevron(w_k"," x_k), forall x in C$

  By rescaling, we can assume $norm(w_k) = 1$

  Since ${w_k}$ is bounded after normalization, by the Bolzano-Weierstrass Theorem, ${w_k}$ has a convergent subsequence $w_k_i -> w$.



  $ chevron(w_k_i"," x) < chevron(w_k_i"," x_k_i), forall x in C $
  Take $i -> infinity$
  $ chevron(w"," x) <= chevron(w"," x_0), forall x in C $
]

#theorem[Separating Hyperplane Theorem][

  If $C_1, C_2$ are nonempty, convex sets in $RR^n$ with $C_1 inter C_2 = emptyset$, then $C_1$ and $C_2$ can be separated by a hyperplane, i.e. $exists w in RR^n \\ {0}, b in RR$ s.t.
  $ w^T x <= b, forall x in C_1 $
  $ w^T x >= b, forall x in C_2 $
  $P={x: w^T x = b}$ is called a separating hyperplane for $C_1$ and $C_2$.
]

#proof[][
  #lemma[][If $C_1, C_2$ are two nonempty convex sets s.t. $C_1 inter C_2 = emptyset$, then $C = C_1 - C_2 = {x_1 - x_2: x_1 in C_1, x_2 in C_2}$ is a nonempty convex set and $0 in.not C$
  ]

  We only need to show that $exists w != 0$ s.t.
  $ w^T x_1 <= w^T x_2, forall x_1 in C_1, x_2 in C_2 $
  Then we can take $ b = sup_(x_1 in C_1) w^T x_1 in RR $
  Let $C = C_1 - C_2$. The above inequality is equivalent to
  $ chevron(w"," x) <= 0, forall x in C $
  Since $0 in.not C$, there are two cases.
  + If $0 in.not overline(C)$, use that a closed convex set can be strictly separated from a point not in it.
  + If $0 in partial C$, use the supporting hyperplane theorem.

]

#lemma[Farkas' Lemma][

  Given $A in RR^(m times n), b in RR^m$, exactly one of the following sets is empty,
  + $S_1 = {x in RR^n: A x = b, x >= 0}$
  + $S_2 = {y in RR^m: A^T y <= 0, b^T y > 0}$
  #intuition[][
    $ S_1 != emptyset <=> b in "cone"A $
    $ S_2 != emptyset <=> b in.not "cone"A $
  ]
]
#proof[][

  Only need to show
  $ S_1 != emptyset <=> b in "cone"A $
  $ S_2 != emptyset <=> b in.not "cone"A $
  $S_1 != emptyset <=> b in "cone"A$ is trivial.

  $=>$

  $exists y_0 in S_2$

  $forall z in "cone"A, exists x >= 0, z = A x$
  $ z^T y_0 = x^T (A^T y_0) <= x^T 0 = 0 $
  However, $b^T y_0 > 0$, implying that $b in.not "cone"A$

  $arrow.double.l$

  Since $b in.not "cone"A$ and $"cone"A$ is closed and convex, $exists y_0$ that enables strict separation,
  $ sup_(z in "cone"A) z^T y_0 < b^T y_0 $
  We only need to show that $y_0 in S_2$

  Setting $z = 0$ derives $b^T y_0 > 0$

  $forall z in "cone"A$, since $theta z in "cone"A, forall theta >= 0$
  $ z^T y_0 = 1 / theta (theta z)^T y_0 < 1/ theta b^T y_0 $
  Taking the limit $theta -> infinity$
  $ z^T y_0 <= lim_(theta-> infinity) 1/theta b^T y_0 = 0 $
  Since $forall a_i, a_i in "cone"A$, thus $a_i^T y_0 <= 0$, thus $A^T y_0 <= 0$
]
=
== Convex Functions
=== Convex Functions
#definition[Convex Functions][

  $f$ is convex if
  + $"dom"f$ is convex
  + $forall x, y in S, theta in [0, 1]$, Jensen's inequality holds,
    $ f(theta x + overline(theta) y) <= theta f(x) + overline(theta) f(y) $
]

#definition[Strictly Convex Functions][

  $f$ is strictly convex if
  + $"dom"f$ is convex
  + $forall x != y in S, theta in (0, 1)$,
    $ f(theta x + overline(theta) y) < theta f(x) + overline(theta) f(y) $
  #intuition[][
    The restriction of $f$ to any line segment in $S$ is not an affine function.
  ]
]
#proposition[][

  Let $f$ be convex and $x, y in "dom"f$. Exactly one of the following holds,
  + $f(theta x + overline(theta) y) = theta f(x) + overline(theta) f(y), forall theta in [0, 1]$
  + $f(theta x + overline(theta) y) < theta f(x) + overline(theta) f(y), forall theta in (0, 1)$
]

#proof[][

  Case 1: $forall theta in [0, 1], f(theta x + overline(theta) y) = theta f(x) + overline(theta) f(y)$

  In this case, 1 holds while 2 does not hold.

  Case 2: $exists theta in [0, 1], f(theta x + overline(theta) y) < theta f(x) + overline(theta) f(y)$

  Obviously, $exists theta_0 in (0, 1), z = theta_0 x + overline(theta)_0 y, f(z) < theta_0 f(x) + overline(theta)_0 f(y)$

  In this case, 1 does not hold. We only need to show that 2 holds.
  $forall theta in (0, 1)$
  + $theta = theta_0$ Trivial.
  + $theta > theta_0$

    $theta x + overline(theta) y = theta^' x + overline(theta)^' z$ where $theta^' = (theta - theta_0) / (1-theta_0)$
    $
      f(theta x + overline(theta) y) &=f(theta^' x + overline(theta)^' z) <= theta^' f(x) + overline(theta)^' f(z) \ &< theta^' f(x) + overline(theta)^' ( theta_0 f(x) + overline(theta)_0 f(y)) = theta f(x) + overline(theta) f(y)
    $
  + Similar to 2.
]
#definition[Concave Functions][
  $f$ is (strictly) concave if $-f$ is (strictly) convex.
]

#proposition[Restriction to Lines Is Convex][

  $f$ is convex iff $forall x in "dom"f$ and any direction $d$, $g(t) = f(x + t d)$ is convex on $"dom"g = {t: x + t d in "dom"f}$
]

#proof[][

  Using affine transformation preserves convexity, $"dom"f "is convex" <=> "dom"g "is convex"$.

  Using
  $ f(theta x_1 + overline(theta) x_2) = g(theta t_1 + overline(theta) t_2) $
  $ theta f(x_1) + overline(theta) f(x_2) = theta g(t_1) + overline(theta) g(t_2) $
  derives
  $ f "is convex" <=> g "is convex" $
]

#definition[Extended-Value Extension][

  $tilde(f): RR^n -> RR union {infinity}$ is defined by $ tilde(f)(x) = cases(f(x) quad &x in S, infinity quad &x in.not S) $
  The (effective) domain of $tilde(f)$
  $ "dom"tilde(f) = "dom"f = S = {x: tilde(f)(x) < infinity} $
]

#proposition[][

  $f$ is convex iff $tilde(f)$ is convex.
]

#proof[][

  $=>$
  + $theta = 0, 1$, trivial.
  + $0 < theta < 1$
    + $x in.not S$ or $y in.not S$, the right side is $infinity$, so the inequality must hold.
    + $x, y in S$, trivial.
  $arrow.l.double$ is trivial.
]
=== First-Order Condition for Convexity
#theorem[First-Order Condition for Convexity][

  A differentiable $f$ with an open convex domain $"dom"f$ is convex iff
  $ f(y) >= f(x) + nabla f(x)^T (y - x) , forall x, y in "dom"f $
  #intuition[][
    First-order Taylor approximation underestimates a convex function.
  ]
]

#proof[][

  $=>$

  Let $d = y - x$
  $ f(x+t d) = f(t y + overline(t) x) <= t f(y) + overline(t) f(x), t in (0, 1) $
  $
    (f(x + t d) - f(x)) / t <= f(y) - f(x)
  $

  Letting $t -> 0$,

  $
    nabla f(x)^T (y - x)
    = nabla f(x)^T d
    <= f(y) - f(x)
  $

  $arrow.double.l$

  Let $z = theta x + overline(theta) y$.

  $
    f(x) & >= f(z) + nabla f(z)^T (x - z)
  $$
    f(y) & >= f(z) + nabla f(z)^T (y - z)
  $


  $
    theta f(x) + overline(theta) f(y) & >= f(z) & = f(theta x + overline(theta) y)
  $
]

#theorem[First-Order Condition for Strict Convexity][

  A differentiable $f$ with an open convex domain $"dom"f$ is strictly convex iff
  $ f(y) > f(x) + nabla f(x)^T (y - x) , forall x != y $

]

#proof[][

  Similar to the proof of First-Order Condition for Convexity, but $=>$ needs modification.

  For $0 < t < s < 1$, similarly,
  $ nabla f(x)^T (x + s d - x) = nabla f(x)^T (s d) <= f(x + s d) - f(x) $
  $ nabla f(x)^T d <= (f(x + s d) - f(x)) / s < f(y) - f(x) $
]

#corollary[][

  A differentiable $f: I -> RR$ defined on an open interval $I subset RR$ is (strictly) convex iff $f^'$ is (strictly) increasing on $I$.
]

#proof[][

  We prove the convex case.

  $arrow.double.l$

  $ f(y) - f(x) = f^' (c) (y - x) >= f^' (x) (y - x) $

  By the first-order condition, $f$ is convex.

  $=>$

  $ f(y) >= f(x) + f^' (x) (y - x) $
  $ f(x) >= f(y) + f^' (y) (x - y) $
  $ f^' (x) <= (f(y) - f(x)) / (y - x) <= f^' (y) $
]

#corollary[Optimality of Stationary Points][

  If $nabla f(x^*) = 0$ for a convex function $f$, then $x^*$ is a global minimum.

  If $f$ is strictly convex, then $x^*$ is the unique global minimum.
]

#proof[][
  $ f(x) >= f(x^*) + nabla f(x^*)^T (x - x^*) = f(x^*) $
  Similar for the strictly convex case.
]
=== Second-Order Condition for Convexity
#theorem[][

  A twice differentiable $f: I -> RR$ defined on an open interval $I subset RR$ is convex iff $f''(x) >= 0, forall x in I$
]
#proof[][

  $f$ convex $<=>$ $f^'$ increasing on $I$ $<=>$ $f''(x) >= 0, forall x in I$
]

#theorem[Second-Order Condition for Convexity][

  A twice continuously differentiable $f$ with an open convex domain $"dom"f$ is convex iff $nabla^2 f(x) succ.eq 0 , forall x in "dom"f$
]

#proof[][

  $f$ convex
  $<=>$
  $g(t) = f(x + t d)$ is convex $forall d$
  $<=>$
  $g''(t) = d^T nabla^2 f(x + t d) d >= 0$ $forall d, t$
  $<=>$
  $nabla^2 f(x) succ.eq 0 , forall x in "dom"f$
]

#theorem[Second-Order Condition for Strict Convexity][

  A twice continuously differentiable $f$ with an open convex domain $"dom"f$ is strictly convex #text(fill: red)[if] $nabla^2 f(x) succ 0 , forall x in "dom"f$
]

#note[Examples of Convex Functions][
  - Negative entropy $f(x) = x log x$ is strictly convex.
  - Quadratic functions $f(x) = x^T Q x + b^T x + c$ is convex iff $Q succ.eq 0$ and strictly convex iff $Q succ 0$.
  - Least squares loss $f(w) = norm(X w - y)_2^2$ is always convex and strictly convex iff $X$ has full column rank.
  - Log-sum-exp function $f(x) = log(sum_(i=1)^n e^(x_i))$ is convex.
]
== Properties of Convex Functions
#theorem[Local Minima Are Global Minima for Convex Functions][

  $f$ is convex. If $x^*$ is a local minimum , it is also a global minimum.
]

#proof[][

  Suppose $y in S, y != x^*, f(y) < f(x^*)$. Let $x = theta y + overline(theta) x^*$
  $ f(x) <= theta f(y) + overline(theta) f(x^*) < f(x^*) $
  $norm(x - x^*) = theta norm(x^* - y) -> 0$ as $theta -> 0$ and $x in S$ by convexity of $S$

  contradicting that $x^*$ is a local minimum
]
#theorem[Global Minimum Is Unique For Strictly Convex Functions][

  $f$ is strictly convex. If $x^*$ is a global minimum, then it is unique.
]

#proof[][
  Suppose $exists y^* in S, y^* != x^*, f(y^*) = f(x^*)$
  $ f((x^* + y^*)/2) < 1/2 f(x^*) + 1/2 f(y^*) = f(x^*) $
  contradicting the global optimality of $x^*$
]

#definition[Sublevel Sets][
  $ C_alpha = {x in "dom"f : f(x) <= alpha} $
]

#theorem[Sublevel Sets Are Convex][Sublevel sets of a convex function are convex.]

#definition[Epigraph][
  $ "epi"f = {(x, y) in RR^(n+1) : x in S, y >= f(x)} $
]
#note[][$f$ and $tilde(f)$ have the same epigraph.]

#theorem[Epigraphs Are Convex][$f$ is convex iff $"epi"f$ is convex.]
#proof[][

  $=>$
  $ x = theta x_1 + overline(theta) x_2 $
  $ y = theta y_1 + overline(theta) y_2 $
  $ y >= theta f(x_1) + overline(theta) f(x_2) >= f(theta x_1 + overline(theta) x_2) = f(x) $

  $arrow.double.l$ is trivial.
]

#theorem[Projections Are Convex][The projection of a convex set is convex.]
#theorem[Jensen's Inequality][

  $f$ is convex, $x_i in "dom"f, theta_i >=0, sum_(i=1)^m theta_i = 1$
  $ f(sum_(i=1)^m theta_i x_i) <= sum_(i=1)^m theta_i f(x_i) $
]

#theorem[Holder's Inequality][

  $p, q in (1, infinity)$ are conjugate exponents, i.e. $p^(-1) + q^(-1) = 1$
  $ sum_(i=1)^n abs(x_i y_i) <= norm(x)_p norm(y)_q $
]

#theorem[Minkowski's Inequality][
  $1 < p < infinity$
  $ norm(x + y)_p <= norm(x)_p + norm(y)_p $
]
== Convexity-Preserving Operations
#proposition[Nonnegative Combinations Preserve Convexity][

  $f_i$ are convex, $c_1, dots, c_m >= 0$
  $ f(x) = sum_(i=1)^m c_i f_i (x) $
  is convex.
]
#proof[][Trivial.]
#proposition[Affine Composition Preserves Convexity][

  $g$ is convex
  $ f(x) = g(A x + b) $
  is convex.
]
#proof[][

  $h(x)$ is an affine transformation. $g$ is convex.
  $
    f(x) & = g(h(x)) = g(h(theta x_1 + overline(theta) x_2)) = g(theta h(x_1) + overline(theta) h(x_2)) \
         & <= theta g(h(x_1)) + overline(theta) g(h(x_2)) = theta f(x_1) + overline(theta) f(x_2)
  $
]

#proposition[Scalar Composition][

  $g: RR^n -> RR, h: RR -> RR, f(x) = h(g(x))$
  - $f$ is convex if $h$ is convex and increasing, $g$ is convex
  - $f$ is convex if $h$ is convex and decreasing, $g$ is concave
  - $f$ is concave if $h$ is concave and increasing, $g$ is concave
  - $f$ is concave if $h$ is concave and decreasing, $g$ is convex
  #intuition[][
    $ f''(x) = h''(g(x))[g'(x)]^2 + h'(g(x)) g''(x) $
    $f'', h'', h' g''$ should have the same sign.
  ]
]
#proof[][

  Prove case 1.
  $
    f(x) & = h(g(x)) = h(g(theta x_1 + overline(theta) x_2)) <= h(theta g(x_1) + overline(theta) g(x_2)) \
         & <= theta h(g(x_1)) + overline(theta) h(g(x_2)) = theta f(x_1) + overline(theta) f(x_2)
  $
]

#proposition[Pointwise Maximum Preserves Convexity][

  $f_i$ are convex
  $ f(x) = max_(1 <= i<=m) f_i (x) $
  is convex.
]

#proof[][

  $f_i$ are convex $=>$ $"epi"f_i$ are convex
  $ "epi"f = inter.big_(i=1)^m "epi"f_i $
  $"epi"f$ is convex $=>$ $f$ is convex
]

#proposition[Pointwise Supremum Preserves Convexity][

  $f_i$ are convex
  $ f(x) = sup_(i in I) f_i (x) $
  is convex.
]
#proof[][Similar to the case of pointwise maximum.]

#proposition[Partial Minimization Preserves Convexity][

  $g: RR^n times RR^m -> (-infinity, infinity]$ is convex, $emptyset != C subset RR^m$ is convex
  $ f(x) = inf_(y in C) g(x, y) $
  is convex provided $f(x) > -infinity$.
]
#proof[][

  $exists y_1, y_2$
  $ f(x_1) = inf_(y in C) g(x_1, y) > g(x_1, y_1) - epsilon $
  $ f(x_2) = inf_(y in C) g(x_2, y) > g(x_2, y_2) - epsilon $
  $
    f(theta x_1 + overline(theta) x_2) & = inf_(y in C) g(theta x_1 + overline(theta) x_2, y) \
                                       & <= g(theta x_1 + overline(theta) x_2,theta y_1 + overline(theta) y_2) \
                                       & <= theta g(x_1, y_1) + overline(theta) g(x_2, y_2) \
                                       & < theta (f(x_1) + epsilon) + overline(theta) (f(x_2) + epsilon) \
                                       & = theta f(x_1) + overline(theta) f(x_2) + epsilon
  $
  $epsilon->0$
  $ f(theta x_1 + overline(theta) x_2) <= theta f(x_1) + overline(theta) f(x_2) $
]
=
== Convex Optimization Problems
#definition[Optimization Problems][
  $ min_x f(x) $
  $ g_i (x) <= 0 $
  $ h_i (x) = 0 $

]

#definition[Optimal Value][
  $ f^* = inf_(x in Omega) f(x) $
  - $f^* = infinity$ if P is infeasible
  - $f^* = - infinity$ if P is unbounded below
  - $x^*$ is an optimal point of P or solves P, if $x^* in Omega, f^* = f(x^*)$
  - $x_0$ is $epsilon$-suboptimal if $x_0 in Omega, f(x_0) <= f^* + epsilon$
  - $x^*$ is locally optimal if it solves P with the additional constraint $norm(x - x^*) <= delta$ for some $delta > 0$
]
#definition[Convex Optimization Problems][
  $ min_x f(x) $
  $ g_i (x) <= 0 $
  $ h_i (x) = 0 $
  + $f, g_i$ are convex
  + $h_i$ are affine
]
#proposition[Properties of Convex Optimization Problems][
  - The set of solutions (global minima) $X_"opt"$ is convex
  - Any local minimum is a global minimum
  - If $f$ is strictly convex, at most one solution, i.e. $abs(X_"opt") <= 1$
]

#theorem[First-Order Optimality Condition][

  For a convex problem whose objective $f$ is differentiable with open domain $"dom"f$, a feasible point $x^* in Omega$ is optimal iff
  $ nabla f(x^*)^T (x - x^*) >= 0, forall x in Omega $
]
#proof[][

  $arrow.double.l$

  By the first-order condition for convexity
  $ f(x) >= f(x^*) + nabla f(x^*)^T (x - x^*) >= f(x^*) $
  $=>$

  Trivial.
]

== LP
#definition[Linear Program][LP][
  $ min_x c^T x $
  $ B x <= d $
  $ A x = b $
  LP is a convex optimization problem.
  #definition[Standard Form][
    $ min_x c^T x $
    $ A x = b $
    $ x >= 0 $
  ]
  #definition[Inequality Form][
    $ min_x c^T x $
    $ A x <= b $
  ]
]

#strategy[Conversion to Standard Form][

  Eliminate inequality constraints by introducing slack variables $s$
  #columns(2)[  $ min_x c^T x $
    $ B x <= d $
    $ A x = b $
    #colbreak()
    $ min_(x, s) c^T x $
    $ B x + s = d $
    $ A x = b $
    $ s >= 0 $]
  Split variables into positive and negative parts $x = x^+ - x^-$
  $ min_(x^+, x^-, s) c^T x^+ - c^T x^- $
  $ B x^+ - B x^- + s = d $
  $ A x^+ - A x^- = b $
  $ x^+ >=0, x^- >= 0, s >= 0 $

]
#strategy[Conversion to Inequality Form][

  Method 1: Eliminate extra variables using equality constraints

  Method 2: Rewrite the equality constraints as two inequality constraints
]

#definition[Basic Solution][
  $ min_x c^T x $
  $ A x = b $
  $ x >= 0 $
  $A=[a_1, dots, a_n] in RR^(m times n), "rank"A = m < n$

  A solution $x$ is a basic solution if $a_i_1, dots, a_i_m$ are linearly independent, and $x_i = 0$ for $i in.not I = {i_1, dots, i_m}$

  $B = [a_i_1, dots, a_i_m]$ is called a basis

  $x_i, i in I$ are basic variables

  $x_i, i in.not I$ are nonbasic variables

  A basic solution is nondegenerate if all basic variables are positive.

  A basic feasible solution (BFS) is a basic solution that is also feasible
]
#definition[Extreme Point][

  Given a convex set $C$, $x in C$ is an extreme point of $C$ if $x$ is not the stirct convex combination of two distinct points of $C$
]
#theorem[][

  Let $Omega = {x : A x = b, x >= 0}$ be the feasible set of L with $"rank"A = m$.

  $x$ is an extreme point of $Omega$ iff it is a BFS
]

#proof[][

  $arrow.double.l$

  $x = (x_1, 0)$ is a BFS. Suppose $exists y = (y_1, y_2) in Omega, z = (z_1, z_2) in Omega$
  $ x = theta y + overline(theta) z $
  $ 0 = theta y_2 + overline(theta) z_2 $
  Since $theta, overline(theta), y_2, z_2 >= 0$
  $ y_2 = z_2 = 0 $
  $ B y_1 = B z_1 = b $
  $B$ is nonsingular
  $ y_1 = z_1 $
  So
  $ y = z $

  $=>$

  Suppose $x = (x_1, 0)$ is an extreme point with $p$ nonzero components.

  We only need to show $a_1, dots, a_p$ are linearly independent.

  Suppose the columns of $B = [a_1, dots, a_p]$ are linearly dependent i.e.
  $exists y_1, B y_1 = 0$

  $y = (y_1, 0)$
  $ x = 1/2 (x - epsilon y) + 1/2 (x + epsilon y) $

  $0 < epsilon < min{x_i / abs(y_i) : y_i != 0}$, $x - epsilon y$ and $x + epsilon y$ are distinct points in $Omega$, contradicting that $x$ is an extreme point.


]

#theorem[][

  Consider L where $A in RR^(m times n)$ has full row rank

  + If L has a feasible solution, then it has a BFS
  + If L has an optimal solution, then it has an optimal BFS
]
#proof[Proof of 1][

  From $A = [a_1, a_2, dots, a_n]$ and a feasible solution $x = (x_1, dots, x_p, 0, dots, 0)$, we can construct a BFS as follows.

  $ x_1 a_1 + dots + x_p a_p = b $
  Case I: $a_1, dots, a_p$ are linearly independent
  - If $p = m$, then $x$ is basic
  - If $p < m$, since $"rank"A = m$, we can extend $a_1, dots, a_p$ to a basis, so $x$ is basic.
  Case II: $a_1, dots, a_p$ are linearly dependent
  $ y_1 a_1 + dots + y_p a_p = 0, exists y_i > 0 $

  $y = (y_1, dots, y_p, 0, dots, 0), A y = 0, A (x - epsilon y) = b$

  $epsilon = min{x_i / y_i : y_i > 0}$, $x - epsilon y$ is feasible with $p - 1$ positive components. Repeat this process until we get back to Case I.
]
#proof[Proof of 2][

  $x = (x_1 , dots, x_p, 0, dots, 0)$ is optimal. We can construct an optimal BFS as follows.

  Case I: $a_1, dots, a_p$ are linearly independent

  Similar to proof of 1, $x$ is basic, so $x$ is an optimal BFS.

  Case II: $a_1, dots, a_p$ are linearly dependent

  We use the same process as in proof of 1. We only need to show that $x - epsilon y$ is also optimal.

  The objective function has value
  $ c^T (x - epsilon y) = c^T x - epsilon c^T y $
  Suppose $c^T y != 0$.
  For $abs(epsilon) < min {x_i / abs(y_i) : y_i != 0}$, $x - epsilon y$ is feasible.

  By choosing the sign of $epsilon$, we can have $c^T (x - epsilon y) < c^T x$, contradicting $x$ is optimal.

  So $c^T y = 0, c^T (x - epsilon y) = c^T x$, $x - epsilon y$ is optimal.

  Repeat this process until we get back to Case I.


]
== Simplex Method
#strategy[Simplex Method][

  $
    min_x f = -3x_1 + 2x_2
  $
  $
    cases(
      x_1 + x_2 + x_3 = 4,
      2x_1 + x_2 + x_4 = 5,
      x_1 comma x_2 comma x_3 comma x_4 >= 0
    )
  $

  #align(center)[
    #table(
      columns: 7,
      align: center,
      inset: 6pt,
      stroke: none,
      [BV], [$x_1$], [$x_2$], [$x_3$], [$x_4$], [RHS], [ratio],
      table.hline(y: 1, stroke: 0.7pt + black),
      table.hline(y: 2, stroke: 0.7pt + black),
      [$f$], [3], [-2], [0], [0], [0], [],
      [$x_3$], [1], [1], [1], [0], [4], [4],
      [$x_4$], [2], [1], [0], [1], [5], [2.5],
      table.vline(x: 1, stroke: 0.7pt + black),
      table.vline(x: 5, stroke: 0.7pt + black),
      table.vline(x: 6, stroke: 0.7pt + black),
    )
  ]

  *1. Entering Variable*

  A non-basic variable ($x_1$) with a positive coefficient in the $f$ row enters the basis.

  *2. Leaving Variable*

  Compute the ratio of rows with positive coefficients.

  If all coefficients are nonpositive, the problem is unbounded below.

  The basic variable ($x_4$) with the smallest ratio leaves the basis.


  *3. Pivot Operation*

  Perform Gauss-Jordan elimination:

  #align(center)[
    #table(
      columns: 6,
      align: center,
      inset: 6pt,
      stroke: none,
      [BV], [$x_1$], [$x_2$], [$x_3$], [$x_4$], [RHS],
      table.hline(y: 1, stroke: 0.7pt + black),
      table.hline(y: 2, stroke: 0.7pt + black),
      [$f$], [0], [-7/2], [0], [-3/2], [-15/2],
      [$x_3$], [0], [1/2], [1], [-1/2], [3/2],
      [$x_1$], [1], [1/2], [0], [1/2], [5/2],
      table.vline(x: 1, stroke: 0.7pt + black),
      table.vline(x: 5, stroke: 0.7pt + black),
    )
  ]

  *4. Optimal Solution*

  Repeat step 1, 2, 3 until all coefficients in the $f$ row are nonpositive.


  $
    (x_1^*, x_2^*, x_3^*, x_4^*) = (5/2, 0, 3/2, 0)
  $


  $
    f_min = -15/2
  $
]
#strategy[Bland's Anticycling Rule][

  When picking entering variables and leaving variables, pick the variable with the smallest index that satisfies the conditions.
]

#strategy[Two Phase Method][


  For a general LP (L) with constraints
  $ A x = b, x >= 0 $

  Multiply some rows by $-1$ to guarantee $b >= 0$

  To get an initial BFS, we solve an auxiliary problem (F)
  $ min_(x, y) 1^T y $
  $ mat(A, I) mat(x; y) = b $
  $ mat(x; y) >= 0 $
  from BFS $(0, b)$.

  If the optimal value is positive, (L) is infeasible.

  If the optimal value is zero, we get an optimal BFS $(x, 0)$ and solve (L) starting from BFS $x$.
]
== QP, QCQP, GP
#definition[Quadratic Program][QP][
  $ min_x 1/2 x^T Q x + c^T x $
  $ B x <= d $
  $ A x = b $
  QP is convex iff $Q succ.eq 0$
]
#definition[Quadratic Constrained Quadratic Program][QCQP][
  $ min_x 1/2 x^T Q x + c^T x $
  $ 1/2 x^T Q_i x + c_i^T x + d_i <= 0, i = 1, 2, dots, m $
  $ A x = b $
  QCQP is convex iff $Q succ.eq 0, Q_i succ.eq 0$
]
#proposition[General Unconstrained QP][
  $ min_x f(x) = 1/2 x^T Q x + b^T x + c, quad Q = Q^T $
  $ nabla f(x) = Q x + b = 0 $
  + $Q succ 0$: unique solution $x^* = - Q^(-1) b$
  + $Q succ.eq 0, det Q = 0, b in "Range"(Q)$: infinitely many solutions
  + $Q succ.eq 0, det Q = 0, b in.not "Range"(Q)$: no solution, $f^* = -infinity$
  + $lambda_min(Q) < 0$: no solution, $f^* = -infinity$
]

#definition[Monomial][

  $f: RR^n_(+ +) = {x in RR^n : x > 0} -> RR, gamma > 0$
  $ f(x) = gamma x_1^a_1 x_2^a_2 dots x_n^a_n $
]
#definition[Posynomial][

  A posynomial is a sum of monomials
  $ f(x) = sum_(k=1)^p gamma_k x_1^a_(k 1) dots x_n^a_(k n) $
]

#definition[Geometric Program][GP][
  $ min_x f(x) $
  $ g_i (x) <= 1, i = 1, dots, m $
  $ h_j (x) = 1, j = 1, dots, r $
  $f, g_i$ are posynomials and $h_j$ are monomials. The constraint $x > 0$ is implicit.
]

=
== Gradient Descent
#definition[Descent Direction][

  $d_k$ is a descent direction at $x_k$ if for all small enough $t > 0$
  $ g(t) =^Delta f(x_k + t d_k) < f (x_k) = g(0) $
]
#proposition[][

  For differentiable $f$,

  $d_k$ is a descent direction $=> d_k^T nabla f(x_k) <= 0$

  $d_k^T nabla f(x_k) < 0 => d_k$ is a descent direction

  For convex differentiable $f$,

  $d_k$ is a descent direction $<=> d_k^T nabla f(x_k) < 0$
]
#strategy[Gradient Descent][GD][

  initialization $x <- x_0 in RR^n$

  while $norm(nabla f (x)) > delta$ do

  #h(2em) $x <- x - eta nabla f(x)$

  end while

  return x
]

#definition[Lipschitz Continuity][

  $L > 0$, $f$ is Lipschitz continuous or $L$-Lipschitz if
  $ norm(f(x) - f(y)) <= L norm(x - y) $
]

#note[][Lipschitz continuity implies uniform continuity.]
#proposition[First-Order Condition for $L$-Lipschitz][

  A differentiable $f$ is $L$-Lipschitz iff $norm(nabla f(x)) <=L$
]

#definition[$L$-smoothness][

  $f$ is L-smooth if it is differentiable and its gradient is L-Lipschitz
  $ norm(nabla f(x) - nabla f(y)) <= L norm(x - y) $
]
#proposition[Second-Order Condition for $L$-smoothness][

  A twice continuously differentiable $f$ is $L$-smooth iff $forall x, - L I prec.eq nabla^2 f(x) prec.eq L I$ or equivalently $abs(lambda) <= L$ for all eigenvalues $lambda$ of $nabla^2 f(x)$
]
#proposition[$L$-smoothness $=>$ Quadratic Upper Bound][

  If $f$ is $L$-smooth
  $ f(y) <= f(x) + nabla f(x)^T (y - x) + L/2 norm(y -x)^2 $
]
#proof[][

  First prove the 1D case. Let $g$ be $L_g$-smooth
  $
    g(1) & = g(0) + integral_0^1 g'(t) d t \
         & = g(0) + g'(0) + integral_0^1 [g'(t) - g'(0)] d t \
         & <= g(0) + g'(0) + integral_0^1 L t d t = g(0) + g'(0) + 1/2 L
  $

  For the general case, let $g(t) = f(x + t d), d = y - x, L_g = L norm(d)^2$

  To check the $L_g$-smoothness of $g$
  $
    abs(g'(t) - g'(s)) & = abs([nabla f(x+t d) - nabla f(x + s d)]^T d) \
                       & <= norm(nabla f(x+t d) - nabla f(x + s d)) dot norm(d) \
                       & <= abs(t - s) L norm(d)^2
  $
]

#lemma[Descent Lemma][

  $f$ is $L$-smooth, the sequence ${x_k}$ produced by gradient descent satisfies
  $ f(x_(k+1)) <= f(x_k) - eta (1 - (L eta)/2) norm(nabla f(x_k))^2 $
]
#proof[][

  Simply plug in $x = x_k, y = x_(k+1) = x_k - eta nabla f(x_k)$ in the quadratic upper bound.
]
#note[][

  If $nabla f(x_k) != 0, 0 < eta < 2 / L$, then $f(x_(k+1)) < f(x_k)$ i.e. gradient descent is a descent method.]
#corollary[Descent Lemma][

  $f$ is $L$-smooth, $0 < eta <= 1/L$
  $ f(x_k) - f(x_(k + 1)) >= eta / 2 norm(nabla f(x_k))^2 $
]
#theorem[Convergence Analysis][Gradient Descent][

  If $f$ is convex and $L$-smooth, $eta in (0, 1/L]$, the sequence ${x_k}$ produced by the gradient descent algorithm satisfies
  $ f(x_k) - f(x^*) <= norm(x_0 - x^*)^2 / (2 eta k) $
  #note[Convergence Rate][$O(1/k)$]
]
#proof[][
  $
    norm(x_(k+1) - x^*)^2 - norm(x_k - x^*)^2 & = norm(x_k - eta nabla f(x_k) - x^*)^2 - norm(x_k - x^*)^2 \
                                              & = 2 eta nabla f(x_k)^T (x^* - x_k) + eta^2 norm(nabla f(x_k))^2
  $
  By convexity,
  $ 2 eta nabla f(x_k)^T (x^* - x_k) <= 2 eta [f(x^*) - f(x_k)] $
  By descent lemma,
  $ eta^2 norm(nabla f(x_k))^2 <= 2 eta [f(x_k) - f(x_(k+1))] $
  Plugging in,
  $ norm(x_(k+1) - x^*)^2 - norm(x_k - x^*)^2 <= 2 eta [f(x^*) - f(x_(k + 1))] $
  Summing over $k$,
  $ norm(x_N - x^*)^2 - norm(x_0 - x^*)^2 <= 2 eta sum_(k=0)^(N-1) [f(x^*) - f(x_(k+1))] $
  By descent lemma, $f(x_(k+1)) <= f(x_k)$
  $ norm(x_N - x^*)^2 - norm(x_0 - x^*)^2 <= 2 eta N [f(x^*) - f(x_N)] $
  So
  $ f(x_N) - f(x^*) <= norm(x_0 - x^*)^2 / (2 eta N) $
]


== Strong Convexity and Condition Number
#definition[Strong Convexity][

  $f$ is $m$-strongly convex if
  $ tilde(f)(x) = f(x) - m/2 norm(x)^2 $
  is convex
]

#note[][strong convexity $=>$ strict convexity $=>$ convexity]

#proposition[First-Order Condition for Strong Convexity][

  A differentiable $f$ is $m$-strongly convex iff
  $ f(y) >= f(x) + nabla f(x)^T (y-x) + m/2 norm(x-y)^2, forall x, y $
]
#proof[][
  $ tilde(f)(x) = f(x) - m/2 norm(x)^2 $
  $ nabla tilde(f) (x) = nabla f(x) - m x $
  Check first-order condition for convexity,
  $
    & tilde(f)(y) - tilde(f)(x) - nabla tilde(f)(x)^T (y - x) \
    & = (f(y) - m/2 norm(y)^2 ) - (f(x) - m/2 norm(x)^2) - (nabla f(x) - m x)^T (y-x) \
    & = f(y) - f(x) - nabla f(x)^T (y-x) - m/2 (norm(y)^2 - norm(x)^2 - 2 x^T (y-x)) \
    & = f(y) - f(x) - nabla f(x)^T (y-x) - m/2 norm(x-y)^2
  $
]
#proposition[Second-Order Condition for Strong Convexity][

  A twice continuously differentiable $f$ is $m$-strongly convex iff
  $ nabla^2 f(x) succ.eq m I, forall x $
  or equivalently
  $ lambda_min (nabla^2 f(x)) >= m, forall x $
]
#proof[][
  Check second-order condition for convexity,
  $nabla^2 tilde(f)(x) = nabla^2 f(x) - m I succ.eq 0$
]

#proposition[Bound on Suboptimality Gap][

  $f$ is $m$-strongly convex
  $ f(x) - f(x^*) <= 1/(2m) norm(nabla f (x))^2 $
]
#proof[][

  By the first-order condition for strong convexity,
  $ f(y) >= f(x) + nabla f(x)^T (y - x) + m/2 norm(y - x)^2 $
  $ min_y f(y) >= min_y [f(x) + nabla f(x)^T (y - x) + m/2 norm(y - x)^2] $
  $ f(x^*) >= f(x) - 1/(2 m) norm(nabla f (x))^2 $
]
#theorem[Convergence Analysis][Gradient Descent][

  $f$ is $m$-strongly convex and $L$-smooth, $eta in (0, 1/L]$, the sequence ${x_k}$ produced by the gradient descent algorithm satisfies
  $ f(x_k) - f(x^*) <= (1-m eta)^k [f(x_0) - f(x^*)] $
  $ norm(x_k - x^*)^2 <= (1 - m eta)^k norm(x_0 - x^*)^2 $
  #note[Convergence Rate][$O(c^k)$]
]
#proof[][

  By descent lemma,
  $ f(x_k) - f(x_(k+1)) >= eta/2 norm(nabla f(x_k))^2 $
  By bound on suboptimality gap,
  $ f(x_k) - f(x^*) <= 1/(2m) norm(nabla f (x_k))^2 $
  Eliminate $norm(nabla f(x_k))$
  $ f(x_(k+1)) - f(x^*) <= (1 - m eta) [f(x_k) - f(x^*)] $
  $ f(x_k) - f(x^*) <= (1-m eta)^k [f(x_0) - f(x^*)] $
]
#proof[][
  $
    norm(x_(k+1) - x^*)^2 - norm(x_k - x^*)^2 & = norm(x_k - eta nabla f(x_k) - x^*)^2 - norm(x_k - x^*)^2 \
                                              & = 2 eta nabla f(x_k)^T (x^* - x_k) + eta^2 norm(nabla f(x_k))^2
  $
  By $m$-strong convexity,
  $ 2 eta nabla f(x_k)^T (x^* - x_k) <= 2 eta [f(x^*) - f(x_k) - m/2 norm(x_k - x^*)^2] $
  By descent lemma,
  $ eta^2 norm(nabla f(x_k))^2 <= 2 eta [f(x_k) - f(x_(k+1))] $
  Plugging in,
  $ norm(x_(k+1) - x^*)^2 <= (1-m eta)norm(x_k - x^*)^2 + 2 eta [f(x^*) - f(x_(k + 1))] $
  Since $f(x^*) <= f(x_(k+1))$
  $ norm(x_(k+1) - x^*)^2 <= (1-m eta)norm(x_k - x^*)^2 $
  $ norm(x_k - x^*)^2 <= (1 - m eta)^k norm(x_0 - x^*)^2 $
]
#definition[Condition Number][

  $Q succ 0$
  $ kappa(Q) = (lambda_max (Q)) / (lambda_min (Q)) $
]
#note[][
  - If $kappa(Q)$ is small, the problem is well-conditioned, convergence is fast
  - If $kappa(Q)$ is large, the problem is ill-conditioned, convergence is slow
]
== Line Search
#strategy[Gradient Descent with Exact Line Search][

  initialization $x <- x_0 in RR^n$

  while $norm(nabla f (x)) > delta$ do

  #h(2em) #text(fill: red)[$eta <- arg min_s f(x - s nabla f(x))$]

  #h(2em) $x <- x - eta nabla f(x)$

  end while

  return x
]

#theorem[Convergence Analysis][Gradient Descent with Exact Line Search][

  $f$ is $m$-strongly convex and $L$-smooth, the sequence ${x_k}$ produced by gradient descent with exact line search satisfies
  $ f(x_k) - f(x^*) <= (1 - m/L)^k [f(x_0) - f(x^*)] $
  #note[Convergence Rate][$O(c^k)$]
]
#proof[][

  By descent lemma,
  $ f(x_k - s nabla f(x_k)) - f(x_k) <= -s (1- (L s)/2) norm(nabla f (x_k))^2 $
  Minimize over $s$ on both sides,
  $ f(x_(k+1)) - f(x_k) <= -1/(2 L) norm(nabla f (x_k))^2 $
  By bound on suboptimality gap,
  $ f(x_k) - f(x^*) <= 1/(2m) norm(nabla f (x_k))^2 $
  Eliminate $norm(nabla f(x_k))$
  $ f(x_(k+1)) - f(x^*) <= (1 - m / L) [f(x_k) - f(x^*)] $
]

#strategy[Gradient Descent with Backtracking Line Search][

  initialization $x <- x_0 in RR^n$

  while $norm(nabla f (x)) > delta$ do

  #text(fill: red)[
    #h(2em) $eta <- eta_0$

    #h(2em) while $f(x - eta nabla f(x)) > f(x) - alpha eta norm(nabla f (x))^2$ do

    #h(2em) #h(2em) $eta <- beta eta$

    #h(2em) end while]

  #h(2em) $x <- x - eta nabla f(x)$

  end while

  return x
]


#theorem[Convergence Analysis][Gradient Descent with Backtracking Line Search][

  $f$ is $m$-strongly convex and $L$-smooth, the sequence ${x_k}$ produced by gradient descent with backtracking line search satisfies
  $ f(x_k) - f(x^*) <= c^k [f(x_0) - f(x^*)] $
  $ c = 1 - min{2 m alpha eta_0, (4 m beta alpha (1 - alpha)) / L} $
  #note[Convergence Rate][$O(c^k)$]
]

#proof[][

  By descent lemma,
  $ f(x_k - eta nabla f(x_k)) <= f(x_k) -eta (1- (L eta)/2) norm(nabla f (x_k))^2 $
  When the inner loop does not terminate,
  $ f(x_k - eta nabla f(x_k)) > f(x_k) - alpha eta norm(nabla f (x_k))^2 $
  This yields
  $ eta > (2(1-alpha))/L $
  $ eta_k >= eta_"lb" =^Delta min{eta_0, (2 beta (1-alpha)) / L} $
  Lower bound the improvement in the $k$-th interation
  $ f(x_(k+1)) - f(x_k) <= - alpha eta_k norm(nabla f (x_k))^2 <= - alpha eta_"lb" norm(nabla f (x_k))^2 $
  By bound on suboptimality gap,
  $ f(x_k) - f(x^*) <= 1/(2m) norm(nabla f (x_k))^2 $
  Eliminate $norm(nabla f(x_k))$
  $ f(x_(k+1)) - f(x^*) <= (1 - 2 m alpha eta_"lb") [f(x_k) - f(x^*)] = c [f(x_k) - f(x^*)] $
]

= Newton's Method
#strategy[Newton's Method][

  initialization $x <- x_0 in RR^n$

  while $norm(nabla f (x)) > delta$ do

  #h(2em) $x <- x - #text(fill: red)[$[nabla^2 f(x)]^(-1)$] nabla f(x)$

  end while

  return x
]
#note[][Newton's method is affine invariant.]
#theorem[Convergence Analysis][Newton's Method][

  $f$ is $m$-strongly convex, $nabla^2 f$ is $M$-Lipschitz continuous, the sequence ${x_k}$ produced by Newton's method satisfies
  $ norm(x_(k+1) - x^*) <= M / (2 m) norm(x_k - x^*)^2 $
  #note[Convergence Rate][$O(c^2^k)$]
]
#note[][Newton's method does not guarantee global convergence.]
#proof[][
  $
    norm(x_(k+1) - x^*)
    &= norm(x_k - x^* - [nabla^2 f(x_k)]^(-1) [nabla f(x_k) - nabla f(x^*)]) \
    &<= norm([nabla^2 f(x_k)]^(-1)) dot norm(nabla f(x^*) - nabla f(x_k) - nabla^2 f(x_k) (x^* - x_k)) \
    &= norm([nabla^2 f(x_k)]^(-1)) dot norm(integral_0^1 [nabla^2 f(x_k + t (x^* - x_k)) - nabla^2 f(x_k)] (x^* - x_k) dif t) \
    &<= norm([nabla^2 f(x_k)]^(-1)) dot norm(integral_0^1 norm([nabla^2 f(x_k + t (x^* - x_k)) - nabla^2 f(x_k)] (x^* - x_k)) dif t) \
    &<= norm([nabla^2 f(x_k)]^(-1)) dot integral_0^1 norm(nabla^2 f(x_k + t (x^* - x_k)) - nabla^2 f(x_k)) dot norm(x^* - x_k) dif t \
    &<= norm([nabla^2 f(x_k)]^(-1)) dot integral_0^1 M t norm(x^* - x_k)^2 dif t \
    &= norm([nabla^2 f(x_k)]^(-1)) dot M/2 norm(x^* - x_k)^2 \
    &<= M/(2m) norm(x_k - x^*)^2
  $
]

#strategy[Damped Newton's Method][

  initialization $x <- x_0 in RR^n$

  while $norm(nabla f (x)) > delta$ do

  #h(2em) $d <- -[nabla^2 f(x)]^(-1) nabla f(x)$

  #text(fill: red)[
    #h(2em) $eta <- 1$

    #h(2em) while $f(x + eta d) > f(x) + alpha eta nabla f(x)^T d$ do

    #h(2em) #h(2em) $eta <- beta eta$

    #h(2em) end while]

  #h(2em) $x <- x + eta d$

  end while

  return x
]
#theorem[Convergence Analysis][Damped Newton's Method][

  $f$ is $m$-strongly convex and $L$-smooth, $nabla^2 f$ is $M$-Lipschitz. The sequence ${x_k}$ produced by damped Newton's method satisfies

  $
    f(x_k) - f(x^*) <= cases(
      f(x_0) - f(x^*) - gamma k & "if" k <= k_0,
      (2m^3)/(M^2) (1/2)^(2^(k-k_0+1)) & "if" k > k_0
    )
  $

  where
  $gamma = 2 alpha overline(alpha) beta zeta^2 m\/L^2$,
  $zeta = min{1, 3(1 - 2 alpha)} m^2\/M$,
  and $k_0$ is the number of steps until
  $norm(nabla f(x_(k_0+1))) <= zeta$
  #note[Convergence Rate][
    + Damped Newton phase: linear decrease
    + Pure Newton phase: $O(c^2^k)$
  ]
]
#note[][Damped Newton's method guarantees global convergence.]
= Proximal Gradient Descent
$ f(x) = g(x) + h(x) $
where
- $g$ is convex and smooth
- $h$ is convex but not necessarily smooth

#definition[Proximal Operator][
  $ "prox"_h (y) = arg min_x {1/2 norm(x - y)^2_2 + h(x)} $
]

#strategy[Proximal Gradient Descent][

  initialization $x <- x_0 in RR^n$

  while stopping criterion not satisfied do

  #h(2em) $x <- "prox"_(eta h) (x - eta nabla g(x))$

  end while

  return x
]

#proposition[Proximal Operator for $l_2$ Regularization][
  $ "prox"_(lambda/2 norm(dot)_2^2)(y) = y / (1 + lambda) $
]

#proposition[Proximal Operator for $l_1$ Regularization][Soft-Thresholding Operator][
  $
    ["prox"_(lambda norm(dot)_1)(y)]_i = [S_lambda (y)]_i = cases(y_i - lambda quad& y_i > lambda, 0 quad& abs(y_i) <= lambda, y_i + lambda quad& y_i < -lambda)
  $
]
#proposition[Lasso and ISTA][
  $ min_w F(w) = 1/2 norm(X w - y)_2^2 + lambda norm(w)_1 $
  The iterative soft-thresholding algorithm (*ISTA*):
  $ w_(k+1) = S_(lambda eta) (w_k - eta X^T (X w_k - y)) $
]

#theorem[Convergence Analysis][Proximal Gradient Descent][

  $f(x) = g(x) + h(x)$. $g$ is convex and $L$-smooth, $h$ is convex, $eta in (0, 1/L]$, the sequence ${x_k}$ produced by proximal gradient descent satisfies $f(x_(k+1)) <= f(x_k)$ and
  $ f(x_k) - f(x^*) <= norm(x_0 - x^*)^2 / (2 eta k) $
  #note[Convergence Rate][$O(1/k)$]
  If, in addition, $g$ is $m$-strongly convex,
  $ norm(x_k - x^*)^2_2 <= (1- m eta)^k norm(x_0 - x^*)^2_2 $
  #note[Convergence Rate][$O(c^k)$]
]

= Langrange Condition
*Problems with Affine Equality Constraints (AEC)*
$ min_x f(x) $
$ A x = b $
#lemma[][

  If $x^*$ is a minimum of AEC, then
  $ nabla f(x^*)^T v >= 0 $
  for all feasible direction $v$, i.e. $v in "Null"(A)$

]

#corollary[][

  If $x^*$ is a minimum of AEC, then
  $ nabla f(x^*)^T v = 0 $
  for all $v in "Null"(A)$, i.e. $nabla f(x^*) perp "Null"(A)$
]
#proof[][
  $forall v in "Null"(A), -v in "Null"(A)$
  $ nabla f(x^*)^T v >= 0, - nabla f(x^*)^T v >= 0 $
  $ nabla f(x^*)^T v = 0 $
]
#definition[Lagrangian][
  $ cal(L)(x, lambda) = f(x) + lambda^T (A x - b) = f(x) + sum_(i=1)^k lambda_i (a_i^T x - b_i) $
]

#theorem[Langrange Condition][

  If $x^*$ is a local minimum of AEC, then $exists lambda^* = (lambda_1^*, dots, lambda_k^*)$
  $ nabla f(x^*) + A^T lambda^* = nabla f(x^*) + sum_(i=1)^k lambda_i^* a_i = 0 $
  $ nabla cal(L) (x^*, lambda^*) = 0 $
]
#proof[][
  $ nabla f(x^*) perp "Null"(A) => nabla f(x^*) in "Range"(A^T) $
  $ nabla_x cal(L) (x^*, lambda^*) = nabla f(x^*) + A^T lambda^* = 0 $
  $ nabla_lambda cal(L) (x^*, lambda^*) = A x^* - b = 0 $
]

#theorem[Sufficiency of Lagrange Condition for Convex Problems][

  AEC is convex i.e. $f$ is convex.
  $ nabla cal(L) (x^*, lambda^*) = 0 $
  then $x^*$ is a global minimum of AEC.
]
#proof[][
  $ nabla f(x^*)^T (x - x^*) = - lambda^*^T A (x^* - x) = - lambda^*^T (b - b) = 0 $
]
*Problems with General Equality Constraints (GEC)*
$ min_x f(x) $
$ h (x) = 0 $
where $h(x) = (h_1 (x), dots, h_k (x))$\

#definition[Feasible Direction][

  $v$ is a feasible direction at $x_0 in Omega$ if it is the initial velocity $x'(0_+)$ of a feasible path $x(t) in Omega$ starting at $x_0$. The set of feasible directions is $F_x_0 Omega$
]

#proposition[][
  $ F_x_0 Omega subset "Null"(h'(x_0)) $
  #note[][In general,
    $ F_x_0 Omega != "Null"(h'(x_0)) $
  ]
]
#proof[][

  $forall v in F_x_0 Omega, v = x'(0_+)$ for $x(t) in Omega$ with $x(0) = x_0$
  $ h(x(t)) = 0 $
  $ d/(d t)|_(t=0) h(x(t)) = h'(x(0)) x'(0) = h'(x_0) v = 0 $
]
#definition[Regular Point & Critical Point][

  $x_0$ is a regular point if $h'(x_0)$ has full row rank, i.e. $nabla h_1 (x_0), dots, nabla h_k (x_0)$ are linearly independent.

  $x_0$ is a critical point if it is not regular, i.e. $nabla h_1 (x_0), dots, nabla h_k (x_0)$ are linearly dependent.
]

#lemma[][If $x_0$ is a regular point, then for any $v$ s.t. $h'(x_0) v = 0$, there exists a local path $x(t)$ s.t. $h(x(t)) = 0, x(0) = x_0, x'(0) = v$]
#proof[][
  $ tilde(x)(t, alpha) = x_0 + t v + h'(x_0)^T alpha $
  $ F(t, alpha) = h(tilde(x)(t, alpha)) = 0 $
  $ F(0, 0) = 0 $
  $ (partial F(0,0))/(partial alpha) = h'(x_0) h'(x_0)^T succ 0 $
  since $h'(x_0)^T$ has full rank by regularity at $x_0$

  By the implicit function theorem, $exists alpha = phi(t)$ for small $t$ s.t. $phi(0) = 0, F(t, phi(t)) = 0$
  $
    phi'(0) = - [(partial F(0,0))/(partial alpha)]^(-1) (partial F(0, 0))/(partial t) = - [(partial F(0,0))/(partial alpha)]^(-1) h'(x_0) v = 0
  $
  The path $x(t) = tilde(x)(t, phi(t))$ satisfies
  $ x(0) = tilde(x)(0, 0) = x_0 $
  $ x'(0) = v + h'(x_0)^T phi'(0) = v $
]
#definition[Lagrangian][
  $ cal(L) (x, lambda) = f(x) + lambda^T h(x) = f(x) + sum_(i=1)^k lambda_i h_i (x) $
]
#theorem[Lagrange Condition][

  If $x^*$ is a local minimum of GEC, and $x^*$ is a regular point of $h$, then $exists lambda^* = (lambda_1^*, dots, lambda_k^*)$
  $ nabla f(x^*) + nabla h(x^*) lambda^* = nabla f(x^*) + sum_(i=1)^k lambda_i^* nabla h_i (x^*) = 0 $
  $ nabla cal(L) (x^*, lambda^*) = 0 $
]
#proof[][
  $ nabla f(x^*) perp F_(x^*) Omega="Null"(h'(x^*)) => nabla f(x^*) in "Range"(nabla h(x^*)) $
  $ nabla_x cal(L) (x^*, lambda^*) = nabla f(x^*) + nabla h(x^*) lambda^* = 0 $
  $ nabla_lambda cal(L) (x^*, lambda^*) = h(x^*) = 0 $
]
#strategy[][
  To find the minimum, check regular points satisfying the Lagrange condition and feasible critical points.
]

= KKT Conditions
*ICP*
$ min_x f(x) $
$ h_i (x) = 0, i = 1, 2, dots, k $
$ g_j (x) <= 0, j = 1, 2, dots, m $
#definition[Active & Inactive Constraints][

  $g_j$ is active at $x_0$ if $g_j (x_0) = 0$

  $g_j$ is inactive at $x_0$ if $g_j (x_0) < 0$

  $ J(x_0) = {j : g_j (x_0) = 0} $
  is the set of indices of the active inequality constraints at $x_0$
]
#theorem[KKT Conditions][

  If $x^*$ is a local minimum of ICP, and it is a regular point or all active constraints are affine, then $exists lambda_1^*, dots, lambda_k^*, mu_1^*, dots, mu_m^*$
  + *Stationarity*
    $ nabla f(x^*) + sum_(i=1)^k lambda_i^* nabla h_i (x^*) + sum_(j=1)^m mu_j^* nabla g_j (x^*) = 0 $

  + *Dual Feasibility*
    $ mu_j^* >= 0, quad j = 1, 2, dots, m $

  + *Complementary Slackness*
    $ mu_j^* g_j (x^*) = 0, quad j = 1, 2, dots, m $

  + *Primal Feasibility*
    $ h_i (x^*) = 0, quad i = 1, 2, dots, k $
    $ g_j (x^*) <= 0, quad j = 1, 2, dots, m $
]

#theorem[Sufficiency of KKT Conditions for Convex Problems][

  For a convex problem i.e. $f, g_j$ are convex and $h_i$ are affine, if $x^*$ satisfies KKT conditions, then $x^*$ is a global minimum.
]
#proof[][

  It suffices to show
  $
    nabla f(x^*)^T (x - x^*) &= - sum_i lambda_i^* nabla h_i (x^*)^T (x-x^*) - sum_(j in J(x^*)) mu_j^* nabla g_j (x^*)^T (x-x^*) >=0
  $
  It suffices to show $nabla h_i (x^*)^T (x - x^*) = 0$ and $nabla g_j (x^*)^T (x-x^*) <= 0$ for $j in J(x^*)$

  Since $h_i (x) = a_i^T x - b_i$ is affine, $h_i (x) = h(x^*) = 0$ by feasibility,
  $ nabla h_i (x^*)^T (x - x^*) = a_i^T (x - x^*) = h_i (x) - h(x^*) = 0 $

  For $j in J(x^*)$, $g_j (x^*) = 0, g_j (x)<=0$. By the convexity of $g$,
  $ nabla g_j (x^*)^T (x-x^*) <= g_j (x) - g_j (x^*) <= 0 $
]
#strategy[][To find the minimum, do a case-by-case analysis of all possible combinations of active/inactive inequality constraints, solve the corresponding KKT system and check all KKT conditions.]

= Projected Gradient Descent

#strategy[Projected Gradient Descent][

  initialization $x <- x_0 in RR^n$

  while $norm(g_k (x)) > delta$ do

  #h(2em) $x <- #text(fill: red)[$cal(P)_Omega$] (x - eta nabla f(x))$

  end while

  return x
]
#lemma[Stopping Criterion][
  $ x_(k+1) = x_k - eta_k g_k (x_k), g_k (x) = 1/eta_k (x - cal(P)_Omega (x - eta_k nabla f(x))) $
  $f$ and $Omega$ is convex, $g_k (x^*) = 0$ iff $x^*$ is a minimum of $f$ over $Omega$
  #note[][$g_k (x)$ plays a similar role as $nabla f(x)$]
]
#proof[][
  $
    g_k (x^*) = 0 & <=> x^* = cal(P)_Omega (x^* - eta_k nabla f(x^*)) \
                  & <=> chevron.l x^* - eta_k nabla f(x^*) - x^*, z - x^* chevron.r <= 0, forall z in Omega \
                  & <=> chevron.l nabla f(x^*), z - x^* chevron.r >= 0, forall z in Omega \
                  & <=> x^* "is a miminum over" Omega
  $
]
#proposition[Projection onto Box][
  $ Omega = {x in RR^n : a <= x <= b} $
  $ cal(P)_Omega (y) = min{b, max{a, y}} $
]
#proposition[Projection onto Affine Space][
  $ Omega = {x in RR^n : A x = b} $
  $ cal(P)_Omega (y) = y - A^T (A A^T)^(-1) (A y - b) $
]
#proposition[Projection onto $l_2$ Ball][
  $ Omega = {x in RR^n : norm(x)_2 <= r]} $
  $ cal(P)_Omega (y) = min{1, r/norm(y)_2} y $
]
#proposition[Projection onto Ellipsoid][
  $ Omega = {x in RR^n : x^T Q x <= 1} $
  $ cal(P)_Omega (y) = (I + 2 mu Q)^(-1) y $
  - If $y in Omega$, then $mu = 0$.
  - If $y in.not Omega$, then $mu$ satisfies $cal(P)_Omega (y)^T Q cal(P)_Omega (y) = 1$
]
#proposition[Projection onto $l_1$ Ball][
  $ Omega = {x in RR^n : norm(x)_1 <= r} $
  $ [cal(P)_Omega (y)]_i = "sgn"(y_i) (abs(y_i) - mu)^+ $

  - If $y in Omega$, then $mu = 0$.
  - If $y in.not Omega$,
    $ sum_(i=1)^n (abs(y_i) - mu)^+ = r $

    Sort $abs(y_i)$
    $ abs(y_1) >= abs(y_2) >= dots >= abs(y_n) $

    If exactly $k$ components remain nonzero after projection,

    $ mu = (sum_(i=1)^k abs(y_i) - r) / k $

    where $k$ satisfies
    $ abs(y_(k+1)) <= mu < abs(y_k) $
]

#theorem[Convergence Analysis][Projected Gradient Descent][

  $Omega$ is a nonempty closed convex set. $f$ is convex and $L$-smooth, $eta in (0, 1/L]$, $x_0 in Omega$. The sequence ${x_k}$ produced by projected gradient descent satisfies $f(x_(k+1)) <= f(x_k)$ and
  $ f(x_k) - f(x^*) <= norm(x^* - x_0)_2^2 / (2 eta k) $
  #note[Convergence Rate][$O(1/k)$]
  If $f$ is also $m$-strongly convex,
  $ norm(x_k - x^*)_2^2 <= (1 - m eta)^k norm(x_0 - x^*)_2^2 $
  #note[Convergence Rate][$O(c^k)$]
]
#proof[][

  Projected gradient descent is a special case of proximal gradient descent, thus following the same result.
]
#definition[Indicator][
  $ I_Omega (x) = cases(0 quad& x in Omega, + infinity quad& x in.not Omega) $
]
#proposition[][

  Projected gradient descent is equivalent to proximal gradient descent with $h = I_Omega$]
#proof[][
  $
    cal(P)_Omega (y) & = arg min_(x in Omega) 1/2 norm(x - y)_2^2 \
                     & = arg min_x {1/2 norm(x - y)_2^2 + I_Omega (x)} \
                     & = "prox"_I_Omega (y)
  $
  $
    cal(P)_Omega (x - eta nabla f(x)) & = "prox"_I_Omega (x - eta nabla f(x)) \
                                      & = "prox"_(eta I_Omega) (x - eta nabla f(x))
  $
]
= Newton's Method for Equality Constrained Problems
== Equality Constrained Convex QP
$ min_x f(x) = 1/2 x^T Q x + g^T x + c $
$ A x = b $
where $Q in RR^(n times n), Q succ.eq 0, A in RR^(k times n), "rank"A = k$

The KKT system is
$ mat(Q, A^T; A, 0) mat(x^*; lambda^*) = mat(-g; b) $
$K = mat(Q, A^T; A, 0)$ is called the KKT matrix
#proposition[Nonsingularity of KKT Matrix][

  The following conditions are equivalent
  + $K$ is nonsingular
  + QP has a unique minimum
  + $F^T Q F succ 0, forall F in R^(n times (n-k)) "s.t." "Range"(F) = "Null"(A)$
  + $A v = 0, v != 0 => v^T Q v > 0$ i.e. $Q$ is positive definite on the nullspace of $A$
  + $"Null"(Q) inter "Null"(A) = {0}$ i.e. $Q$ and $A$ have no nontrivial common nullspace
]
== Newton's Method with Feasible Start

#intuition[Linearization of Lagrange Condition][


  $ nabla cal(L)(x^*, lambda^*) = mat(nabla f(x^*) + A^T lambda^*; A x^* - b) = mat(0; 0) $

  $x^* = x + v$
  $ mat(nabla f(x + v) + A^T lambda^*; A v) = mat(0; 0) $
  $nabla f(x + v) approx nabla f(x) + nabla^2 f(x) v$
  $ mat(nabla^2 f(x), A^T; A, 0) mat(v; lambda) = mat(-nabla f(x); 0) $
]
#strategy[Newton's Method with Feasible Start][

  initialization $x <-$ #text(fill: red)[$x_0 in Omega$]

  repeat

  #text(fill: red)[
    #h(2em) Compute Newton's direction $v$ by solving
    $
      mat(nabla^2 f(x), A^T; A, O) mat(v; lambda)
      = mat(-nabla f(x); 0)
    $
  ]

  #h(2em) $eta <- 1$
  #h(1fr)

  #h(2em) while $f(x + eta v) > f(x) + alpha eta nabla f(x)^T v$ do

  #h(2em) #h(2em) $eta <- beta eta$

  #h(2em) end while

  #h(2em) $x <- x + eta v$

  until #text(fill: red)[$norm(v) <= delta$]

  return x
]
#lemma[Stopping Criterion][
  $v = 0$ iff $x$ is optimal.
]
#proof[][
  $ nabla f(x) + A^T lambda = -nabla^2 f(x) v $
  $
    x "is optimal" & <=> nabla f(x) + A^T lambda = 0 <=> nabla^2 f(x) v = 0 \
                   & <=> v in "Null"(A) inter "Null"(nabla^2 f(x)) = {0} <=> v = 0
  $
]
#proposition[][
  $v$ is a descent direction of $f$ if $v != 0$.
]
#theorem[Convergence Analysis][Newton's Method with Feasible Start][

  $f$ is $m$-strongly convex and $L$-smooth, $nabla^2 f$ is $M$-Lipschitz. The sequence ${x_k}$ produced by Newton's method with feasible start follows the same result as damped Newton's method.

  #note[Convergence Rate][
    + Damped Newton phase: linear decrease
    + Pure Newton phase: $O(c^2^k)$
  ]
]
== Newton's Method with Infeasible Start
#intuition[Linearization of Lagrange Condition][

  $ nabla cal(L)(x^*, lambda^*) = mat(nabla f(x^*) + A^T lambda^*; A x^* - b) = mat(0; 0) $

  $x^* = x + v$, $lambda^* = lambda + w$
  $ mat(nabla f(x + v) + A^T (lambda + w); A (x + v) - b) = mat(0; 0) $
  $nabla f(x + v) approx nabla f(x) + nabla^2 f(x) v$

  $ mat(nabla^2 f(x), A^T; A, 0) mat(v; w) = -mat(nabla f(x) + A^T lambda; A x - b) $
]

#strategy[Newton's Method with Infeasible Start][

  initialization $x <- x_0$, #text(fill: red)[$lambda <- lambda_0$]

  repeat

  #h(2em) Compute $v$, #text(fill: red)[$w$] by solving
  $
    mat(nabla^2 f(x), A^T; A, O) mat(v; w)
    = #text(fill: red)[$-mat(nabla f(x) + A^T lambda; A x - b)$]
  $

  #h(2em) $eta <- 1$
  #h(1fr)

  #h(2em) while #text(fill: red)[$norm(nabla cal(L)(x + eta v, lambda + eta w)) > (1 - alpha eta) norm(nabla cal(L)(x, lambda))$] do

  #h(2em) #h(2em) $eta <- beta eta$

  #h(2em) end while

  #h(2em) $x <- x + eta v$, #text(fill: red)[$lambda <- lambda + eta w$]

  until #text(fill: red)[$A x = b$ and $norm(nabla cal(L)(x, lambda)) <= delta$]

  return x
]
#proposition[][

  $v$ is not necessarily a descent direction of $f$.

  $(v, w)$ is a descent direction of $norm(nabla cal(L))$ if $(v, w) != 0$.
]
= Barrier Method
*ICP*
$ min_x f(x) $
$ A x = b $
$ g_j (x) <= 0, quad j = 1, 2, dots, m $
$f, g_j$ are smooth and convex.

#intuition[][
  $ overline(S) = {x : g_j (x) <= 0, j = 1, 2, dots, m} $
  ICP is equivalent to
  $ min_x f(x) + I_(overline(S)) (x) $
  $ A x = b $
  where $I_(overline(S))$ is the indicator of $overline(S)$
  $ I_(overline(S)) (x) = cases(0 quad& x in overline(S), + infinity quad& x in.not overline(S)) $

  We will approximate $I_(overline(S)) (x)$ by barrier functions.
]

#definition[Barrier Function][

  $S$ is the interior of $overline(S)$,
  $ S = {x : g_j (x) < 0, j = 1, 2, dots, m} $
  $B : S -> RR$ is continuous and $B(x) -> + infinity$ as $x in S$ approaches the boundary of $S$
]
#definition[Logarithmic Barrier Function][
  $ B(x) = - sum_(j=1)^m log(-g_j (x)) $
]
#definition[Inverse Barrier Function][
  $ B(x) = - sum_(j=1)^m 1/(g_j (x)) $
]

In the rest of this section, $B$ denotes the logarithmic barrier function.

#strategy[Barrier Method][

  $ min_x F(x) = f(x) + 1/tau B(x) $
  $ A x = b $
  A large $tau$ yields an accurate approximation.
]
#definition[Central Point & Central Path][$x^* (tau)$]
#lemma[Suboptimality Gap of Central Point][

  $x^*(tau)$ is $m/tau$-suboptimal i.e.
  $ f(x^* (tau)) - f^* <= m/tau $
]
#proposition[Modified KKT Conditions][
  + *Stationarity*
    $ nabla f(x^*(tau)) + A^T lambda^* + sum_(j=1)^m mu_j^* nabla g_j (x^*(tau)) = 0 $

  + *Nonnegativity*
    $ mu_j^* #text(fill: red)[$>$] 0, quad j = 1, 2, dots, m $

  + *Approximate Complementary Slackness*
    $ mu_j^* g_j (x^*(tau)) = #text(fill: red)[$-1/tau$] approx 0, quad j = 1, 2, dots, m $

  + *Primal Feasibility*
    $ A (x^*(tau)) = b $
    $ g_j (x^*(tau)) < 0, quad j = 1, 2, dots, m $
]
#strategy[Barrier Method][

  Choose a #text(fill: red)[strictly feasible] $x_0$ s.t. $A x_0 = b$ and $g(x_0) < 0$, and $tau_0 > 0$

  for $k = 0, 1, 2, dots$ do

  #h(2em) $x_(k+1) <- arg min_(x : A x = b) {f(x) + 1/tau_k B(x)}$ #text(fill: red)[starting from $x_k$]

  #h(2em) if $tau_k >= m/epsilon$ then

  #h(2em) #h(2em) return $x_(k+1)$

  #h(2em) end if

  #h(2em) $tau_(k+1) <- rho tau_k$

  end for

]
#strategy[Find Strictly Feasible Initial Point][
  $ min_(x, s) s $
  $ A x = b $
  $ g_j (x) <= s $
  Use the barrier method with initial point $s_0 > max_(1 <= j <= m) g_j (x_0)$ where $x_0$ is an arbitrary point that satisfies $A x_0 = b$
]
#strategy[Find Strictly Feasible Initial Point][
  $ min_(x, s) f(x) - 1/tau sum_(j=1)^m log (s - g_j (x)) $
  $ A x = b $
  $ s = 0 $
  Use Newton's method with infeasible start with initial point $x_0 in "dom"f inter inter.big_(j=1)^m "dom"g_i, s_0 > max_(1 <= j <= m) g_j (x_0)$
]
#strategy[Find Strictly Feasible Initial Point][
  $ min_(x, s, z) f(x + z_0) - 1/tau sum_(j=1)^m log (s - g_j (x + z_j)) $
  $ A x = b $
  $ s = 0 $
  $ z = (z_0, dots, z_m) = 0 $
  Use Newton's method with infeasible start with initial point $x_0$, $z_j_0$ s.t. $x_0 + z_0_0 in "dom"f, x_0 + z_j_0 in "dom"g_j, j=1,dots, m$, $s_0 > max_(1 <= j <= m) g_j (x_0 + z_j_0)$
]
=
== Dual LP
=== Dual LP
#definition[Dual LP][
  #columns(2)[
    $ min_x f(x) = c^T x $
    $ A x = b $
    $ G x >= h $
    #colbreak()
    $ max_(lambda, mu) psi(lambda, mu) = b^T lambda + h^T mu $
    $ A^T lambda + G^T mu = c $
    $ mu >= 0 $
  ]
]
#intuition[Lower Bound][
  $ c^T x = lambda^T A x + mu^T G x >= lambda^T b + mu^T h =: psi(lambda, mu) $
]
=== Weak and Strong Duality
#columns(2)[
  $ min_x f(x) = c^T x $
  $ A x >= b $
  #colbreak()
  $ max_y psi(y) = b^T y $
  $ A^T y = c $
  $ y >= 0 $
]
#theorem[Weak Duality][
  $ f^* >= psi^* $
]
#proof[][
  $ c^T x = (A^T y)^T x = y^T A x >= y^T b $

]
#theorem[Strong Duality][

  If either $f^*$ or $psi^*$ is finite, then strong duality holds, and there exist optimal solutions $x^*$ and $y^*$ such that
  $ c^T x^* = f^* = psi^* = b^T y^* $
]
#proof[][Will follow from Slater's Theorem]

#theorem[Kantorovich-Rubinstein Duality][
  $
    W_1 (a,b) = inf_(x in Pi(a, b)) sum_(i,j) d(x_i,y_j) x_(i j)
    = sup_(h "is 1-Lipschitz")
    [sum_j b_j h(y_j) - sum_i a_i h(x_i)]
  $

  $
    W_1 (a,b) = inf_(x in Pi(a, b)) EE_((X,Y) tilde x) [d(X,Y)]
    = sup_(h "is 1-Lipschitz")
    [EE_(Y tilde b) [h(Y)] - EE_(X tilde a) [h(X)]]
  $
]
== Lagrange Duality in General Problems
=== Dual Function and Dual Problem
#definition[Lagrange Dual Problem][
  #columns(2)[
    $ min_x f(x) $
    $ h_i (x) = 0, i = 1, 2, dots, k $
    $ g_j (x) <= 0, j= 1, 2, dots, m $
    #colbreak()
    $ max_(lambda, mu) phi(lambda, mu) $
    $ mu >= 0 $
  ]
]
#definition[Dual Function][
  $
    phi(lambda, mu) = inf_(x in D) cal(L)(x, lambda, mu) = inf_(x in D) (f(x) + sum_(i=1)^k lambda_i h_i (x) + sum_(j=1)^m mu_j g_j (x))
  $
  $D = "dom"f inter (inter.big_(i=1)^k "dom"h_i)inter (inter.big_(j=1)^m "dom"g_j)$
]

#proposition[Lower Bound for Optimal Value][
  $ f^* >= phi(lambda, mu) $
]
#proof[][
  - If $Omega = emptyset$, $f^* = + infinity$, trivially true
  - If $Omega != emptyset$, for $mu >= 0, x in Omega$
    $ f(x) >= f(x) + sum_(i=1)^k lambda_i h_i (x) + sum_(j=1)^m mu_j g_j (x) = cal(L)(x, lambda, mu) $
    $
      f^* = inf_(x in Omega)f(x) >= inf_(x in Omega) cal(L) (x, lambda, mu) >= inf_x cal(L)(x, lambda, mu) = phi(lambda, mu)
    $
]
#proposition[Concavity of Dual Function][

  $phi(lambda, mu)$ is always concave.
]
#proof[][
  $ phi(lambda, mu) = -sup_(x in D) (-f(x) - sum_(i=1)^k lambda_i h_i (x) - sum_(j=1)^m mu_j g_j (x)) $
  is the negative of the pointwise supremum of affine functions in $(lambda, mu)$
]
=== Weak and Strong Duality
#proposition[Weak Duality][
  $ f^* >= phi^* $
]
#proof[][Trivial]
#proposition[Strong Duality][

  Under some condition,
  $ f^* = phi^* $
]
#definition[Optimal Duality Gap][
  $ f^* - phi^* $
]
#definition[Duality Gap][
  $ f(x) - phi(lambda, mu) $
  is the duality gap associated with $x$ and $(lambda, mu)$
]

=== Slater's Condition
Consider a convex problem,
$ min_x f(x) $
$ g_j (x) <= 0, j= 1, 2, dots, m $
$ h (x) = A x - b = 0 $
$D = "dom"f inter (inter.big_(j=1)^m "dom"g_j)$
#definition[Slater's Condition][

  The above problem is strictly feasible i.e.
  $ exists x_0 in "int"D "s.t." g_j (x_0) < 0, A x_0 = b $
]
#definition[Refined Slater's Condition][

  For affine $g_j$, the requirement $g_j (x_0) < 0$ can be relaxed to feasibility $g_j (x_0) <= 0$
]
#theorem[Slater's Theorem][

  Strong duality holds under (refined) Slater's condition. Furthermore, if $phi^* > -infinity$, it is attained by some $(lambda^*, mu^*)$.
]
=== KKT Conditions Revisited
#theorem[][

  KKT conditions hold at $x^*$ with Lagrange multipliers $lambda^*, mu^*$ if and only if all the following conditions hold
  + strong duality holds i.e. $f^* = phi^*$
  + $x^*$ is a primal optimal solution i.e. $f^* = f(x^*)$
  + $(lambda^*, mu^*)$ is a dual optimal solution i.e. $phi^* = phi(lambda^*, mu^*)$
]
#corollary[][

  If $x^*$ is a minimum of a differentiable convex problem that satisfies (refined) Slater's condition, then the KKT conditions hold at $x^*$ with some Lagrange multipliers $lambda^*, mu^*$
]
