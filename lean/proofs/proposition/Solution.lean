-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Analysis.RefinedBMV67

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

private theorem hagele74ProductWords_eq (a b : ℕ) :
    hagele74ProductWords a b = RefinedBMV.balancedWords a b := by
  induction a generalizing b with
  | zero =>
    induction b with
    | zero => simp only [hagele74ProductWords, RefinedBMV.balancedWords]
    | succ b ih => simp only [hagele74ProductWords, RefinedBMV.balancedWords, ih]
  | succ a ihA =>
    induction b with
    | zero => simp only [hagele74ProductWords, RefinedBMV.balancedWords, ihA]
    | succ b ihB => simp only [hagele74ProductWords, RefinedBMV.balancedWords, ihA, ihB]

private theorem hagele74ProductEvalWord_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ)
    (w : List Bool) : hagele74ProductEvalWord A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => rfl
  | cons letter w ih =>
    cases letter <;> simp only [hagele74ProductEvalWord, RefinedBMV.evalWord, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro d A B hA hB
  simp only [hagele74ProductWords_eq, hagele74ProductEvalWord_eq]
  exact RefinedBMV.product_bound74 A B hA hB.isHermitian
