#!/usr/bin/env python3
"""Exact arithmetic checks for the HPS Kummer supplement. Python 3.8+, stdlib.

The logarithm calculation works modulo 19^6 after division by 19.
The Hensel lifting here is finite. The paper proves the infinite-precision
statements and the cohomological, Galois and packet assertions separately.
"""

P, PREC = 19, 6
M = P**PREC


def check(condition, message):
    if not condition:
        raise ArithmeticError(message)


def roots(f, p, digits):
    """Enumerate all roots modulo p**digits, one base-p digit at a time."""
    r, power = [0], 1
    for _ in range(digits):
        r = [x + j*power for x in r for j in range(p)
             if f(x + j*power) % (power*p) == 0]
        power *= p
    return r


def inv(x):
    return pow(x, -1, M)


def log_unit(x):
    """log_19(x)/19 mod 19^6 for a unit x specified mod 19^7."""
    check(x % P != 0, "expected a 19-adic unit")
    w = (pow(x, P-1, P*M)-1)//P
    # x^18 = 1 + 19w. In log(1 + 19w)/(18*19), terms k >= 7 have
    # valuation >= k - 1 - ord_19(k) >= 6. All retained k are units.
    return sum((-P)**(k-1) * w**k * inv((P-1)*k)
               for k in range(1, PREC+1)) % M


def root_square(unit, residue):
    r = roots(lambda x: x*x-unit, P, PREC)
    good = [x for x in r if x % P == residue]
    check(len(good) == 1, "no unique square root with the given residue")
    return good[0]


def check_matrix(i, j, h, alpha, beta, first, second):
    """Test [[i,h],[h,j]] = R diag(alpha,beta) R^t with R lower triangular."""
    x = root_square(i*inv(alpha) % M, first)
    y = h*inv(x*alpha) % M
    z = root_square((j-y*y*alpha)*inv(beta) % M, second)
    check((x*x*alpha-i) % M == 0 and (x*y*alpha-h) % M == 0
          and (y*y*alpha+z*z*beta-j) % M == 0, "matrix congruence")
    check(x*z % P != 0, "singular change of basis")
    return z


def main():
    check(not roots(lambda x: x*x-5, 3, 1), "3 should be inert")
    W = sorted(roots(lambda x: x*x-5, 11, 2))
    check(W == [48, 73], "roots of 5 at 11")
    for x in W:
        a, b = 4+x, 4-x
        check((a*b-11) % 121 == 0 and (a % 11 == 0) != (b % 11 == 0),
              "valuation of v at 11")
    U = sorted(roots(lambda x: x*x-x-1, P, PREC+1), key=lambda x: x % 361)
    check([x % 361 for x in U] == [43, 319], "embeddings of u")
    X = [33, 3] + U
    powers = [pow(x, 18, 361) for x in X]
    logs = [log_unit(x) for x in X]
    reduced = [l % P for l in logs]
    check(powers == [20, 343, 77, 286], "18th powers")
    check(reduced == [18, 1, 15, 4], "normalized logarithms")
    alpha, beta, gamma, other = logs
    delta = log_unit(11)
    check((gamma+other) % M == 0 and (alpha-beta-delta) % M == 0,
          "logarithm identities")
    ratio = gamma**2*inv(alpha*beta) % M
    check(ratio % P == 3, "ratio")
    squares = {x*x % P for x in range(1, P)}
    check((1-4*ratio) % P == 8 and 8 not in squares, "t=2 control")
    check(all((1-ratio*t*t) % P for t in range(P)), "singular reduction")
    good = [t for t in range(P) if (1-ratio*t*t) % P in squares]
    check(good == [0, 1, 6, 7, 9, 10, 12, 13, 18], "integral residue set")
    print("sqrt(5) mod 121 =", W)
    print("u mod 361 =", [x % 361 for x in U])
    print("18th powers mod 361 =", powers)
    print("log/19 mod 19 =", reduced)
    print("ratio mod 19 =", ratio % P, "  Delta(2) mod 19 =", (1-4*ratio) % P)
    print("good t mod 19 =", good)
    for t in (1, 20):
        z = check_matrix(alpha, beta, t*gamma, alpha, beta, 1, 6)
        check((z*z-1+t*t*ratio) % M == 0, "slice square root")
        print("t =", t, "  square root mod", M, "=", z)

    # A nonslice member of the open set in both split embeddings at 19.
    a, c, d = 20, 39, 19
    b = d*d*inv(a) % M
    check((a*b-d*d) % M == 0, "rank-one determinant")
    r = root_square(a, 1)
    check(((d*inv(r))**2-b) % M == 0, "outer product at 11")
    for u in U:
        y = 2*u-1
        eta = (log_unit(4+y)-log_unit(4-y)) % M
        i, j, h = beta+a*delta, beta+b*delta, c*log_unit(u)+d*eta
        check(i*inv(alpha) % P == 1, "pivot ratio")
        check((i*j-h*h)*inv(alpha*beta) % P == 17, "determinant ratio")
        check_matrix(i, j, h, alpha, beta, 1, 6)
    print("open set sample (a,c,d) = (20,39,19) in both embeddings: PASS")
    print("all finite arithmetic checks: PASS")


if __name__ == "__main__":
    main()
