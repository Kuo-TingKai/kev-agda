-- Proofs about natural number addition: associativity and commutativity.
-- Uses induction and equality reasoning (cong, sym, trans).
module EqualityProofs where

open import Base
open import Test using (_+_)

-- Congruence: if x ≡ y then f x ≡ f y
cong : ∀ {A B : Set} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
cong f refl = refl

sym : ∀ {A : Set} {x y : A} → x ≡ y → y ≡ x
sym refl = refl

trans : ∀ {A : Set} {x y z : A} → x ≡ y → y ≡ z → x ≡ z
trans refl refl = refl

-- Right identity: a + 0 ≡ a
+-identityʳ : ∀ a → a + zero ≡ a
+-identityʳ zero    = refl
+-identityʳ (suc a) = cong suc (+-identityʳ a)

-- a + suc b ≡ suc (a + b)
+-suc : ∀ a b → a + suc b ≡ suc (a + b)
+-suc zero    b = refl
+-suc (suc a) b = cong suc (+-suc a b)

-- Associativity: (a + b) + c ≡ a + (b + c)
+-assoc : ∀ a b c → (a + b) + c ≡ a + (b + c)
+-assoc zero    b c = refl
+-assoc (suc a) b c = cong suc (+-assoc a b c)

-- Commutativity: a + b ≡ b + a
+-comm : ∀ a b → a + b ≡ b + a
+-comm zero    b = sym (+-identityʳ b)
+-comm (suc a) b = trans (cong suc (+-comm a b)) (sym (+-suc b a))
