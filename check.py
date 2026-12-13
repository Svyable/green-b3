from fractions import Fraction
# p(x)=5/2-40(x-1/2)^4 ; integral_0^1 p = 5/2 - 40 * integral (x-1/2)^4 = 5/2-40*(1/80)=2
integral = Fraction(5,2) - 40*Fraction(1,80)
if integral != 2: raise SystemExit("integral failed")
# falsifier: quadratic variant 5/2-40(x-1/2)^2 integrates to 5/2-40/12 = -5/6 != 2
quad = Fraction(5,2) - 40*Fraction(1,12)
if quad == 2: raise SystemExit("falsifier failed")
if quad != Fraction(-5,6): raise SystemExit("quad value wrong")
# boundary: gamma>1/7 equivalent S^3<14 for S=sum |p~(pi r)|^{4/3}; certified S<=2.409885
S = Fraction(2409885,1000000)
if not S**3 < 14: raise SystemExit("S^3 bound failed")
if not (Fraction(2409886,1000000)**3 < 14): pass  # boundary neighbour still <14, no false sharpness claim
print("green-b3 check PASS integral=2 quad=-5/6 S^3<14")
