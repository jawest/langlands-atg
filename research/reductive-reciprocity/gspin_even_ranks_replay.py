"""Independent finite checks for the private higher even GSpin referee addendum."""
from math import comb, isqrt, prod


def check(condition):
    if not condition:
        raise ArithmeticError("certificate failed")


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def periods(m, p, g):
    check(prime(p) and len({pow(g, j, p) for j in range(p-1)}) == p-1)
    cosets = [[pow(g, j, p) for j in range(i, p-1, m)] for i in range(m)]
    # Multiply (X + theta_i) in Z[C_p][X], ascending X powers.
    P = [[1] + [0]*(p-1)]
    for H in cosets:
        Q = [[0]*p for _ in range(len(P)+1)]
        for i, row in enumerate(P):
            for j, c in enumerate(row):
                Q[i+1][j] += c
                for h in H:
                    Q[i][(j+h) % p] += c
        P = Q
    check(all(len(set(row[1:])) == 1 for row in P))
    return cosets, [row[0]-row[1] for row in P]


def example(m, p, g, root, t, d, C, coeff, shift, norm, q, w, factors, rows):
    H, P = periods(m, p, g)
    check(P == coeff and root**2 % p == 21 and (p-1) % (2*m) == 0)
    u, v = shift
    for j in range(m+1):
        check(sum(P[i]*comb(i, j)*u**(i-j)*v**(m-i)
                  for i in range(j, m+1)) > 0)
    check((t-2*d)*v > C*u and C % 8 == 0)
    A = B = 0
    for i in reversed(range(m+1)):
        A, B = t*A + 5*d*B + C**(m-i)*P[i], d*A + (t+d)*B
    check((A, B) == norm and A*A+A*B-5*B*B == q)
    # Exact order q-1 in (Z/qZ)^* forces phi(q)=q-1.
    check(prod(factors) == q-1 and all(prime(f) for f in set(factors)))
    check(pow(w, q-1, q) == 1)
    check(all(pow(w, (q-1)//f, q) != 1 for f in set(factors)))
    z = pow(2, (q-1)//p, q)
    check(z != 1 and pow(z, p, q) == 1)
    x = -A*pow(B, -1, q) % q
    check((x*x-x-5) % q == 0)
    def signs(y):
        values = [t+d*y+C*sum(pow(z, j, q) for j in h) for h in H]
        return ''.join({0:'0', 1:'+', q-1:'-'}[pow(a, (q-1)//2, q)] for a in values)
    check((signs(x), signs(1-x)) == rows)
    ex, inert, res = (3, 7, 37) if m == 5 else (7, 3, 41)
    check(C % ex == 0 and prime(m) and pow(inert, (p-1)//m, p) == res != 1)
    print(2*m, '+ 2', 'N_L/E =', (A, B), 'q =', q, 'witness =', w, *rows)


example(5, 41, 6, 12, 123, 4, 24, [9,21,-5,-16,-1,1], (19,4),
        (6476053651,2408961332), 28524360224490781813, 2,
        [2,2,3,7,37,41,1487797,150455257], ('0----','+++++'))
example(7, 43, 3, 8, 202, 13, 56, [49,7,-104,38,35,-18,-1,1], (3,1),
        (4843542273049314,2478211076626285), 4755571160428126418494664982961, 17,
        [2,2,2,2,3,3,3,5,11,43,554531,230128429,36474696803], ('++++++0','+++++++'))

# Ray at 3, 7 and the two primes at 5. Character values are powers of i.
mods = (3,7,5,5)
units = {tuple((-1)**i * pow(a,j,p) % p for a,p in zip((1,6,2,3),mods))
         for i in range(2) for j in range(4)}
log5 = {pow(2,j,5): j for j in range(4)}
check(len(units) == 8 and prod(p-1 for p in mods)//len(units) == 24)
for a,b,c,d in units:
    check((2*(a != 1)+2*(pow(b,3,7) != 1)+log5[c]-log5[d]) % 4 == 0)

r, s = 337, 173
check(prime(r) and prime(s) and r % 84 == 1 and 21*r == 7077)
check((67**2-r) % s == (59**2-21) % s == 0)
A, B = 1015827336, 55335641
check(A*A-r*B*B == -1)
a,b,c,d = (A+B)%3, (A-B)%7, (A+67*B)%s, (A-67*B)%s
check((a,b,c,d) == (2,2,83,25) and pow(b,3,7) == 1)
check(c*pow(d,-1,s)%s == 31 and pow(31,43,s) == s-1)
check(pow(-1,43,s) == s-1 and pow(-1,3,7) == 6)
check([y for y in range(1,17) if isqrt(7077*y*y+4)**2 == 7077*y*y+4] == [16])
check(673**2-7077*8**2 == 1 and 337**2-7077*4**2 == r)
check(all(z % p == 1 for p in (3,7) for z in (673,337)))
print("Ray character and both auxiliary planes passed.")
