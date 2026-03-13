-- Dependent types: length-indexed vectors (Vec) and bounded indices (Fin).
-- Safe total lookup: no Maybe, no runtime bounds check.
module VecExample where

open import Base

-- Vec A n = list of elements of A with length n
data Vec (A : Set) : ℕ → Set where
  []  : Vec A zero
  _∷_ : ∀ {n} (x : A) (xs : Vec A n) → Vec A (suc n)

-- Fin n = type with exactly n inhabitants: 0, 1, ..., n-1 (as zero, suc zero, ...)
data Fin : ℕ → Set where
  zero : ∀ {n} → Fin (suc n)
  suc  : ∀ {n} → Fin n → Fin (suc n)

-- Total safe lookup: type guarantees index is in range
lookup : ∀ {A : Set} {n : ℕ} → Vec A n → Fin n → A
lookup (x ∷ _)  zero    = x
lookup (_ ∷ xs) (suc i) = lookup xs i
