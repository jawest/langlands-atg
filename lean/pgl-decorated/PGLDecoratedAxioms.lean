import PGLDecorated

/-! Axiom audit: every main theorem must depend only on `propext`, `Classical.choice`, `Quot.sound`.
Pinned clauses and published theorems enter as explicit hypotheses, never as axioms. -/

open PGLDecorated PGLDecorated.CGroup PGLDecorated.NegativeControls

-- C-group (D-iii, D-iv)
#print axioms cmap_eq_one_iff
#print axioms mem_range_cmap_iff
#print axioms cGroupEquiv
#print axioms exists_SL_conj
#print axioms cmap_conj
#print axioms not_dvd_kn_of_even
-- local bridge (Lemma 3.3, local Lemma 3.4)
#print axioms rec_WDSL_iff
#print axioms rec_WDDetNrm_iff
-- global → local central character (Lemma 3.2.5, 3.3, D-i finite places)
#print axioms loc_central
#print axioms trivCC_fin_WDSL
#print axioms FinTrivCC.of_isoTo
#print axioms finTrivCC_fin_WDSL
#print axioms normPow_fin_WDDetNrm
-- Galois side (Lemma 3.4, k = 0, ⇐)
#print axioms det_eq_one_of_finTrivCC
-- Flath
#print axioms isoTo_iff_fam_iso
#print axioms loc_iso_iff
-- own (B3, Prop. 8.1)
#print axioms own_exists
#print axioms own_unique
#print axioms own_equiv
#print axioms own_iso_isobaric_iff
-- fibre (B1–B2)
#print axioms fibre_iff_constituent
#print axioms pgl_fibre
-- spectral
#print axioms cuspidal_space_unique
#print axioms strings_mult
#print axioms strings_injective
-- pinned discharge of Frobenius existence
#print axioms frobeniusElementsExist_of_pinned
-- negative controls
#print axioms nc1_not_onto_over_reals
#print axioms nc2_not_injective
#print axioms nc3_no_half_twist
#print axioms nc3_even_general
#print axioms nc4_local_first
#print axioms nc4_local_second
#print axioms nc4_not_global
#print axioms nc5_length_zero_invisible
#print axioms PGLDecorated.WD.iso_SL
#print axioms PGLDecorated.CGroup.cParamEquiv
-- weak approximation at ∞ ∪ S (unconditional)
#print axioms PGLDecorated.apx_denseRange
#print axioms PGLDecorated.weakApproximation
-- det ρ = 1 ⇒ TrivCC, embedded cusp (CuspCentral)
#print axioms PGLDecorated.good_places_WDSL
#print axioms PGLDecorated.exists_bad_finset
#print axioms PGLDecorated.finite_scalar_formula
#print axioms PGLDecorated.rt_principal
#print axioms PGLDecorated.rt_infPart_principal
#print axioms PGLDecorated.arch_continuous
#print axioms PGLDecorated.localChars_trivial
#print axioms PGLDecorated.trivCC_of_embedded
#print axioms PGLDecorated.trivCC_of_det_one_embedded
#print axioms PGLDecorated.trivCC_of_det_one_cuspidal
-- §7A embedded two-way statement
#print axioms PGLDecorated.matching_conj
#print axioms PGLDecorated.embedded_two_way
-- §7A as an equivalence (EmbeddedEquiv)
#print axioms PGLDecorated.equivOfGraph
#print axioms PGLDecorated.equivOfGraph_mk_eq_iff
#print axioms PGLDecorated.equivOfGraph_symm_eq_iff
#print axioms PGLDecorated.slConj_equivalence
#print axioms PGLDecorated.cuspidalMultiplicityOne_of_recordUnique
#print axioms PGLDecorated.rel_record_eq
#print axioms PGLDecorated.rel_isQuotientGraph
#print axioms PGLDecorated.embeddedEquiv
#print axioms PGLDecorated.embeddedEquiv_mk_eq_iff
#print axioms PGLDecorated.embeddedEquiv_symm_eq_iff
#print axioms PGLDecorated.embeddedEquiv_symm_apply_apply
#print axioms PGLDecorated.embeddedEquiv_apply_symm_apply
-- quadratic-character negative control
#print axioms PGLDecorated.NegativeControls.nc6_abs_one
#print axioms PGLDecorated.NegativeControls.nc6_quadratic
#print axioms PGLDecorated.NegativeControls.nc6_nontrivial
#print axioms PGLDecorated.NegativeControls.nc6_abs_test_insufficient
#print axioms PGLDecorated.NegativeControls.nc7_single_valued_needed
#print axioms PGLDecorated.NegativeControls.nc8_GL_conj
#print axioms PGLDecorated.NegativeControls.nc8_not_SL_conj
-- scalar quotient PGLAd = GL_n(𝔸)/𝔸^× and descent (ScalarQuotient)
#print axioms PGLDecorated.descL_pbL
#print axioms PGLDecorated.pbL_descL_iff
#print axioms PGLDecorated.descEquiv
#print axioms PGLDecorated.leftRatInv_iff
#print axioms PGLDecorated.descL_rt
#print axioms PGLDecorated.proj_uni_injective
#print axioms PGLDecorated.hasVanishingConstantTerms_iff
#print axioms PGLDecorated.localToAd_injective
#print axioms PGLDecorated.descSpaceEquiv
#print axioms PGLDecorated.map_pbL_descSpace
#print axioms PGLDecorated.descSpace_props
#print axioms PGLDecorated.embeddedEquiv_descSpace
#print axioms PGLDecorated.pglAd_one_subsingleton
#print axioms PGLDecorated.scalarInv_one_const
#print axioms PGLDecorated.autPt_one_const
-- adjoint height and moderate growth (AdjHeight)
#print axioms PGLDecorated.adjHeight_scalar
#print axioms PGLDecorated.adjHeight_le
#print axioms PGLDecorated.height_rescale_le
#print axioms PGLDecorated.growth_iff
#print axioms PGLDecorated.autPt_adjGrowth
-- arbitrary subquotients: N7–N9 (SubquotientCentral), N1/N5/N6 (LinearODE, ArchSlice)
#print axioms PGLDecorated.isClosed_of_finiteDimensional
#print axioms PGLDecorated.trivCC_of_finite_formula
#print axioms PGLDecorated.trivCC_of_det_one
#print axioms PGLDecorated.trivCC_of_det_one_matching
#print axioms PGLDecorated.linear_ode_eq_exp
#print axioms PGLDecorated.jordan_flow
#print axioms PGLDecorated.jordan_flow_ne
#print axioms PGLDecorated.hasDerivAt_radial
#print axioms PGLDecorated.rt_J_mem
#print axioms PGLDecorated.rt_radProd_mem
#print axioms PGLDecorated.unit_decomp
#print axioms PGLDecorated.unitPart_unitary
#print axioms PGLDecorated.archSpan_finiteDimensional_of_radialSlice
#print axioms PGLDecorated.trivCC_of_det_one_radial
#print axioms PGLDecorated.mem_of_forall_sum_mem
#print axioms PGLDecorated.capOp_eq_sum
#print axioms PGLDecorated.capPoly_coeff_pred
#print axioms PGLDecorated.ipe_eq
#print axioms PGLDecorated.archFactor_of_continuous_symm
#print axioms PGLDecorated.lie_conj
#print axioms PGLDecorated.exists_lie_linear
#print axioms PGLDecorated.lie_add
#print axioms PGLDecorated.lie_smul
#print axioms PGLDecorated.capelli_eq_capOp
#print axioms PGLDecorated.sum_eld_mem
#print axioms PGLDecorated.lie_one_mem_real
#print axioms PGLDecorated.lie_one_mem_complex
#print axioms PGLDecorated.radD_eq_lie_real
#print axioms PGLDecorated.radD_eq_lie_complex
#print axioms PGLDecorated.radialSlice
#print axioms PGLDecorated.archSpan_finiteDimensional
#print axioms PGLDecorated.trivCC_of_det_one_subquotient
-- finite scalar interpolation (ScalarTransport): FinTrivCC ↔ TrivCC, G-arch, CentralBy transport
#print axioms PGLDecorated.denseRange_mixedEmbedding
#print axioms PGLDecorated.rt_principalInf_shift
#print axioms PGLDecorated.scalar_interp
#print axioms PGLDecorated.trivCC_of_finTrivCC
#print axioms PGLDecorated.trivCC_iff_finTrivCC
#print axioms PGLDecorated.TrivCC.of_isoTo
#print axioms PGLDecorated.rt_scalar_mem_W
#print axioms PGLDecorated.rt_scalar_mem_V
#print axioms PGLDecorated.central_at_of_isoTo
#print axioms PGLDecorated.CentralBy.of_isoTo
#print axioms PGLDecorated.CentralNormPow.of_isoTo
#print axioms PGLDecorated.TrivCC.of_isoTo'
#print axioms PGLDecorated.unitary_of_isoTo
#print axioms PGLDecorated.hasCentralExponent₃_of_isoTo
#print axioms PGLDecorated.centralBy_of_fam_iso
#print axioms PGLDecorated.trivCC_of_fam_iso
#print axioms PGLDecorated.pgl_fibre_trivCC
#print axioms PGLDecorated.scalarInv_of_finTrivCC
#print axioms PGLDecorated.ScalarTransportControls.nc9_log_jordan
#print axioms PGLDecorated.ScalarTransportControls.nc10_nonclosed
-- prescribed weighted central action (WeightedCentral, PGL-ANCHOR-CHARACTER.md §2)
#print axioms PGLDecorated.finite_scalar_formula_pt
#print axioms PGLDecorated.finNorm_mul
#print axioms PGLDecorated.finNorm_inv
#print axioms PGLDecorated.finNorm_principalFin
#print axioms PGLDecorated.mixedNorm_ringEquiv
#print axioms PGLDecorated.adelicAbs_idele
#print axioms PGLDecorated.adelicAbs_principal
#print axioms PGLDecorated.finNorm_principal_shift
#print axioms PGLDecorated.finNorm_principalFin_inv
#print axioms PGLDecorated.corrExt_continuousOn
#print axioms PGLDecorated.finite_scalar_formula_normPow
#print axioms PGLDecorated.centralNormPow_of_finite_formula
#print axioms PGLDecorated.centralNormPow_of_WDDetNrm
#print axioms PGLDecorated.WDDetNrm_of_cofinite
#print axioms PGLDecorated.centralNormPow_iff_WDDetNrm
#print axioms PGLDecorated.WDDetNrm_zero_iff
#print axioms PGLDecorated.centralNormPow_zero_iff
#print axioms PGLDecorated.trivCC_of_det_one_weighted
#print axioms PGLDecorated.adelicAbs_infPlace
#print axioms PGLDecorated.adelicAbs_complexPlace
#print axioms PGLDecorated.rt_local_normPow
-- B3 central part (OwnCentral) and cyclotomic determinant (GaloisBridge rank-one lemma, Cyclotomic)
#print axioms PGLDecorated.frob_det_ae
#print axioms PGLDecorated.rankOne_eq_one
#print axioms PGLDecorated.ratioRep_continuous
#print axioms PGLDecorated.det_eq_char_of_frob
#print axioms PGLDecorated.IsOwnRep.trivCC
#print axioms PGLDecorated.IsOwnRep.fin_WDSL
#print axioms PGLDecorated.cycChar_continuous
#print axioms PGLDecorated.cycPow_continuous
#print axioms PGLDecorated.frob_pow_root_of_unity
#print axioms PGLDecorated.cyclotomicCharacter_frob
#print axioms PGLDecorated.cycChar_frob
#print axioms PGLDecorated.cycChar_frob_inv
#print axioms PGLDecorated.cycPow_frob_inv
#print axioms PGLDecorated.cofinite_not_mem_ell
#print axioms PGLDecorated.not_mem_of_liesOver
#print axioms PGLDecorated.wdDetNrm_of_unr
#print axioms PGLDecorated.cofinite_WDDetNrm_of_det_cycPow
#print axioms PGLDecorated.det_eq_cycPow_of_WDDetNrm
#print axioms PGLDecorated.det_eq_cycPow_iff_centralNormPow
#print axioms PGLDecorated.det_eq_cycPow_iff_WDDetNrm
#print axioms PGLDecorated.IsOwnRep.det_eq_cycPow_iff
#print axioms PGLDecorated.det_eq_one_iff_trivCC
#print axioms PGLDecorated.geom_ne_arith
-- real determinant twist (TwistCore, TwistRep, TwistControls)
#print axioms PGLDecorated.det_one_add_colPart
#print axioms PGLDecorated.contDiff_det
#print axioms PGLDecorated.hasDerivAt_det_exp
#print axioms PGLDecorated.hasDerivAt_norm_det_exp_rpow
#print axioms PGLDecorated.adelicAbs_mul_units
#print axioms PGLDecorated.adelicAbs_units_pos
#print axioms PGLDecorated.detAbs_mul
#print axioms PGLDecorated.detAbs_rat
#print axioms PGLDecorated.twistFactor_mul
#print axioms PGLDecorated.twistFactor_add
#print axioms PGLDecorated.rt_twist
#print axioms PGLDecorated.detAbs_ipe
#print axioms PGLDecorated.detAbs_jArch
#print axioms PGLDecorated.chartIso_real
#print axioms PGLDecorated.chartIso_complex
#print axioms PGLDecorated.twistFactor_ipe
#print axioms PGLDecorated.lie_twist
#print axioms PGLDecorated.eld_twist
#print axioms PGLDecorated.foldr_capStep_twist
#print axioms PGLDecorated.capelli_twist
#print axioms PGLDecorated.capelli_mem
#print axioms PGLDecorated.detAbs_fai
#print axioms PGLDecorated.isOpen_intDetSet
#print axioms PGLDecorated.finNorm_det_of_mem
#print axioms PGLDecorated.level_twist
#print axioms PGLDecorated.detAbs_jArch_unitary
#print axioms PGLDecorated.compactFinite_twist
#print axioms PGLDecorated.inv_twist
#print axioms PGLDecorated.centreFinite_twist
#print axioms PGLDecorated.stable_map_twist
#print axioms PGLDecorated.contDiff_det_pi
#print axioms PGLDecorated.mixedNorm_rpow
#print axioms PGLDecorated.smooth_twist
#print axioms PGLDecorated.norm_det_le
#print axioms PGLDecorated.mixedNorm_det_rpow_le
#print axioms PGLDecorated.growth_twist
#print axioms PGLDecorated.isAut_twist
#print axioms PGLDecorated.irrSub_twist
#print axioms PGLDecorated.twistRep
#print axioms PGLDecorated.twistRep_twistRep
#print axioms PGLDecorated.twistRep_neg
#print axioms PGLDecorated.twistFactor_scalar
#print axioms PGLDecorated.centralBy_twistRep
#print axioms PGLDecorated.centralNormPow_twistRep
#print axioms PGLDecorated.centralNormPow_twistRep_half
#print axioms PGLDecorated.centralNormPow_twistRep_neg_half
#print axioms PGLDecorated.lie_twist_offdiag
#print axioms PGLDecorated.lie_twist_complex_imag
#print axioms PGLDecorated.lie_twist_complex_real
#print axioms PGLDecorated.lie_twist_real_diag
#print axioms PGLDecorated.lie_twist_one_half_radial
#print axioms PGLDecorated.lie_twist_one_half_imag
#print axioms PGLDecorated.eld_twist_one_half
#print axioms PGLDecorated.twist_neg_half_checks
#print axioms PGLDecorated.twistRep_neg_nonzero_W
