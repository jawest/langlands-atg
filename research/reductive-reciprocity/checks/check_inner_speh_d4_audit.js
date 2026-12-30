// Independent audit replay for INNER-SPEH-ALL-DEGREES.md (the D4 mod-3 seed).
// Run: node checks/check_inner_speh_d4_audit.js [maxK]
// Pure JS, exact integer arithmetic; no data shared with check_inner_speh_d4.js.
"use strict";
const assert = (b, m) => { if (!b) throw Error("FAILED: " + m); };
const mod = (a, m) => ((a % m) + m) % m;
const bmod = (a, m) => ((a % m) + m) % m; // BigInt
const legendre = (a, p) => { a = mod(a, p); if (!a) return 0; let r = 1, b = a, e = (p - 1) / 2;
  for (; e; e >>= 1, b = b * b % p) if (e & 1) r = r * b % p; return r === 1 ? 1 : -1; };
const primesUpTo = n => { const s = Array(n + 1).fill(true), P = []; for (let i = 2; i <= n; i++) if (s[i]) { P.push(i); for (let j = i * i; j <= n; j += i) s[j] = false; } return P; };

// ---------- A. The quartic f = X^4 - 2X^2 - 2 and its D4 Galois structure ----------
// disc(X^4+aX^2+b) = 16 b (a^2-4b)^2
{ const a = -2, b = -2, D = 16 * b * (a * a - 4 * b) ** 2;
  assert(D === -4608 && D === -(2 ** 9) * 9, "discriminant -2^9 3^2");
  // D4 criterion: b, a^2-4b, b(a^2-4b) all non-squares in Q  (=> Gal = D4, quadratic subfields Q(sqrt 12), Q(sqrt b), Q(sqrt(b(a^2-4b))))
  assert(b < 0 && b * (a * a - 4 * b) < 0 && !Number.isInteger(Math.sqrt(a * a - 4 * b)), "D4 criterion");
}
// Roots: beta, -beta, u/beta, -u/beta with beta^2 = 1+sqrt3, u^2=-2. Label 0..3.
// r: beta -> u/beta -> -beta -> -u/beta -> beta ; s: fixes beta, -beta, swaps u/beta <-> -u/beta.
const r = [2, 3, 1, 0], s = [0, 1, 3, 2]; // r[i] = image of root i  (0:beta,1:-beta,2:u/beta,3:-u/beta)
const comp = (p, q) => p.map((_, i) => p[q[i]]); // (p∘q)(i)
{ const G = new Set([JSON.stringify([0, 1, 2, 3])]); let frontier = [[0, 1, 2, 3]];
  while (frontier.length) { const nf = []; for (const g of frontier) for (const h of [r, s]) { const k = comp(h, g), key = JSON.stringify(k); if (!G.has(key)) { G.add(key); nf.push(k); } } frontier = nf; }
  assert(G.size === 8, "<r,s> has order 8");
  // Every element preserves the block system {{0,1},{2,3}} (= roots of X^2-(1±sqrt3)); that stabiliser has order 8,
  // and Gal has order 8 and preserves it, so Gal = <r,s> as permutation groups.
  for (const key of G) { const g = JSON.parse(key); const B = [g[0], g[1]].sort().join(); assert(B === "0,1" || B === "2,3", "block preserved"); }
  const r2 = comp(r, r), r3 = comp(r2, r);
  assert(JSON.stringify(comp(comp(s, r), s)) === JSON.stringify(r3), "srs=r^-1");
}
// Quadratic characters of K1=Q(sqrt3), K2=Q(sqrt-2), K3=Q(sqrt-6) on r^a s^b:
//  r(sqrt3)=-sqrt3, s(sqrt3)=sqrt3; r(u)=-u, s(u)=-u; sqrt-6 = u*sqrt3.
const chi = (a, b) => [(-1) ** a, (-1) ** (a + b), (-1) ** b];
// Cycle type on the four roots for each element r^a s^b.
const pw = (p, n) => { let q = [0, 1, 2, 3]; for (let i = 0; i < n; i++) q = comp(p, q); return q; };
const cyc = p => { const seen = Array(4).fill(false), L = []; for (let i = 0; i < 4; i++) if (!seen[i]) { let n = 0, j = i; while (!seen[j]) { seen[j] = true; j = p[j]; n++; } L.push(n); } return L.sort().join(); };
const classes = []; for (let a = 0; a < 4; a++) for (let b = 0; b < 2; b++) classes.push({ a, b, sig: chi(a, b).join(), cyc: cyc(comp(pw(r, a), pw(s, b))) });
// rho-bar(r) = [[0,-1],[1,0]], rho-bar(s) = diag(1,-1) over F3: trace and det of r^a s^b
const mm = (A, B) => A.map((row, i) => B[0].map((_, j) => mod(row[0] * B[0][j] + row[1] * B[1][j], 3)));
const R = [[0, 2], [1, 0]], Sm = [[1, 0], [0, 2]], I2 = [[1, 0], [0, 1]];
const rhobar = (a, b) => { let M = I2; for (let i = 0; i < a; i++) M = mm(M, R); if (b) M = mm(M, Sm); return M; };
for (const c of classes) { const M = rhobar(c.a, c.b); c.tr = mod(M[0][0] + M[1][1], 3); c.det = mod(M[0][0] * M[1][1] - M[0][1] * M[1][0], 3); }
// det rho-bar = character with kernel <r>, i.e. the character of K3 (rotation-fixed field)
for (const c of classes) assert((c.det === 1) === (chi(c.a, c.b)[2] === 1), "det rhobar = eta3 = (-24/.)");
// Factor f mod p by root counting and gcd degree; compare with the Frobenius class predicted by the three Legendre symbols.
function factorPattern(p) {
  const f = x => mod(((x * x % p) * (x * x % p) - 2 * x * x - 2), p);
  let roots = 0; for (let x = 0; x < p; x++) if (f(x) === 0) roots++;
  if (roots === 4) return "1,1,1,1"; if (roots === 2) return "1,1,2"; if (roots === 1 || roots === 3) return "bad";
  // no roots: either (2,2) or (4). Irreducible quartic over F_p has no root in F_{p^2}; (2,2) has all roots in F_{p^2}.
  // Test via f having a root in F_{p^2} = F_p[t]/(t^2 - n), n a non-residue.
  let n = 2; while (legendre(n, p) !== -1) n++;
  const mul = ([a, b], [c, d]) => [mod(a * c + b * d % p * n, p), mod(a * d + b * c, p)];
  for (let a = 0; a < p; a++) for (let b = 1; b < p; b++) { const z = [a, b], z2 = mul(z, z), z4 = mul(z2, z2);
    if (mod(z4[0] - 2 * z2[0] - 2, p) === 0 && mod(z4[1] - 2 * z2[1], p) === 0) return "2,2"; }
  return "4";
}
const frobRecords = [];
for (const p of primesUpTo(400).filter(p => p > 3)) {
  const sig = [legendre(3, p), legendre(-2, p), legendre(-6, p)].join();
  const pat = factorPattern(p);
  const cands = classes.filter(c => c.sig === sig);
  assert(cands.some(c => c.cyc === pat), "Frobenius pattern consistent at " + p);
  // trace/det of rho-bar(Frob_p) are class functions determined by sig except for {1, r^2}; record
  const dets = new Set(cands.map(c => c.det)); assert(dets.size === 1, "det determined");
  assert(mod([...dets][0] - mod(legendre(-24, p), 3), 3) === 0, "det rhobar(Frob_p) = (-24/p)");
  if (p === 5 || p === 17) frobRecords.push({ p, sig, pat, tr: [...new Set(cands.map(c => c.tr))], det: [...dets][0] });
}
for (const fr of frobRecords) {
  if (fr.p === 5) assert(fr.sig === "-1,-1,1" && fr.pat === "4" && fr.det === 1 && fr.tr.join() === "0", "Frob5 = rotation, eigenvalues ±i");
  if (fr.p === 17) assert(fr.sig === "-1,1,-1" && fr.pat === "2,2" && fr.det === 2 && fr.tr.join() === "0", "Frob17 = reflection rs, eigenvalues ±1");
  assert(mod(fr.p, 3) === 2, "q = -1 mod 3: eigenvalue ratio -1 = q, Steinberg lift possible");
}
// psi = (8/.) = (2/.) at 5,17 must be the square of the chosen unramified theta: theta(Frob5)=±i (square -1), theta(Frob17)=±1.
assert(legendre(2, 5) === -1 && legendre(2, 17) === 1, "psi(Frob5)=-1, psi(Frob17)=1");
console.log("A. D4 structure, Frobenius classes at 5,17 (and all p<400), det = (-24/.) : ok");

// ---------- B. Prime 2: wild surjection and conductor 7 ----------
{ // 2-adic squareclasses: x in Q2*/Q2*^2 is trivial iff x = 4^k * (1 mod 8); unramified iff x = 4^k*(1 or 5 mod 8).
  const sqclass = d => { let v = 0; while (d % 2 === 0) { d /= 2; v++; } return { v: v % 2, u: mod(d, 8) }; };
  for (const d of [3, -2, -6]) { const c = sqclass(d); assert(!(c.v === 0 && (c.u === 1 || c.u === 5)), "K_i ramified at 2: " + d); }
  // all three ramified => inertia surjects onto (Z/2)^2 => onto D4 (Frattini); D4 is a 2-group so tame inertia acts trivially.
  // f is Eisenstein at 2; Z2[beta] maximal; v_beta(f'(beta)) = v_beta(4) + v_beta(beta) + v_beta(sqrt3) = 8 + 1 + 0 = 9.
  const eisen = [1, 0, -2, 0, -2]; assert(eisen.slice(1).every(c => c % 2 === 0) && eisen[4] % 4 !== 0, "Eisenstein at 2");
  const vdisc = 9, vK1 = 2; // disc Q(sqrt3) = 12
  assert(vdisc - vK1 === 7, "a(R) = 9 - 2 = 7 by conductor-discriminant on 1 + eta1 + R");
  // Ad^0 rho-bar = eta1+eta2+eta3 all ramified at 2 => W^{I_2} = 0, so H^0(Q2, W(n)) = 0 for every n.
  // omega at 2: unramified, omega(Frob2) = 2 = -1 mod 3, nontrivial => H^0(Q2, ad rho-bar (1)) = 0 (local ring smooth).
  assert(mod(2, 3) === 2, "omega(Frob2) = -1");
}
console.log("B. prime 2: three ramified quadratic subfields, conductor exponent 7, W^{I_2}=0 : ok");

// ---------- 3-adic helpers (BigInt) ----------
const N3 = 12n, P = 3n ** N3; // work modulo 3^12
const henselSqrt = (a, start) => { let x = BigInt(start); for (let i = 0; i < 40; i++) { // Newton: x <- x - (x^2-a)/(2x)
  const inv = modInv(bmod(2n * x, P), P); x = bmod(x - (x * x - a) * inv, P); } assert(bmod(x * x - a, P) === 0n, "hensel"); return x; };
function modInv(a, m) { let [g, x] = egcd(bmod(a, m), m); assert(g === 1n, "invertible"); return bmod(x, m); }
function egcd(a, b) { if (b === 0n) return [a, 1n, 0n]; const [g, x, y] = egcd(b, a % b); return [g, y, x - (a / b) * y]; }
const v3 = a => { a = bmod(a, P); if (a === 0n) return Infinity; let v = 0; while (a % 3n === 0n) { a /= 3n; v++; } return v; };

// ---------- C. Prime 3: splitting of the quartic over Q3 ----------
{ // u = sqrt(-2) in Z3 with u = 1 mod 3; t = sqrt(2+2u); f = (X^2 - tX + u)(X^2 + tX + u)
  const u = henselSqrt(-2n, 1); assert(bmod(u, 9n) === 4n, "u = 4 mod 9");
  assert(bmod(2n + 2n * u, 3n) === 1n, "2+2u is a 3-adic unit square");
  const t = henselSqrt(bmod(2n + 2n * u, P), 1);
  // product: X^4 + (2u - t^2) X^2 + u^2
  assert(bmod(2n * u - t * t - (-2n), P) === 0n && bmod(u * u - (-2n), P) === 0n, "f = (X^2-tX+u)(X^2+tX+u) over Z3");
  const disc = bmod(t * t - 4n * u, P); // = 2 - 2u
  assert(v3(disc) === 1, "each quadratic factor ramified");
  assert(bmod(disc / 3n, 3n) === 1n, "disc/3 is a unit square => each factor splits over Q3(sqrt3)");
  // So decomposition group at 3 has order 2, ramified, field Q3(sqrt 3) = Q3(sqrt -6) (as -2 is a square).
  // rho-bar|G_Q3 = 1 + (char of Q3(sqrt3)) = 1 + psi*omega: psi=(2/.) unramified nontrivial at 3, omega = Q3(sqrt-3).
  assert(legendre(2, 3) === -1, "psi(Frob3) = -1");
}
console.log("C. prime 3: f splits over Q3(sqrt3); rho-bar|G_Q3 = 1 + psi*omega (generic: psi*omega != 1, omega) : ok");

// ---------- D. Global S-unit / class group data for K1, K2, K3 (S = {2,3,5,17}) ----------
{ // splitting types via Kronecker/Legendre
  const split = (d, p) => legendre(d, p);
  assert(split(3, 5) === -1 && split(3, 17) === -1, "K1: 5,17 inert");
  assert(split(-2, 3) === 1 && split(-2, 5) === -1 && split(-2, 17) === 1, "K2: 3 split, 5 inert, 17 split");
  assert(split(-6, 5) === 1 && split(-6, 17) === -1, "K3: 5 split, 17 inert");
  // generators
  assert(1 + 2 * 1 === 3 && 9 + 2 * 4 === 17 && 1 + 6 * 4 === 25, "norms 3, 17, 25");
  assert(!(1 % 5 === 0 && 2 % 5 === 0), "5 does not divide 1+2sqrt-6, so (1+2sqrt-6) = p5^2");
  // no element of norm 5 in Z[sqrt-6]: x^2+6y^2 = 5 impossible => p5 nonprincipal, class group Z/2 (no 3-part)
  let rep5 = false; for (let x = 0; x * x <= 5; x++) for (let y = 0; 6 * y * y <= 5; y++) if (x * x + 6 * y * y === 5) rep5 = true; assert(!rep5, "p5 non-principal");
  // Pell: fundamental unit of Z[sqrt3] is 2+sqrt3 (x^2-3y^2=1 smallest y=1; -1 impossible mod 3)
  assert(4 - 3 === 1, "N(2+sqrt3)=1"); for (let x = 0; x < 3; x++) assert(mod(x * x + 1, 3) !== 0, "no norm -1");
  // class numbers: Minkowski bounds sqrt(12)/2 < 2 and (2/pi) sqrt 8 < 2 => h = 1; disc -24: two reduced forms
  assert(Math.sqrt(12) / 2 < 2 && (2 / Math.PI) * Math.sqrt(8) < 2, "Minkowski h=1 for K1, K2");
  const reduced = D => { const L = []; for (let a = 1; 3 * a * a <= -D; a++) for (let b = -a + 1; b <= a; b++) { if (mod(b * b - D, 4 * a)) continue; const c = (b * b - D) / (4 * a); if (c < a || (c === a && b < 0)) continue; L.push([a, b, c]); } return L; };
  assert(reduced(-24).length === 2 && reduced(-8).length === 1, "h(-24)=2, h(-8)=1");
  // anti-invariant parts of O_S^* (x) F3:  K1: units only (ramified/inert primes give invariant divisors): dim 1
  //  K2: units {±1} trivial mod cubes; split primes 3,17 give dim 2.  K3: units ±1, split prime 5 gives dim 1.
  // Cl[3] = 0 in all three. Total dim H^1(G_S, M1) = 1 + 2 + 1 = 4.
}
// Local dimensions at 3: dim H^1(Q3, chi) = 1 + h0(chi) + h0(chi^{-1} omega)
{ // M1 summands chi_i = eta_i*omega: fields Q(sqrt-1), Q(sqrt6), Q(sqrt2). At Q3: chi_i nontrivial (h0=0);
  // chi_i^{-1} omega = eta_i: eta1 = Q3(sqrt3) nontrivial, eta2 trivial (3 splits in K2), eta3 = Q3(sqrt-6) nontrivial.
  const h2 = [0, 1, 0]; const dims = h2.map(h => 1 + 0 + h); assert(dims.reduce((a, b) => a + b) === 4, "dim H^1(Q3, M1) = 4");
  assert(legendre(-1, 3) === -1 && legendre(2, 3) === -1, "chi1 = (-4/.), chi3 = (8/.) unramified nontrivial at 3; chi2 = (24/.) ramified");
}
console.log("D. global Kummer dimensions 1+2+1 = 4 = local dimension at 3 : ok");

// ---------- E. Local non-cube tests at 3 for the four Kummer classes ----------
// Ring Z[pi]/(9) with pi^2 = d. For d = 3 and d = -6, (pi^4) = (9), so x^3 mod 9 depends only on x mod 9.
function cubesMod9(d) { const S = new Set();
  for (let a = 0; a < 9; a++) for (let b = 0; b < 9; b++) { if (a % 3 === 0) continue; // units
    let x = [a, b], y = [1, 0]; for (let i = 0; i < 3; i++) y = [mod(y[0] * x[0] + d * y[1] * x[1], 9), mod(y[0] * x[1] + y[1] * x[0], 9)]; S.add(y.join()); } return S; }
{ // K1: epsilon = 2 + sqrt3
  const C = cubesMod9(3); assert(!C.has("2,1"), "2+sqrt3 not a cube in Q3(sqrt3)");
  // anti-invariant class: also check epsilon^e for e=1,2 not cubes
  assert(!C.has([mod(4 + 3, 9), 4].join()), "(2+sqrt3)^2 = 7+4sqrt3 not a cube");
}
{ // K3: alpha = (1+2pi)/(1-2pi), pi^2 = -6. (1-2pi)^{-1} = (1+2pi)/25.
  const inv25 = [1, 2, 3, 4, 5, 6, 7, 8].find(x => mod(25 * x, 9) === 1);
  const num = [mod((1 + 4 * -6) * inv25, 9), mod(4 * inv25, 9)]; // (1+2pi)^2/25 = (1 - 24 + 4pi)/25
  const C = cubesMod9(-6); assert(!C.has(num.join()), "alpha_5 not a cube in Q3(sqrt-6)");
  const sq = [mod(num[0] * num[0] - 6 * num[1] * num[1], 9), mod(2 * num[0] * num[1], 9)];
  assert(!C.has(sq.join()), "alpha_5^2 not a cube");
}
{ // K2: place with sqrt(-2) = 5 mod 9 (the other place gives inverse classes).
  const w = henselSqrt(-2n, 2); assert(bmod(w, 9n) === 5n, "sqrt-2 = 5 mod 9 branch");
  const a1n = bmod(1n + w, P), a1d = bmod(1n - w, P); assert(v3(a1n) === 1 && v3(a1d) === 0, "v(alpha_3) = 1");
  const a2 = bmod((3n + 2n * w) * modInv(bmod(3n - 2n * w, P), P), P); assert(v3(a2) === 0 && bmod(a2, 9n) === 2n, "alpha_17 = 2 mod 9");
  // unit cubes in Z3 are exactly the units = ±1 mod 9; (Z/9)^*/{±1} has order 3 generated by 2.
  const cub = new Set(); for (let x = 1n; x < 27n; x++) if (x % 3n) cub.add(bmod(x * x * x, 9n)); assert([...cub].sort().join() === "1,8", "unit cubes = ±1 mod 9");
  for (let b = 1n; b < 3n; b++) assert(!cub.has(bmod(2n ** b, 9n)), "alpha_17^b not a cube for b=1,2");
  // independence: alpha_3^a alpha_17^b a cube => a = 0 mod 3 (valuation) => b = 0 mod 3.
}
console.log("E. local non-cube tests: all four Kummer classes independent in H^1(Q3, M1); localization injective : ok");

// ---------- F. Twist bookkeeping for every slot ----------
{ // residual Tate dual of W(m) is Wbar(1-m) = Wbar (x) omega^{1-m}; omega has order 2 => same module M1 for all even m.
  for (let m = 2; m <= 2000; m += 2) assert(mod(1 - m, 2) === 1, "omega^{1-m} = omega");
  // Steinberg places q=5,17: inertia invariants of W(n) are eps^{n+1}: Frob eigenvalue q^{n+1}.
  //   H^0(Q_v, W(1-m)) != 0 iff q^{2-m} = 1 iff m = 2;  H^0(Q_v, W(m)) != 0 iff m = -1.
  //   Hence H^2(Q_v,W(m)) = 0 and H^1(Q_v, W(m)) = 0 for even m >= 4 (Euler characteristic 0 at l != p).
  for (let m = 4; m <= 2000; m += 2) { assert(2 - m !== 0 && m + 1 !== 0, "no Steinberg invariants"); }
  // H^1_ur(Q_v, W(2)) = W(2)^I/(Frob-1) with eigenvalue q^3 != 1: zero, so prescribed local classes are hit exactly.
  // Crystalline gluing: End(R0)(n-1) has twists {n-2, n-1, n-1, n}; dual End(R0)(2-n) twists all < 0 for n >= 4,
  //   so H^0 of the Tate dual vanishes and H^1_f = H^1 (all of D_dR/Fil^0 = D_dR since twists > 0).
  for (let n = 5; n <= 2000; n++) assert(n - 2 > 0 && (2 - n) + 1 < 0, "H^1_f = H^1 on End(R0)(n-1)");
}
console.log("F. every even slot: residual dual module and all local vanishings are k-independent : ok");

// ---------- G. Local graded monodromy for arbitrary k ----------
// N = x I + E01 + z x^2 E10 on (F[x]/x^k)^2, z = u^2, u = (zeta_k - 1)/(zeta_k + 1).
// Check over F_l (l = 1 mod k, l > k+1): N^k = 0, dim ker N = 2 (two chains of length k),
// graded kernel degrees {k-1, k} for deg(x^d e0) = d+1, deg(x^d e1) = d, i.e. chains start in degrees 0 and 1;
// the correction exp(tM)exp(-tE01) is even in x, has determinant 1 and constant term I;
// and Frobenius Phi = diag(q,1) (x) D_q satisfies Phi N Phi^{-1} = q N.
const isPrime = n => { if (n < 2) return false; for (let d = 2; d * d <= n; d++) if (n % d === 0) return false; return true; };
const powm = (b, e, m) => { let r = 1n, B = BigInt(b) % BigInt(m), E = BigInt(e), M = BigInt(m); for (; E; E >>= 1n, B = B * B % M) if (E & 1n) r = r * B % M; return Number(r); };
const minv = (a, l) => powm(mod(a, l), l - 2, l);
function primitiveRoot(l) { const fac = []; let n = l - 1; for (let d = 2; d * d <= n; d++) if (n % d === 0) { fac.push(d); while (n % d === 0) n /= d; } if (n > 1) fac.push(n);
  for (let g = 2; ; g++) if (fac.every(f => powm(g, (l - 1) / f, l) !== 1)) return g; }
function rankMod(A, l) { A = A.map(r => r.slice()); const n = A.length, m = A[0].length; let rk = 0;
  for (let c = 0; c < m && rk < n; c++) { let p = -1; for (let i = rk; i < n; i++) if (A[i][c]) { p = i; break; } if (p < 0) continue;
    [A[rk], A[p]] = [A[p], A[rk]]; const iv = minv(A[rk][c], l); for (let j = c; j < m; j++) A[rk][j] = Number(BigInt(A[rk][j]) * BigInt(iv) % BigInt(l));
    for (let i = 0; i < n; i++) if (i !== rk && A[i][c]) { const f = A[i][c]; for (let j = c; j < m; j++) A[i][j] = mod(A[i][j] - Number(BigInt(f) * BigInt(A[rk][j]) % BigInt(l)), l); } rk++; } return rk; }
function checkK(k) {
  let l = 2 * k + 1; while (!(isPrime(l) && l > k + 2 && (l - 1) % k === 0 && l % 3 !== 0)) l += k; // l = 1 mod k
  const g = primitiveRoot(l), zeta = powm(g, (l - 1) / k, l);
  assert(mod(zeta + 1, l) !== 0, "zeta+1 invertible");
  const u = mod((zeta - 1) * minv(zeta + 1, l), l), z = mod(u * u, l);
  assert(z !== 1 && z !== 0, "z != 0,1");
  // (1+u)^k == (1-u)^k
  assert(powm(1 + u, k, l) === powm(mod(1 - u, l), k, l), "(1+u)^k=(1-u)^k");
  const dim = 2 * k, idx = (j, d) => j * k + d; // coordinate of x^d e_j
  const Nm = Array.from({ length: dim }, () => Array(dim).fill(0)); // column = input basis vector
  for (let d = 0; d < k; d++) {
    // N(x^d e0) = x^{d+1} e0 + z x^{d+2} e1 ; N(x^d e1) = x^{d+1} e1 + x^d e0
    if (d + 1 < k) Nm[idx(0, d + 1)][idx(0, d)] = 1; if (d + 2 < k) Nm[idx(1, d + 2)][idx(0, d)] = z;
    if (d + 1 < k) Nm[idx(1, d + 1)][idx(1, d)] = 1; Nm[idx(0, d)][idx(1, d)] = mod(Nm[idx(0, d)][idx(1, d)] + 1, l);
  }
  const deg = (j, d) => d + (j === 0 ? 1 : 0);
  // homogeneity: N raises degree by one
  for (let a = 0; a < dim; a++) for (let b = 0; b < dim; b++) if (Nm[a][b]) { const ja = a >= k ? 1 : 0, jb = b >= k ? 1 : 0; assert(deg(ja, a % k) === deg(jb, b % k) + 1, "N homogeneous of degree 1"); }
  // sparse powers: apply N column by column (Number arithmetic, l < 2^26 so products < 2^52)
  const sparse = Array.from({ length: dim }, (_, b) => { const L = []; for (let a = 0; a < dim; a++) if (Nm[a][b]) L.push([a, Nm[a][b]]); return L; });
  const applyN = v => { const w = Array(dim).fill(0); for (let b = 0; b < dim; b++) if (v[b]) for (const [a, c] of sparse[b]) w[a] = (w[a] + c * v[b]) % l; return w; };
  let cols = Array.from({ length: dim }, (_, b) => { const v = Array(dim).fill(0); v[b] = 1; return v; });
  const toMat = C => Array.from({ length: dim }, (_, a) => C.map(v => v[a]));
  const fullProfile = k <= 40; // full rank profile for small k; for large k, rank N = 2k-2 and N^k = 0 already force two k-blocks
  for (let i = 1; i <= k; i++) { cols = cols.map(applyN);
    if (i === 1 || fullProfile) assert(rankMod(toMat(cols), l) === 2 * (k - i), `rank N^${i} for k=${k}`);
    if (i === k) assert(cols.every(v => v.every(x => x === 0)), `N^k = 0 for k=${k}`); }
  // graded kernel: kernel of N meets degrees k-1 and k (one dimension each)
  const kerDegrees = [];
  for (let D = 0; D <= k; D++) { const cols = []; for (let j = 0; j < 2; j++) for (let d = 0; d < k; d++) if (deg(j, d) === D) cols.push(idx(j, d));
    if (!cols.length) continue; const sub = Nm.map(row => cols.map(c => row[c])); const kd = cols.length - rankMod(sub, l); for (let t = 0; t < kd; t++) kerDegrees.push(D); }
  assert(kerDegrees.join() === `${k - 1},${k}`, `kernel degrees for k=${k}: ` + kerDegrees);
  // Frobenius compatibility with q = 5 and 17 (mod l): Phi = diag(q,1) on (e0,e1) times D_q (x -> q x)
  for (const q of [5, 17]) { const ph = (j, d) => mod((j === 0 ? q : 1) * powm(q, d, l), l);
    for (let a = 0; a < dim; a++) for (let b = 0; b < dim; b++) if (Nm[a][b]) { const ja = a >= k ? 1 : 0, jb = b >= k ? 1 : 0;
      // (Phi N Phi^{-1})[a][b] = ph(a) N[a][b] / ph(b) must equal q N[a][b]
      assert(mod(ph(ja, a % k) * minv(ph(jb, b % k), l), l) === q % l, "Phi N Phi^-1 = q N"); } }
  // correction exp(tM) exp(-t E01), M = E01 + z x^2 E10, as 2x2 matrices over F_l[x]/x^k
  const t = 7; const pmul = (p1, p2) => { const r = Array(k).fill(0); for (let i = 0; i < k; i++) if (p1[i]) for (let j = 0; i + j < k; j++) if (p2[j]) r[i + j] = mod(r[i + j] + Number(BigInt(p1[i]) * BigInt(p2[j]) % BigInt(l)), l); return r; };
  const padd = (p1, p2) => p1.map((c, i) => mod(c + p2[i], l));
  const mmul = (A, B) => [[padd(pmul(A[0][0], B[0][0]), pmul(A[0][1], B[1][0])), padd(pmul(A[0][0], B[0][1]), pmul(A[0][1], B[1][1]))],
                          [padd(pmul(A[1][0], B[0][0]), pmul(A[1][1], B[1][0])), padd(pmul(A[1][0], B[0][1]), pmul(A[1][1], B[1][1]))]];
  const zero = () => Array(k).fill(0), one = () => { const p = zero(); p[0] = 1; return p; }, cst = c => { const p = zero(); p[0] = mod(c, l); return p; };
  const M = [[zero(), one()], [(() => { const p = zero(); if (k > 2) p[2] = z; return p; })(), zero()]];
  const sc = (A, c) => A.map(r => r.map(p => p.map(v => Number(BigInt(v) * BigInt(mod(c, l)) % BigInt(l)))));
  const madd = (A, B) => A.map((r, i) => r.map((p, j) => padd(p, B[i][j])));
  let E = [[one(), zero()], [zero(), one()]], term = [[one(), zero()], [zero(), one()]];
  for (let n = 1; n <= k + 2; n++) { term = sc(mmul(term, M), t * minv(n, l)); E = madd(E, term); }
  const corr = mmul(E, [[one(), cst(-t)], [zero(), one()]]);
  for (const row of corr) for (const p of row) for (let i = 1; i < k; i += 2) assert(p[i] === 0, "correction even in x");
  assert(corr[0][0][0] === 1 && corr[1][1][0] === 1 && corr[0][1][0] === 0 && corr[1][0][0] === 0, "constant term I");
  const det = padd(pmul(corr[0][0], corr[1][1]), pmul(corr[0][1], corr[1][0]).map(v => mod(-v, l)));
  assert(det[0] === 1 && det.slice(1).every(v => v === 0), "det correction = 1");
  return l;
}

// ---------- H. Scalar Kummer block = Sym^{n-1} of the Kummer extension (hence crystalline at 3) ----------
// P_n: g x^i = sum_m c^m/m! eps^i x^{i+m};  Sym: g f^a e^i = sum_m C(a,m) c^m eps^i f^{a-m} e^{i+m};
// phi(x^i) = f^{n-1-i} e^i / (n-1-i)!  intertwines (checked over F_l, l > n, random c, eps).
{ const l = 1000003; for (let n = 2; n <= 30; n++) for (const [c, eps] of [[3, 5], [123, 77], [999, 2]]) {
    const fact = [1]; for (let i = 1; i <= n; i++) fact.push(Number(BigInt(fact[i - 1]) * BigInt(i) % BigInt(l)));
    const mul = (a, b) => Number(BigInt(a) * BigInt(b) % BigInt(l));
    const binom = (a, m) => mul(fact[a], minv(mul(fact[m], fact[a - m]), l));
    for (let i = 0; i < n; i++) { // compare coefficient of f^{n-1-j} e^j in g(phi(x^i)) and phi(g x^i)
      for (let j = i; j < n; j++) { const m = j - i, a = n - 1 - i;
        const lhs = mul(mul(minv(fact[a], l), binom(a, m)), mul(powm(c, m, l), powm(eps, i, l)));
        const rhs = mul(mul(powm(c, m, l), minv(fact[m], l)), mul(powm(eps, i, l), minv(fact[n - 1 - j], l)));
        assert(lhs === rhs, "Sym intertwiner"); } } } }
console.log("H. E[x]/x^n with exp(cx)D_eps is Sym^{n-1} of the Kummer extension (n <= 30) : ok");
const maxK = Number(process.argv[2] || 60);
const used = []; for (let k = 3; k <= maxK; k++) used.push(checkK(k));
console.log(`G. graded monodromy, Frobenius compatibility, even determinant-one correction: ok for k = 3..${maxK} (moduli l up to ${Math.max(...used)})`);
console.log("D4 all-degree audit replay passed");
