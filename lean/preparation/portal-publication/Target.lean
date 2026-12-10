import Mathlib

open scoped BigOperators

/-- The phase root used in the steering substitution. -/
noncomputable def OrtheyAugusiakSteering.phaseRoot (d : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / d)

/-- The coefficient in Eq. (11) of the paper. -/
noncomputable def OrtheyAugusiakSteering.coeff
    (d : ℕ) (φ : Fin d → Fin d → ℝ) (n : ℕ) (y k : Fin d) : ℂ :=
  (1 / (d : ℂ)) * OrtheyAugusiakSteering.phaseRoot d ^ (k.val * n * (n - 1) / 2) *
    ∑ l : Fin d,
      Complex.exp (-Complex.I * ((∑ m ∈ Finset.range n,
        φ ⟨(l.val + m + 1) % d, Nat.mod_lt _ (Nat.zero_lt_of_lt l.isLt)⟩ y : ℝ) : ℂ)) *
        OrtheyAugusiakSteering.phaseRoot d ^ (k.val * n * l.val)

/-- Zero phase sums and orthonormal coefficient rows as in Eqs. (12) and (17). -/
def OrtheyAugusiakSteering.Admissible (d : ℕ) (φ : Fin d → Fin d → ℝ) : Prop :=
  (∀ y, ∑ j, φ j y = 0) ∧
    ∀ n, 1 ≤ n → n ≤ d - 1 → ∀ y y',
      ∑ k, star (OrtheyAugusiakSteering.coeff d φ n y' k) *
        OrtheyAugusiakSteering.coeff d φ n y k =
          if y = y' then 1 else 0

/-- Projective measurements encoded by their unitary Fourier observables. -/
def OrtheyAugusiakSteering.IsProjectiveFamily
    (d : ℕ) (B : Fin d → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ y, B y ∈ Matrix.unitaryGroup (Fin d) ℂ ∧ B y ^ d = 1

/-- Eq. (20) with the projective Fourier components from Eq. (27). -/
noncomputable def OrtheyAugusiakSteering.transformed
    (d : ℕ) (φ : Fin d → Fin d → ℝ)
    (B : Fin d → Matrix (Fin d) (Fin d) ℂ) (n : ℕ) (k : Fin d) :
    Matrix (Fin d) (Fin d) ℂ :=
  ∑ y, OrtheyAugusiakSteering.coeff d φ n y k • B y ^ n

/-- Appendix E, Conjecture 1, for observables on ℂ^d. -/
def wishpool_target_prop : Prop :=
  ∀ d, Nat.Prime d → ∀ φ, OrtheyAugusiakSteering.Admissible d φ →
    ∀ B, OrtheyAugusiakSteering.IsProjectiveFamily d B →
      ∀ k n, 1 ≤ n → n ≤ d - 1 →
        OrtheyAugusiakSteering.transformed d φ B n k =
          (OrtheyAugusiakSteering.transformed d φ B 1 k) ^ n
