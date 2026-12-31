/-
Axiom audit: every named result of the core and of the conditional assembly.
Expected output for each: `[propext, Classical.choice, Quot.sound]` (or a
subset).  `check.sh` fails on `sorryAx` or on any other axiom.
-/
import InnerGLCore
import InnerGLInterface
import InnerGLTest.Regression

-- core: minimal-string division
#print axioms InnerGL.strMul_sub_prev
#print axioms InnerGL.strMul_injective
#print axioms InnerGL.quotient_unique
#print axioms InnerGL.admissible_shift
#print axioms InnerGL.quotient_shift
#print axioms InnerGL.admissible_iff_fq
#print axioms InnerGL.expand_injective
#print axioms InnerGL.admissible_iff_expand
#print axioms InnerGL.startsEquiv
#print axioms InnerGL.startsMultisetEquiv
#print axioms InnerGL.expand_single
-- core: centered decoder
#print axioms InnerGL.cblock_apply
#print axioms InnerGL.decomp_eq_dec
#print axioms InnerGL.decomp_unique
#print axioms InnerGL.accepts_iff
#print axioms InnerGL.rejects_iff
#print axioms InnerGL.decomp_decoded
#print axioms InnerGL.strMul_spaced
#print axioms InnerGL.decomp_strMul
#print axioms InnerGL.decomp_admissible
#print axioms InnerGL.decomp_quotient_eq
#print axioms InnerGL.discrete_quotient
#print axioms InnerGL.dec_shift
#print axioms InnerGL.decomp_shift
#print axioms InnerGL.accepts_shift
-- core: local lengths
#print axioms InnerGL.compatible_iff
#print axioms InnerGL.compatible_all_iff
#print axioms InnerGL.dvd_localLen_mul_dim
#print axioms InnerGL.compatible_everywhere_iff
#print axioms InnerGL.globalLen_minimal
#print axioms InnerGL.rank_integral
#print axioms InnerGL.real_char
#print axioms InnerGL.real_two
-- core: orbit families and multiset form
#print axioms InnerGL.famExpand_injective
#print axioms InnerGL.famAdmissible_iff
#print axioms InnerGL.famEquiv
#print axioms InnerGL.famAdmissible_reindex
#print axioms InnerGL.total_strMul
#print axioms InnerGL.dim_eq_rank_sum
#print axioms InnerGL.count_expandP
#print axioms InnerGL.slice_expandP
#print axioms InnerGL.expandP_injective
#print axioms InnerGL.admissibleP_iff
#print axioms InnerGL.admissibleP_twist
#print axioms InnerGL.sum_map_fst_expandP
-- core: Laurent bridge
#print axioms InnerGL.toLaurent_strMul
#print axioms InnerGL.stringPoly_ne_zero
#print axioms InnerGL.admissible_iff_laurent
#print axioms InnerGL.quotient_unique_laurent
-- core: executable deciders
#print axioms InnerGL.admissibleB_iff
#print axioms InnerGL.decodeB_iff
-- interfaces (conditional on hypothesis structures)
#print axioms InnerGL.Interface.compatibleSpeh_iff_localLen
#print axioms InnerGL.Interface.dv_dvd_localLen_mul
#print axioms InnerGL.Interface.unique_refinement_of_unitary
#print axioms InnerGL.Interface.Seeds.cusp_injective
#print axioms InnerGL.Interface.Seeds.supportOf_injective
#print axioms InnerGL.Interface.Seeds.exists_starts
#print axioms InnerGL.Interface.Seeds.rank_sum
#print axioms InnerGL.Interface.theoremA_exists
#print axioms InnerGL.Interface.theoremA_param
#print axioms InnerGL.Interface.discrete_param
#print axioms InnerGL.Interface.discrete_exists
-- regression
#print axioms InnerGL.Test.division_regression
#print axioms InnerGL.Test.centered_regression
