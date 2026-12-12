-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.BilateralProductModFour

open D5.S1.Recurrence.Bilateral.BilateralProductModFour in
theorem wishpool_solution : wishpool_target_prop := by
  intro A hA n hn
  obtain ⟨h0, hEq⟩ := hA
  have hTerm (j : ℤ) : laurentTerm 3 A j = HannaA381363.laurentTerm A j := by
    have hThree : ((3 : ℕ) : ℤ) = (3 : ℤ) := rfl
    simp only [laurentTerm, HannaA381363.laurentTerm, hThree,
      embed, HannaA381363.embed] <;> rfl
  have hUnique : A = generatingSeries 3 := by
    apply generating_unique 3 (by decide) A h0
    intro N K hNK
    simp only [hTerm]
    exact hEq N K hNK
  rw [hUnique, generatingSeries, PowerSeries.coeff_mk]
  exact hanna_conjecture_a381363 n hn
