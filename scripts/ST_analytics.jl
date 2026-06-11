using DrWatson
@quickactivate "QubitVisibility"
using FermionicHilbertSpaces
using SymPy

@fermions f
H = hilbert_space(f, [(j, σ) for j in 1:2 for σ in (:↑, :↓)], NumberConservation(2))
v = Kets(H)
T, S = 1/sqrt(Sym(2)) * [(f[1, :↑]'f[2, :↓]' + s * f[1, :↓]'f[2, :↑]') * v("0") for s in (1, -1)]
Z = representation(S * S' - T * T', H, :dense)
X = representation(S * T' + T * S', H, :dense)
Y = representation(im * (S * T' - T * S'), H, :dense)
H1, H2 = [subregion([f[j, :↑], f[j, :↓]], H) for j in 1:2]
partial_trace(Z, H => H1) == partial_trace(Z, H => H2) == zeros(4, 4)
partial_trace(Y, H => H1) == partial_trace(Y, H => H2) == zeros(4, 4)
X1, X2 = [partial_trace(X, H => Hj) for Hj in (H1, H2)]
X1 + X2 == zeros(4, 4)
