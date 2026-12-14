import Mathlib

open scoped BigOperators

def heTubbenhauerInvariant {k M W : Type*} [Field k] [AddCommGroup W] [Module k W]
    (action : M → Module.End k W) (U : Submodule k W) : Prop :=
  ∀ m, U ≤ U.comap (action m)

def heTubbenhauerIndecomposable {k M W : Type*} [Field k] [AddCommGroup W] [Module k W]
    (action : M → Module.End k W) (U : Submodule k W) : Prop :=
  U ≠ ⊥ ∧ heTubbenhauerInvariant action U ∧
    ∀ A B : Submodule k W,
      heTubbenhauerInvariant action A → heTubbenhauerInvariant action B →
        Disjoint A B → A ⊔ B = U → A = ⊥ ∨ B = ⊥

/-- An internal decomposition indexed by `Fin b` counts isomorphic summands with multiplicity. -/
def heTubbenhauerSummandCount {k M W : Type*} [Field k] [AddCommGroup W] [Module k W]
    (action : M → Module.End k W) (b : ℕ) : Prop :=
  ∃ U : Fin b → Submodule k W,
    DirectSum.IsInternal U ∧ ∀ i, heTubbenhauerIndecomposable action (U i)

def heTubbenhauerTensorAction {k M V : Type*} [Field k] [Monoid M]
    [AddCommGroup V] [Module k V] (ρ : Representation k M V) (n : ℕ) :
    M → Module.End k (TensorPower k n V) :=
  fun m => PiTensorProduct.map (fun _ : Fin n => ρ m)

def heTubbenhauerSimple {k M : Type*} [Field k] [Monoid M] {d : ℕ}
    (ρ : Representation k M (Fin d → k)) : Prop :=
  0 < d ∧ ∀ U : Submodule k (Fin d → k),
    heTubbenhauerInvariant ρ U → U = ⊥ ∨ U = ⊤

/-- A splitting field for the monoid algebra has only scalar endomorphisms on its simples. -/
def heTubbenhauerSplittingField (k M : Type*) [Field k] [Monoid M] : Prop :=
  ∀ (d : ℕ) (ρ : Representation k M (Fin d → k)),
    heTubbenhauerSimple ρ →
      ∀ f : Module.End k (Fin d → k),
        (∀ m, Commute f (ρ m)) → ∃ a : k, f = a • (1 : Module.End k (Fin d → k))

def heTubbenhauerEquivalent {k G : Type*} [Field k] [Group G] {d e : ℕ}
    (ρ : Representation k G (Fin d → k)) (σ : Representation k G (Fin e → k)) : Prop :=
  ∃ f : (Fin d → k) ≃ₗ[k] (Fin e → k), ∀ g x, f (ρ g x) = σ g (f x)

def heTubbenhauerPRegular {G : Type*} [Group G] (p : ℕ) (g : G) : Prop :=
  p = 0 ∨ ¬ p ∣ orderOf g

/-- Match powers of the two primitive roots to lift roots of unity to the complex numbers. -/
noncomputable def heTubbenhauerLift {k : Type*} [Field k]
    (e : ℕ) (ζ : AlgebraicClosure k) (η : ℂ) (eigenvalue0 : AlgebraicClosure k) : ℂ := by
  classical
  exact ∑ j : Fin e, if eigenvalue0 = ζ ^ j.val then η ^ j.val else 0

/-- At a p-regular element the eigenvalues are roots of unity. The roots multiset
of the mapped characteristic polynomial supplies their algebraic multiplicities. -/
noncomputable def heTubbenhauerBrauerCharacter {k G : Type*} [Field k] [Group G]
    {d : ℕ} (ρ : Representation k G (Fin d → k))
    (e : ℕ) (ζ : AlgebraicClosure k) (η : ℂ) (g : G) : ℂ := by
  classical
  let polynomial := (LinearMap.charpoly (ρ g)).map (algebraMap k (AlgebraicClosure k))
  exact (polynomial.roots.map (heTubbenhauerLift e ζ η)).sum

noncomputable def heTubbenhauerScalarTerm {k M V : Type*} [Field k] [Monoid M]
    [AddCommGroup V] [Module k V] (ρ : Representation k M V)
    (e : ℕ) (ζ : AlgebraicClosure k) (η : ℂ) (m : M) (n : ℕ) : ℂ := by
  classical
  exact if h : ∃ a : k, ρ m = a • (1 : Module.End k V) then
    (heTubbenhauerLift e ζ η (algebraMap k (AlgebraicClosure k) (Classical.choose h))) ^ n
  else 0

noncomputable def heTubbenhauerAsymptotic {k M V : Type*} [Field k] [Monoid M]
    [Fintype Mˣ] [AddCommGroup V] [Module k V] (ρ : Representation k M V)
    {r s : ℕ} (g : Fin r → Mˣ) {d : Fin s → ℕ}
    (simple : ∀ i, Representation k Mˣ (Fin (d i) → k))
    (e : ℕ) (ζ : AlgebraicClosure k) (η : ℂ) (n : ℕ) : ℂ :=
  ((∑ t : Fin r,
    (∑ i : Fin s, heTubbenhauerBrauerCharacter (simple i) e ζ η ((g t)⁻¹)) *
      heTubbenhauerScalarTerm ρ e ζ η (g t : M) n) *
    (Module.finrank k V : ℂ) ^ n) / (Fintype.card Mˣ : ℂ)

/-- He and Tubbenhauer, first version, Conjecture 1B.1(a). -/
def wishpool_target_prop : Prop :=
  ∀ (k M V : Type*) (p : ℕ) [Field k] [CharP k p] [Monoid M] [Finite M] [Fintype Mˣ]
    [AddCommGroup V] [Module k V] [FiniteDimensional k V] [Nontrivial V]
    (ρ : Representation k M V) (hsplit : heTubbenhauerSplittingField k M)
    (hidentity : ∀ m : M, ρ m = 1 → m = 1)
    (r s : ℕ) (g : Fin r → Mˣ) (d : Fin s → ℕ)
    (simple : ∀ i, Representation k Mˣ (Fin (d i) → k))
    (hregular : ∀ t, heTubbenhauerPRegular p (g t))
    (hclasses : ∀ x : Mˣ, heTubbenhauerPRegular p x →
      ∃! t : Fin r, ∃ y : Mˣ, y * g t * y⁻¹ = x)
    (hsimple : ∀ i, heTubbenhauerSimple (simple i))
    (hrows : ∀ (d' : ℕ) (σ : Representation k Mˣ (Fin d' → k)),
      heTubbenhauerSimple σ → ∃! i : Fin s, heTubbenhauerEquivalent (simple i) σ)
    (e : ℕ) (he : 0 < e) (heprime : p = 0 ∨ ¬ p ∣ e)
    (heorders : ∀ x : Mˣ, heTubbenhauerPRegular p x → orderOf x ∣ e)
    (ζ : AlgebraicClosure k) (η : ℂ) (hζ : IsPrimitiveRoot ζ e) (hη : IsPrimitiveRoot η e),
    let a := heTubbenhauerAsymptotic ρ g simple e ζ η
    (∃ b : ℕ → ℕ, ∀ n, heTubbenhauerSummandCount (heTubbenhauerTensorAction ρ n) (b n)) ∧
      (∀ᶠ n in Filter.atTop, a n ≠ 0) ∧
      ∀ b : ℕ → ℕ, (∀ n, heTubbenhauerSummandCount (heTubbenhauerTensorAction ρ n) (b n)) →
        Filter.Tendsto (fun n : ℕ => (b n : ℂ) / a n) Filter.atTop (nhds 1)
