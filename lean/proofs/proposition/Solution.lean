-- trureturing-ref: 535a61d9363636db5c5fc9d172ae6101e76f057a
import Target
import D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity

open D5.S1.Deficit.AlmostAdditivity (primeRadical)
open D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity
  (count radicalComponentSet radicalComponentCount)

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, zelinskyRadicalComponentCount,
    zelinskyRadicalComponentSet, zelinskyRadical, radicalComponentCount,
    radicalComponentSet, count, primeRadical] using
    D5.S3.Arith.Abundancy.ZelinskyRadicalComponentDensity.result 2 (by norm_num)
