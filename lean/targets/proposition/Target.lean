import Mathlib

private abbrev Hardin233154Row (k : ℕ) := Fin k → Fin 3

/-- Consecutive entries in a row have natural-number sum different from two. -/
private def hardin233154RowLegal {k : ℕ} (r : Hardin233154Row k) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r j).val + (r ⟨j.val + 1, h⟩).val ≠ 2

/-- The upper-right and lower-left entries have natural-number sum different from two. -/
private def hardin233154Compatible {k : ℕ} (r s : Hardin233154Row k) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r ⟨j.val + 1, h⟩).val + (s j).val ≠ 2

private instance hardin233154DecidableRowLegal {k : ℕ} (r : Hardin233154Row k) :
    Decidable (hardin233154RowLegal r) :=
  inferInstanceAs (Decidable (∀ _ _, _))

private instance hardin233154DecidableCompatible {k : ℕ} (r s : Hardin233154Row k) :
    Decidable (hardin233154Compatible r s) :=
  inferInstanceAs (Decidable (∀ _ _, _))

private def hardin233154Legal {k n : ℕ} (f : Fin n × Fin k → Fin 3) : Prop :=
  (∀ i, hardin233154RowLegal (fun j => f (i, j))) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n),
    hardin233154Compatible (fun j => f (i, j)) (fun j => f (⟨i.val + 1, h⟩, j)))

private instance hardin233154DecidableLegal {k n : ℕ} (f : Fin n × Fin k → Fin 3) :
    Decidable (hardin233154Legal f) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- The number of labelled arrays of height n and width seven satisfying both bond rules. -/
def hardin233154Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun f : Fin n × Fin 7 → Fin 3 => hardin233154Legal f)).card

/-- Lean uses n + 5 for the leading OEIS index. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (hardin233154Count (n + 5) : ℤ) =
    42 * (hardin233154Count (n + 4) : ℤ) - 351 * (hardin233154Count (n + 3) : ℤ) +
      972 * (hardin233154Count (n + 2) : ℤ) - 810 * (hardin233154Count (n + 1) : ℤ)
