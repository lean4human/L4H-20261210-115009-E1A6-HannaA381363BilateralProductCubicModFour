import Mathlib

open scoped BigOperators

noncomputable def HannaA381363.embed : PowerSeries ℤ →+* LaurentSeries ℚ :=
  (HahnSeries.ofPowerSeries ℤ ℚ).comp (PowerSeries.map (Int.castRingHom ℚ))

noncomputable def HannaA381363.laurentTerm (A : PowerSeries ℤ) (j : ℤ) :
    LaurentSeries ℚ :=
  let x := HannaA381363.embed PowerSeries.X
  let B := HannaA381363.embed A
  x ^ j * B ^ j * (B ^ j + x) ^ ((3 : ℤ) * j - 1) *
    (x ^ j + B) ^ ((3 : ℤ) * j - 1)

def HannaA381363.IsGeneratingSeries (A : PowerSeries ℤ) : Prop :=
  PowerSeries.constantCoeff A = 1 ∧
    ∀ N K : ℕ, N ≤ K →
      (∑ j ∈ Finset.Icc (-(K : ℤ)) K,
        (HannaA381363.laurentTerm A j).coeff (N : ℤ)) =
      if N = 0 then (1 / 2 : ℚ) else 0

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ, HannaA381363.IsGeneratingSeries A →
    ∀ n : ℕ, 0 < n → PowerSeries.coeff n A % 4 = 2
