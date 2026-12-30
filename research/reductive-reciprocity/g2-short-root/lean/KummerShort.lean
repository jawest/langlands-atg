import KummerRanks

/-!
# Short factor alone

Use the same trace-free and tensor bases as KummerRanks. Subtracting the
long-factor action N 0 sets the second nilpotent to zero. The first is bE.
-/

noncomputable section
namespace ReductiveReciprocity.G2Kummer

variable {K : Type*} [Field K]

def shortN (b : K) : Module.End K (V K) := N b - N (0 : K)

theorem short_action (b x y z p q r s : K) :
    shortN b (x,y,z,p,q,r,s) = (-2*b*y,b*z,0,b*r,b*s,0,0) := by
  rw [shortN, LinearMap.sub_apply, action, action]
  ext <;> simp

theorem short_adjoint (b : K) (v : V K) :
    trZero (shortN b v) = mm (0,b,0,0) (trZero v) - mm (trZero v) (0,b,0,0) := by
  rw [← adjoint_block b v]
  rcases v with ⟨x,y,z,p,q,r,s⟩
  rw [short_action, action]
  rfl

theorem short_tensor (b : K) (u v : K × K) :
    shortN b (pureVec u v) = pureVec (plane b u) v := by
  rw [shortN, LinearMap.sub_apply, tensor_block, tensor_block]
  simp [plane, pureVec]

theorem short_square (b x y z p q r s : K) :
    (shortN b ^ 2) (x,y,z,p,q,r,s) = (-2*b^2*z,0,0,0,0,0,0) := by
  rw [pow_two, Module.End.mul_apply, short_action, short_action]
  ext <;> ring

theorem short_cube (b : K) : shortN b ^ 3 = 0 := by
  apply LinearMap.ext
  rintro ⟨x,y,z,p,q,r,s⟩
  rw [pow_succ', Module.End.mul_apply, short_square, short_action]
  simp

variable [NeZero (2 : K)]

theorem short_rank {b : K} (hb : b ≠ 0) : rk (shortN b) = 4 := by
  let g : K × K × K × K →ₗ[K] V K :=
    { toFun := fun u => (u.1,u.2.1,0,u.2.2.1,u.2.2.2,0,0)
      map_add' := by intros; simp
      map_smul' := by intros; simp }
  have hn : -2*b ≠ 0 := mul_ne_zero (neg_ne_zero.mpr two_ne_zero) hb
  rw [rank_by_image (shortN b) g]
  · simp [Module.finrank_prod]
  · exact fun _ _ h => congrArg (fun v : V K => (v.1,v.2.1,v.2.2.2.1,v.2.2.2.2.1)) h
  · rintro ⟨x,y,z,p,q,r,s⟩
    exact ⟨(-2*b*y,b*z,b*r,b*s),(short_action b x y z p q r s).symm⟩
  · rintro ⟨x,y,p,q⟩
    exact ⟨(0,x/(-2*b),y/b,0,0,p/b,q/b),by
      rw [short_action,mul_div_cancel₀ _ hn,mul_div_cancel₀ _ hb,
          mul_div_cancel₀ _ hb,mul_div_cancel₀ _ hb]
      rfl⟩

theorem short_rank_square {b : K} (hb : b ≠ 0) : rk (shortN b ^ 2) = 1 := by
  let g : K →ₗ[K] V K :=
    { toFun := fun t => (t,0,0,0,0,0,0)
      map_add' := by intros; simp
      map_smul' := by intros; simp }
  have hn : -2*b^2 ≠ 0 := mul_ne_zero (neg_ne_zero.mpr two_ne_zero) (pow_ne_zero 2 hb)
  rw [rank_by_image (shortN b ^ 2) g, Module.finrank_self]
  · exact fun _ _ h => congrArg Prod.fst h
  · rintro ⟨x,y,z,p,q,r,s⟩
    exact ⟨-2*b^2*z,(short_square b x y z p q r s).symm⟩
  · intro x
    exact ⟨(0,0,x/(-2*b^2),0,0,0,0),by
      rw [short_square,mul_div_cancel₀ _ hn]
      rfl⟩

def shortProfile (b : K) : ℕ × ℕ × ℕ × ℕ :=
  (Module.finrank K (V K), rk (shortN b), rk (shortN b ^ 2), rk (shortN b ^ 3))

theorem profile_short {b : K} (hb : b ≠ 0) : shortProfile b = (7,4,1,0) := by
  rw [shortProfile, short_rank hb, short_rank_square hb, short_cube]
  simp [rk, V, Module.finrank_prod]

/-- Counts of blocks of sizes 1, 2, 3 respectively. -/
theorem blocks_short {b : K} (hb : b ≠ 0) (i j k : ℕ) :
    shortProfile b = blockProfile i j k ↔ i = 0 ∧ j = 2 ∧ k = 1 := by
  rw [profile_short hb]
  simp only [blockProfile, Prod.mk.injEq]
  constructor
  · rintro ⟨h₀,h₁,h₂,_⟩
    omega
  · rintro ⟨rfl,rfl,rfl⟩
    exact ⟨rfl,rfl,rfl,trivial⟩

end ReductiveReciprocity.G2Kummer
