-- Shared definitions: natural numbers and equality.
-- Other example modules import this.
module Base where

open import Agda.Builtin.Equality public

-- Natural numbers
data ℕ : Set where
  zero : ℕ
  suc  : ℕ → ℕ
