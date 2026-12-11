-- trureturing-ref: 2882afff00aba75d4fbf75339d3ca237942c4588
import Mathlib
import Target
import D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity

/-!
trureturing proves `result` in `D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity` at the pinned
commit: for every `lam > 0` the counting ratio of `radicalComponentSet lam` tends to `1 - log 2`.
At `lam = 2` its set is the topic's set, since the upstream `primeRadical` (from
`D5.S1.Deficit.AlmostAdditivity`) is the topic's `zelinskyRadical`. The two counts filter the same
interval by the same set, so they agree once the decidability arguments are identified with `congr!`.
-/

theorem ZelinskyBridge.radical_eq (n : ℕ) :
    zelinskyRadical n = D5.S1.Deficit.AlmostAdditivity.primeRadical n := rfl

theorem ZelinskyBridge.set_eq :
    zelinskyRadicalComponentSet =
      D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity.radicalComponentSet 2 := by
  first
  | rfl
  | (ext n
     simp only [zelinskyRadicalComponentSet,
       D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity.radicalComponentSet,
       Set.mem_setOf_eq, ZelinskyBridge.radical_eq])

theorem ZelinskyBridge.count_eq (X : ℕ) :
    zelinskyRadicalComponentCount X =
      D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity.radicalComponentCount 2 X := by
  unfold zelinskyRadicalComponentCount
    D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity.radicalComponentCount
    D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity.count
  rw [ZelinskyBridge.set_eq]
  try congr!

theorem wishpool_solution : wishpool_target_prop := by
  have h := D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity.result 2 (by norm_num)
  unfold wishpool_target_prop
  simp only [ZelinskyBridge.count_eq]
  exact h
