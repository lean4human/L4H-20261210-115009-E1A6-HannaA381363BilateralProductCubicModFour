-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.BilateralProductModFour

open D5.S1.Recurrence.Bilateral.BilateralProductModFour in
theorem wishpool_solution : wishpool_target_prop := by
  intro A hA n hn
  obtain ⟨h0, hEq⟩ := hA
  have hUnique : A = generatingSeries 3 := by
    apply generating_unique 3 (by decide) A h0
    simpa only [HannaA381363.laurentTerm, HannaA381363.embed, laurentTerm, embed] using hEq
  rw [hUnique]
  simpa only [generatingSeries, PowerSeries.coeff_mk] using
    (hanna_conjecture_a381363 n hn)
