import Parity.Statement
import Parity.Spectrum
import Parity.Hypotheses
import Parity.Reductions
import Parity.FIConditions
import Parity.HalfPlane
import Parity.Barrier
import Parity.LocalFactor
import Parity.Alternating
import Parity.LeeYang
import Parity.Trinity
import Parity.DigitPoly
import Parity.BarrierDense
import Parity.Cracks
import Parity.Multiples
import Parity.TwoScale
import Parity.Derivations
import Parity.TwinShadow
import Parity.PintzMaynard

/-! Prints the axioms of every main theorem. Allowed: `propext`, `Classical.choice`, `Quot.sound`. -/

#print axioms Parity.twinPrimeConjecture_iff_forall_exists
#print axioms Parity.twinCount_mono
#print axioms Parity.twinPrimeConjecture_iff_countUnbounded
#print axioms Parity.jointCount_one_one
#print axioms Parity.jointGen_one_one
#print axioms Parity.jointGen_neg_one
#print axioms Parity.selberg_weight_mul_pow
#print axioms Parity.selbergGen_eq
#print axioms Parity.selberg_weight_prime
#print axioms Parity.selberg_weight_nonneg
#print axioms Parity.gen_coeff_one
#print axioms Parity.selberg_coeff_one
#print axioms Parity.gen_neg_eq_conj_of_re_eq_zero
#print axioms Parity.norm_gen_neg_of_re_eq_zero
#print axioms Parity.norm_selbergGen_sub_of_re_eq_zero
#print axioms Parity.gap2_weight_mul_pow
#print axioms Parity.gap2_weight_twin
#print axioms Parity.jointGen_neg_eq_conj
#print axioms Parity.norm_jointGen_neg_of_re_eq_zero
#print axioms Parity.jointCount_two_zero
#print axioms Parity.jointCount_zero_two
#print axioms Parity.boundary_coeff_two
#print axioms Parity.gen_conj
#print axioms Parity.norm_gen_neg_conj
#print axioms Parity.selbergGen_even
#print axioms Parity.gap2Gen_odd
#print axioms Parity.fiWeight_prime
#print axioms Parity.selberg_ambiguity_negligible
#print axioms Parity.selberg_ambiguity_dominant
#print axioms Parity.invGamma_bounds
#print axioms Parity.selberg_ambiguity_negligible_of_eulerH
#print axioms Parity.eulerH_bounds
#print axioms Parity.selberg_ambiguity_negligible_compact
#print axioms Parity.selberg_ambiguity_dominant_compact
#print axioms Parity.parity_barrier_primes
#print axioms Parity.parity_barrier_twins
#print axioms Parity.twin_detector_refutes
#print axioms Parity.detectsTwins_one_iff
#print axioms Parity.localRatio_eq
#print axioms Parity.local_mean_one
#print axioms Parity.twinPrimeConjecture_of_twinAsymp
#print axioms Parity.alt_finrank_ker_mod_two
#print axioms Parity.alt_finrank_ker_mod_two'
#print axioms Parity.selbergGen_imAxis
#print axioms Parity.selbergGen_zero_of_sign_change
#print axioms Parity.inv_Gamma_eq_zero_of_norm_one
#print axioms Parity.inv_Gamma_root_of_unity
#print axioms Parity.digitPoly_eval
#print axioms Parity.digitPoly_add_two
#print axioms Parity.derivative_digitPoly_add_two
#print axioms Parity.digitPoly_mul_sub_dvd
#print axioms Parity.parity_barrier_primes_dense
#print axioms Parity.parity_barrier_twins_dense
#print axioms Parity.twin_detector_refutes_dense
#print axioms Parity.gap2Gen_eq
#print axioms Parity.gap2Gen_odd'
#print axioms Parity.twin_imp_K0
#print axioms Parity.muSign_neg_imp_K0
#print axioms Parity.muSign_pos_imp_K0'
#print axioms Parity.dilatedTwins_even_imp_K0
#print axioms Parity.K1_imp_K0_and_K0'
#print axioms Parity.sum_liouville_multiples
#print axioms Parity.chen_imp_K0_or_K0'
#print axioms Parity.K0_or_K0'
#print axioms Parity.chen_imp_prime_or_semiprime
#print axioms Parity.twoScale_bounds
#print axioms Parity.twoScale_prime
#print axioms Parity.twoScale_sign_sum
#print axioms Parity.twoScale_moebius_sum
#print axioms Parity.twoScale_eq_one_of_small_prime_dvd
#print axioms Parity.sum_rough_multiples_of_not_rough
#print axioms Parity.sum_rough_multiples_of_rough
#print axioms Parity.leibniz_additive_eq_zero
#print axioms Parity.buium_product
#print axioms Parity.buium_add
#print axioms Parity.buium_two_shift
#print axioms Parity.moebius_sq_mul_div
#print axioms Parity.hyperbola_pointwise
#print axioms Parity.twin_density_ratio
#print axioms Parity.no_shift_multiplicative
#print axioms Parity.no_pellet_encoding
#print axioms Parity.theoremA_of_hyp
#print axioms Parity.Hpm_admissible
#print axioms Parity.exists_shift_of_hyp
#print axioms Parity.theoremA''_of_hyp
#print axioms Parity.theoremA'_of_hyp
#print axioms Parity.H6_admissible
#print axioms Parity.theoremB_of_hyp
#print axioms Parity.pmF_nonpos
#print axioms Parity.hyp_of_weightedPositive
#print axioms Parity.theoremA_of_weightedPositive
#print axioms Parity.pmFB_nonpos
#print axioms Parity.hypB_of_weightedPositive
#print axioms Parity.theoremB_of_weightedPositive
#print axioms Parity.shifts_ne_zero
#print axioms Parity.theoremA''13_of_hyp
#print axioms Parity.theoremA'odd_of_hyp
#print axioms Parity.theoremB_printed_of_hyp
#print axioms Parity.theoremB'_of_hyp
#print axioms Parity.H4_admissible
#print axioms Parity.theoremA8_of_hyp
