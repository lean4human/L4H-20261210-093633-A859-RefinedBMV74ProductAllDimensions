import Mathlib

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/- The word definitions are adapted from TrureTuring (Apache-2.0),
   D5/S3/Quantum/Analysis/RefinedBMVWords.lean at
   1161e97e2525bf5f234321685d4420c8c52f30a4. -/

/-- List every ordered word with the given counts, using true for A and false for B. -/
def hagele74ProductWords : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hagele74ProductWords 0 b).map (false :: ·)
  | a + 1, 0 => (hagele74ProductWords a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (hagele74ProductWords a (b + 1)).map (true :: ·) ++
      (hagele74ProductWords (a + 1) b).map (false :: ·)

/-- Multiply the matrices in word order, starting with the empty product. -/
noncomputable def hagele74ProductEvalWord {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hagele74ProductEvalWord A B w
  | false :: w => B * hagele74ProductEvalWord A B w

/-- Hägele's product lower bound at (7,4), multiplied by the number of words. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (A B : Matrix (Fin d) (Fin d) ℂ), A.PosSemidef → B.PosSemidef →
    330 * (Matrix.trace (((A ^ (7 / 4 : ℝ)) * B) ^ (4 : ℕ))).re ≤
      ((hagele74ProductWords 7 4).map
        (fun w => (Matrix.trace (hagele74ProductEvalWord A B w)).re)).sum
