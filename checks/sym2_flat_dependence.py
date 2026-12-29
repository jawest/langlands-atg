#!/usr/bin/env python3
"""Full regression replay for research/sym2-flat-dependence.md (Sections 1-4).

Delegates all Section 3-4 {4,4,1} extraction, box-concavity, global ceiling,
and Theorem 4.1 checks to the standalone zero-float, zero-optimizer verifier
checks/sym2_441_cert.py, and runs the Section 1 flat-axiom checks and Section 2
unequal-marginal counterexample + numerical curvature diagnostic.

Run with assertions enabled (do not pass -O):
    python3 checks/sym2_flat_dependence.py
"""

import math
from fractions import Fraction

import sym2_441_cert

if not __debug__:
    raise RuntimeError("Run Python with assertions enabled (do not pass -O).")

W = 2.0 * math.sqrt(2.0)
K = 2.0 ** (math.sqrt(2.0) - 1.0)
KAPPA = math.log(K)


def H_bin(x):
    if x <= 0.0 or x >= 1.0:
        return 0.0
    return -x * math.log(x) - (1.0 - x) * math.log(1.0 - x)


def check_section1_flat_obstructions():
    m_v = math.sqrt(2.0) - 1.0
    m_e = 2.0 - math.sqrt(2.0)
    assert abs(4 * m_v + 2 * m_e - W) < 1e-14
    assert abs(2 * m_v + m_e - math.sqrt(2.0)) < 1e-14
    assert abs(2 * m_v + 2 * m_e - 2.0) < 1e-14

    F_S = (2 * m_v + m_e) * math.log(2.0)
    R_S = math.exp(F_S / W)
    assert abs(R_S - math.sqrt(2.0)) < 1e-14
    F_ST = 4 * m_v * math.log(3.0) + m_e * (math.log(2.0) + math.log(4.0))
    R_ST = math.exp(F_ST / W)
    R_ST_closed = (3.0 ** (2.0 - math.sqrt(2.0))) * (2.0 ** (1.5 * (math.sqrt(2.0) - 1.0)))
    assert abs(R_ST - R_ST_closed) < 1e-14
    assert R_ST > 2.0 * R_S + 0.099
    print(f"[SEC 1 PASS] Crofton F_cut fails (add): R(S+T)={R_ST:.8f} > 2*sqrt(2)={2*R_S:.8f}")

    assert (2.0 + 2.0) / W - (math.sqrt(2.0) + math.sqrt(2.0)) / W > 0.414
    print("[SEC 1 PASS] 1-marginal star metric fails (wire) on y_sq: sqrt(2) > 1")


def check_section2_unequal_counterexample():
    S1 = [(0, 0, 0, 0, 1), (1, 1, 1, 1, 0), (1, 0, 1, 0, 0), (0, 1, 0, 1, 0), (1, 0, 0, 1, 0), (0, 1, 1, 0, 0)]
    S2 = [(a1 * 2 + a2, b1 * 2 + b2, c1 * 2 + c2, d1 * 2 + d2, k1 + k2)
          for a1, b1, c1, d1, k1 in S1 for a2, b2, c2, d2, k2 in S1]
    assert len(S2) == 36

    classes = {}
    for s in S2:
        par = tuple(bin(s[i]).count("1") % 2 for i in range(4))
        assert sum(par) % 2 == 0
        classes.setdefault(par, []).append(s)
    assert len(classes[(0, 0, 0, 0)]) == 6
    assert len(classes[(1, 0, 0, 1)]) == 4
    assert len(classes[(0, 1, 0, 1)]) == 4
    assert len(classes[(0, 0, 1, 1)]) == 4
    assert (0, 0, 0, 1) not in classes

    S2_18 = classes[(0, 0, 0, 0)] + classes[(1, 0, 0, 1)] + classes[(0, 1, 0, 1)] + classes[(0, 0, 1, 1)]
    Q_exact = [Fraction(1, 24) if tuple(bin(s[i]).count("1") % 2 for i in range(4)) == (0, 0, 0, 0) else Fraction(1, 16)
               for s in S2_18]
    assert sum(Q_exact) == 1
    mu_e = [Fraction(3, 8), Fraction(1, 8), Fraction(1, 8), Fraction(3, 8)]
    mu_o = [Fraction(1, 8), Fraction(3, 8), Fraction(3, 8), Fraction(1, 8)]
    target_mus = [mu_e, mu_e, mu_e, mu_o]
    for leg in range(4):
        for v in range(4):
            assert sum(q for q, s in zip(Q_exact, S2_18) if s[leg] == v) == target_mus[leg][v]

    A0_exact = 3.75 * math.log(2.0) + 0.25 * math.log(3.0)
    rhs_0 = 6.0 * math.log(2.0) - math.log(3.0)
    viol_0 = A0_exact - rhs_0
    assert abs(viol_0 - (1.25 * math.log(3.0) - 2.25 * math.log(2.0))) < 1e-14
    print(f"[SEC 2 PASS] Scoped unequal-marginal counterexample (e=1/4, c=0): deficit={viol_0:.8f}")

    def sinkhorn(tuples, mus_f, c_val, iters=1200):
        Q = [math.exp(c_val * s[4]) for s in tuples]
        for _ in range(iters):
            for leg in range(4):
                m = [0.0] * 4
                for idx, s in enumerate(tuples):
                    m[s[leg]] += Q[idx]
                ratios = [mus_f[leg][v] / m[v] if m[v] > 1e-30 else 0.0 for v in range(4)]
                for idx, s in enumerate(tuples):
                    Q[idx] *= ratios[s[leg]]
        tot = sum(Q)
        Q = [q / tot for q in Q]
        err = max(abs(sum(Q[idx] for idx, s in enumerate(tuples) if s[leg] == v) - mus_f[leg][v])
                  for leg in range(4) for v in range(4))
        val = -sum(q * math.log(q) for q in Q if q > 1e-30) + c_val * sum(q * s[4] for q, s in zip(Q, tuples))
        return val, err

    mus_14_f = [[float(x) for x in m] for m in target_mus]
    D_sum_14 = 3.0 * math.log(3.0) - 4.0 * math.log(2.0)
    for cname, cval in [("kappa", KAPPA), ("4*kappa", 4.0 * KAPPA)]:
        Aj, err = sinkhorn(S2_18, mus_14_f, cval, 2000)
        assert err < 1e-13
        Asl = 2.0 * math.log(4.0 + 2.0 * math.exp(cval / 2.0))
        viol = Aj - (Asl - D_sum_14)
        assert viol < -0.188
        print(f"[SEC 2 PASS] Unequal e=1/4 c={cname:7s}: deficit={viol:.8f} (err={err:.1e})")

    # Remark 2.2 (numerical diagnostic): 10 basis directional second derivatives around t_*
    ones = [0, 1, 1, 2]
    t0 = 0.2372964334118
    mu_eq = [(1 - t0) ** 2, t0 * (1 - t0), t0 * (1 - t0), t0 ** 2]

    def eval_score(mus_f, p_div):
        t_avg = sum(mus_f[leg][v] * ones[v] for leg in range(4) for v in range(4)) / 8.0
        H_avg = sum(-sum(x * math.log(x) for x in m if x > 1e-30) for m in mus_f) / 4.0
        A1, _ = sinkhorn(S2, mus_f, KAPPA, 500)
        Ap1, _ = sinkhorn(S2, mus_f, (p_div + 1.0) * KAPPA, 500)
        return (W / 2.0) * (H_avg + 2.0 * ((1.0 - t_avg) * math.log(2.0) - math.log(3.0)) + (Ap1 - A1) / p_div)

    corr_v = [1.0, -1.0, -1.0, 1.0]
    ds1 = [-(1 - t0), -t0, (1 - t0), t0]
    ds2 = [-(1 - t0), (1 - t0), -t0, t0]
    basis = [
        ("corr_triv", [[s * x for x in corr_v] for s in [1, 1, 1, 1]]),
        ("corr_diag", [[s * x for x in corr_v] for s in [1, 1, -1, -1]]),
        ("corr_edge1", [[s * x for x in corr_v] for s in [1, -1, 1, -1]]),
        ("corr_edge2", [[s * x for x in corr_v] for s in [1, -1, -1, 1]]),
        ("slot1_triv", [[s * x for x in ds1] for s in [1, 1, 1, 1]]),
        ("slot1_edge1", [[s * x for x in ds1] for s in [1, -1, 1, -1]]),
        ("slot1_edge2", [[s * x for x in ds1] for s in [1, -1, -1, 1]]),
        ("slot2_triv", [[s * x for x in ds2] for s in [1, 1, 1, 1]]),
        ("slot2_edge1", [[s * x for x in ds2] for s in [1, -1, 1, -1]]),
        ("slot2_edge2", [[s * x for x in ds2] for s in [1, -1, -1, 1]]),
    ]
    eps = 1e-4
    f0 = eval_score([mu_eq] * 4, 3.0)
    assert abs(f0 - 0.39452249281) < 1e-8
    max_h = max((eval_score([[mu_eq[v] + eps * dmus[i][v] for v in range(4)] for i in range(4)], 3.0)
                 - 2.0 * f0
                 + eval_score([[mu_eq[v] - eps * dmus[i][v] for v in range(4)] for i in range(4)], 3.0)) / (eps * eps)
                for _, dmus in basis)
    assert max_h < -7.0
    print(f"[SEC 2 PASS] Numerical 10-mode directional curvature at p=3: max d2S/de2={max_h:.4f} (uncertified mixed Hessian)")


def main():
    check_section1_flat_obstructions()
    check_section2_unequal_counterexample()
    print("\n--- Delegating Sections 3-4 to zero-float verifier checks/sym2_441_cert.py ---")
    sym2_441_cert.main()
    print("\nALL REGRESSION CHECKS PASSED")


if __name__ == "__main__":
    main()
