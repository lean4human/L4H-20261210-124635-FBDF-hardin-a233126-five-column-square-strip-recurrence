import Mathlib

/-- A cell of colour d strictly precedes (i,j) in row-major order. -/
def HardinA233126.prior {n : ℕ} (f : Fin n → Fin 5 → Fin 6)
    (i : Fin n) (j : Fin 5) (d : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ f r k = d

/-- The two flags record whether colours 1 and 2 have already occurred.
    For a whole array both flags are false. -/
def HardinA233126.normal {n : ℕ} (s : Bool × Bool)
    (f : Fin n → Fin 5 → Fin 6) : Prop :=
  ∀ i j, ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4) →
    s.1 = true ∨ HardinA233126.prior f i j 1) ∧
    (f i j = 3 → s.2 = true ∨ HardinA233126.prior f i j 2)

def HardinA233126.rowLegal (c : Fin 5 → Fin 6) : Prop :=
  ∀ j : Fin 4, c j.castSucc ≠ c j.succ ∧
    (c j.castSucc).val + (c j.succ).val ≠ 5

def HardinA233126.bonds (c d : Fin 5 → Fin 6) : Prop :=
  ∀ j : Fin 5, c j ≠ d j ∧ (c j).val + (d j).val ≠ 5

/-- The normalized arrays counted by OEIS A233126. -/
def HardinA233126.Legal {n : ℕ} (A : Fin n × Fin 5 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
    (∀ i, HardinA233126.rowLegal (fun j => A (i, j))) ∧
    (∀ (i : Fin n) (h : i.val + 1 < n),
      HardinA233126.bonds (fun j => A (i, j))
        (fun j => A (⟨i.val + 1, h⟩, j))) ∧
    HardinA233126.normal (false, false) (fun i j => A (i, j))

noncomputable def HardinA233126.a (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin n × Fin 5 → Fin 6 =>
    HardinA233126.Legal A)).card

/-- Hardin's empirical recurrence, for all heights at least seven. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (HardinA233126.a (n + 7) : ℤ) =
      544 * HardinA233126.a (n + 6) - 82944 * HardinA233126.a (n + 5) +
      5144576 * HardinA233126.a (n + 4) - 146800640 * HardinA233126.a (n + 3) +
      1879048192 * HardinA233126.a (n + 2) - 8589934592 * HardinA233126.a (n + 1)
