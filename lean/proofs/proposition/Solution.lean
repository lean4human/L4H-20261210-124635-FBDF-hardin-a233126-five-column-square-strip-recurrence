-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233126SquareStrip

private theorem hardinA233126_count_eq (n : ℕ) :
    HardinA233126.a n = D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233126SquareStrip.a n := by
  classical
  unfold HardinA233126.a D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233126SquareStrip.a
  apply congrArg Finset.card
  apply Finset.ext
  intro A
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  simpa only [hardinA233126_count_eq] using
    D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233126SquareStrip.result n
