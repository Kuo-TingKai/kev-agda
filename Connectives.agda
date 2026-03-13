-- Propositional logic as types (Curry-Howard): conjunction, disjunction.
-- Implication is the function type →.
module Connectives where

-- Conjunction: A ∧ B is a pair (a , b)
data _∧_ (A B : Set) : Set where
  ⟨_,_⟩ : A → B → A ∧ B

-- Projections
proj₁ : ∀ {A B : Set} → A ∧ B → A
proj₁ ⟨ a , _ ⟩ = a

proj₂ : ∀ {A B : Set} → A ∧ B → B
proj₂ ⟨ _ , b ⟩ = b

-- Disjunction: A ∨ B is either left A or right B
data _∨_ (A B : Set) : Set where
  left  : A → A ∨ B
  right : B → A ∨ B

-- Example proof: A ∧ B → A (conjunction implies first component)
example∧→₁ : ∀ {A B : Set} → A ∧ B → A
example∧→₁ = proj₁

-- Example: A ∧ B → B
example∧→₂ : ∀ {A B : Set} → A ∧ B → B
example∧→₂ = proj₂
