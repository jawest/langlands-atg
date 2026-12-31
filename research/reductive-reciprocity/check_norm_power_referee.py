"""Run with Python 3.9+ without -O. Exact finite controls for NORM-POWER-REFEREE.md."""
from itertools import combinations, product
from math import gcd, isqrt, prod


def small_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def family():
    primes = [13, 17]
    assert all(map(small_prime, primes))
    for j in [7, 3, 3, 18, 15, 102]:
        f = prod(primes)
        p = 8 * f * j + 1
        # Every prime divisor must be 1 mod f by the order of 2.
        assert f*f > p and pow(2, p-1, p) == 1
        assert all(gcd(pow(2, (p-1)//q, p)-1, p) == 1 for q in primes)
        primes.append(p)
    for p, q in combinations(primes, 2):
        assert p % 4 == q % 4 == 1
        assert pow(q, (p-1)//2, p) == pow(p, (q-1)//2, q) == 1
    print("certified eight primes, first five", primes[:5])
    P = primes[:5]
    edges = list(combinations(range(5), 2))
    witnesses = [41, 359, 47, 67, 3, 23, 677, 257, 179, 103]
    assert len(set(witnesses)) == len(edges)
    assert not set(P).intersection(witnesses)
    assert all(map(small_prime, witnesses))

    def negative(a, p):
        t = pow(a, (p-1)//2, p)
        assert t in (1, p-1)
        return int(t != 1)

    vectors = [[negative(p, r) for p in P] for r in witnesses]
    for v, edge in zip(vectors, edges):
        assert tuple(i for i, bit in enumerate(v) if bit) == edge
    outputs = set()
    for mask in range(1 << len(edges)):
        inds = [i for i in range(len(edges)) if (mask >> i) & 1]
        a = prod(witnesses[i] for i in inds)
        symbols = [vectors[i] for i in inds]
        symbols += [[negative(a, p) * (i == j) for i in range(5)]
                    for j, p in enumerate(P)]
        assert all(sum(col) % 2 == 0 for col in zip(*symbols))
        out = sum((sum(v[i]*v[j] for v in symbols) % 2) << t
                  for t, (i, j) in enumerate(edges))
        assert out == mask
        outputs.add(out)
    print("distinct parity vectors", len(outputs))


def tower():
    assert all(pow(p, 2, 5) == 4 for p in [13, 17])
    assert small_prime(101) and pow(5, 25, 101) == 101 % 5 == 1
    assert 29 % 5 == 4 and pow(29, 50, 101) == 100
    groups = elements = errors = 0
    first = None
    for m in range(2, 21):
        divisors = [d for d in range(1, m+1) if m % d == 0]
        seen = set()
        for h, b in product(divisors, repeat=2):
            g, step = m//h, m//b
            for j in range(step):
                if h*j % step:
                    continue
                D = frozenset((i*g, (i*j + l*step) % m)
                              for i in range(h) for l in range(b))
                assert D not in seen and len(D) == h*b
                seen.add(D)
                groups += 1
                k = gcd(m, g*step)
                for x, y in sorted(D):
                    elements += 1
                    assert (h*y) % step == 0
                    c = m*(m-1)//2
                    const = -h*y*g*(g-1)//2
                    assert (const - c*(x*y-y)) % k == 0
                    sums = {(g*t- h*y*g*(g-1)//2) % m for t in range(0, m, step)}
                    assert sums == {(const+t) % m for t in range(0, m, k)}
                    # Cyclic iff some element has order |D|. Test the wrong
                    # local degree on the actual second symbol of a.
                    if gcd(h*b, m) == h*b and any(
                            m//gcd(u, v, m) == h*b for u, v in D):
                        wrong_h = m//gcd(m, x)
                        if (wrong_h-h)*y % m:
                            errors += 1
                            if first is None:
                                first = m
    assert groups == 752 and first == 4
    print("subgroups, marked elements, cyclic symbol errors, first m",
          groups, elements, errors, first)


def quaternion():
    # i^x j^y (-1)^z, and the trace in the faithful degree-two representation.
    Q = list(product(range(2), repeat=3))

    def mul(u, v):
        x, y, z = u
        a, b, c = v
        return (x ^ a, y ^ b, (z+c+x*a+y*b+y*a) % 2)

    def trace(u):
        x, y, z = u
        return 0 if x or y else 2*(-1)**z

    assert all(mul(mul(u, v), w) == mul(u, mul(v, w)) for u, v, w in product(Q, repeat=3))
    assert all(mul(u, u) == (0, 0, int(any(u[:2]))) for u in Q)
    assert sum(trace(u)**2 for u in Q) == len(Q)
    for a, b in product(range(2), repeat=2):
        assert all(trace(u)*(-1)**(a*u[0]+b*u[1]) == trace(u) for u in Q)
    print("quaternion factor set and four twists OK")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    family()
    tower()
    quaternion()
