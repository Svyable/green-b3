from fractions import Fraction
# positive: nonnegative energies, low subset of all
E = [Fraction(1,2), Fraction(3,4), Fraction(2), Fraction(0)]
low = {0, 2}
if not sum(E[i] for i in low) <= sum(E): raise SystemExit("positive failed")
if sum(E) != sum(E[i] for i in low) + sum(E[i] for i in range(4) if i not in low):
    raise SystemExit("split failed")
# falsifier: a negative term breaks low<=total (nonnegativity load-bearing)
E2 = [Fraction(5), Fraction(-10)]
if sum([E2[0]]) <= sum(E2): raise SystemExit("falsifier failed: negative term must break it")
# boundary: all-zero energy gives equality, not strict
E3 = [Fraction(0)] * 3
if sum(E3[:1]) != sum(E3): raise SystemExit("boundary failed")
# error factor: each <= eps/3, equality at boundary
eps = Fraction(3, 10)
if not (eps/3 + eps/3 + eps/3 == eps): raise SystemExit("error boundary failed")
if eps/3 + eps/3 + (eps/3 + Fraction(1,1000)) <= eps: raise SystemExit("error falsifier failed")
print("assembly check PASS split/low<=total/falsifier/boundary")
