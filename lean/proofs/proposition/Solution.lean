-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurement.BiasedTrineJointMeasurabilityThreshold

open D5.S3.Combinatorics.IsingUniquenessSets (sgn)
open D5.S3.Quantum.Measurement.FourQubitParentConstruction (scalarB B_formula)
open D5.S3.Quantum.Measurement.BiasedTrineJointMeasurabilityThreshold
  (trineDir trineEffect TriplewiseJointlyMeasurable trineThreshold result)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro b η hbLower hbUpper hηLower hηUpper hPhysical
  have effects : BiasedTrine.effect b η = trineEffect b η := by
    funext k x
    simp only [BiasedTrine.effect, trineEffect, BiasedTrine.sign, sgn,
      BiasedTrine.direction, trineDir, BiasedTrine.scalarPauli, scalarB, B_formula]
  rw [effects]
  change TriplewiseJointlyMeasurable b η ↔ η ≤ trineThreshold b
  exact result b η hbLower hbUpper hηLower hηUpper hPhysical
