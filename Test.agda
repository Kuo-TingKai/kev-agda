-- Natural numbers, addition, and proof 1 + 1 ≡ 2
module Test where

open import Base

-- Addition
_+_ : ℕ → ℕ → ℕ
zero  + n = n
(suc m) + n = suc (m + n)

-- Proof: 1 + 1 = 2
_ : (suc zero) + (suc zero) ≡ suc (suc zero)
_ = refl
