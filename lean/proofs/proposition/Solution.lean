-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.Decoherence.EntanglementBufferAvailabilityLowerBound

open D5.S3.AnalyticClosure
open D5.S3.Quantum.Decoherence

private theorem entanglementBufferWeight_eq (pg : ℝ) (n k : ℕ) :
    entanglementBufferWeight pg n k = BinomialLocalGaussian.binomialMass pg n k := by
  unfold entanglementBufferWeight BinomialLocalGaussian.binomialMass <;> ring

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, entanglementBufferAdmissible,
    entanglementBufferAvailability, entanglementBufferWeight_eq,
    EntanglementBufferAvailabilityLowerBound.claim,
    EntanglementBufferAvailabilityLowerBound.admissible,
    EntanglementBufferAvailabilityLowerBound.availability] using
    EntanglementBufferAvailabilityLowerBound.result
