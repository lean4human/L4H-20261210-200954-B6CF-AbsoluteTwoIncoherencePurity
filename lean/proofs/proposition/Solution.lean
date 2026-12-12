-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Measurement.AbsoluteTwoIncoherencePurityRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  change D5.S3.Quantum.Measurement.AbsoluteTwoIncoherencePurityRefutation.claim at h
  -- The fixed result instantiates h at n = 5 with its private density-matrix
  -- witness. Its absolute 2-incoherence and purity greater than 1/4 contradict h.
  exact D5.S3.Quantum.Measurement.AbsoluteTwoIncoherencePurityRefutation.result h
