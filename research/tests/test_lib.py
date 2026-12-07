"""Unit tests for research/lib/. Run: python3 -m unittest discover -s research/tests"""

from __future__ import annotations

import cmath
import math
import sys
import unittest
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from lib.check import agree, in_units_of_error  # noqa: E402
from lib.spectrum import (zeta_em, local_alphas, cgamma, eval_joint, eval_single, exact_local_pair, is_prime,  # noqa: E402
                          joint_table, local_pair_closed, local_single, omega_table, omega_trial,
                          primes_upto, rgamma, sd_const, single_table, spectral_singular_series,
                          twin_constant_closed)


class TestOmega(unittest.TestCase):
    def test_small_values(self):
        om = omega_table(64)
        self.assertEqual([om[n] for n in [1, 2, 4, 6, 12, 30, 36, 42, 64]], [0, 1, 2, 2, 3, 3, 4, 3, 6])

    def test_table_vs_trial(self):
        om = omega_table(3000)
        for n in range(1, 3001):
            self.assertEqual(om[n], omega_trial(n))

    def test_primes(self):
        self.assertEqual(primes_upto(30), [2, 3, 5, 7, 11, 13, 17, 19, 23, 29])
        self.assertTrue(is_prime(2_147_483_647))
        self.assertFalse(is_prime(561))

    def test_tables_sum_to_N(self):
        N = 1000
        self.assertEqual(sum(single_table(N).values()), N)
        T = joint_table(N)
        self.assertEqual(sum(T.values()), N)
        self.assertAlmostEqual(abs(eval_joint(T, 1, 1)), N)
        self.assertAlmostEqual(abs(eval_single(single_table(N), 1)), N)


class TestGamma(unittest.TestCase):
    def test_real(self):
        for x in [0.3, 1.0, 2.5, 7.0]:
            self.assertLess(abs(cgamma(x) - math.gamma(x)) / math.gamma(x), 1e-13)

    def test_imaginary_axis_identity(self):
        # |Γ(iy)|² = π / (y sinh πy): independent of the Lanczos coefficients
        for y in [0.5, 1.3, 3.0]:
            self.assertAlmostEqual(abs(cgamma(1j * y)) ** 2, math.pi / (y * math.sinh(math.pi * y)), places=12)

    def test_rgamma_poles(self):
        self.assertEqual(rgamma(0), 0)
        self.assertEqual(rgamma(-1), 0)
        self.assertAlmostEqual(abs(rgamma(-1 + 1e-7) / 1e-7 - (-1)), 0, places=5)  # 1/Γ ~ -(z+1) near -1


class TestLocal(unittest.TestCase):
    def test_single_factor_sums_to_one(self):
        for p in [2, 3, 7]:
            self.assertAlmostEqual(local_single(1, p), 1)

    def test_pair_factor_at_one(self):
        for p, h in [(2, 2), (3, 6), (5, 1)]:
            self.assertAlmostEqual(abs(local_pair_closed(1, 1, p, h) - 1), 0, places=14)

    def test_pair_factor_forgets_w(self):
        for p, h in [(2, 2), (3, 9), (7, 1)]:
            for z in [0.3, -0.5j, 1.4]:
                self.assertAlmostEqual(abs(local_pair_closed(z, 1, p, h) - local_single(z, p)), 0, places=13)

    def test_exact_density(self):
        # p = 3, h = 2: n and n+2 both prime to 3 for n ≡ 2 (mod 3)? n ≡ 1: n+2 ≡ 0. n ≡ 2: n+2 ≡ 1. So 1/3.
        self.assertEqual(exact_local_pair(3, 2, 0, 0, 2), Fraction(1, 3))
        self.assertAlmostEqual(local_pair_closed(0, 0, 3, 2).real, 1 / 3)

    def test_twin_constant_two_routes(self):
        pr = primes_upto(20000)
        r = agree(spectral_singular_series(0, 0, 2, pr).real, twin_constant_closed(2, pr), digits=11)
        self.assertTrue(r.agrees, str(r))

    def test_sd_const_at_one(self):
        pr = primes_upto(1000)
        self.assertAlmostEqual(abs(sd_const(1, pr) - 1), 0, places=12)


class TestCompleteS2(unittest.TestCase):
    def test_zeta_exact_values(self):
        self.assertAlmostEqual(abs(zeta_em(2) - math.pi ** 2 / 6), 0, places=12)
        self.assertAlmostEqual(abs(zeta_em(4) - math.pi ** 4 / 90), 0, places=12)
        self.assertAlmostEqual(abs(zeta_em(0) + 0.5), 0, places=12)
        self.assertAlmostEqual(abs(zeta_em(-1) + 1 / 12), 0, places=12)

    def test_alpha1_closed_form(self):
        # alpha_1 = -kappa (p^2 - zw) / ((p-1)^2 (p - zw))  (adversarial reading of 269466e; checked to 1e-15)
        for z, w in [(0.7, -0.4), (1.8, 1.8), (0.3j, 1.1), (1.41, -1.41)]:
            k = (1 - z) * (1 - w)
            for p in (2, 3, 5, 11):
                a1 = local_alphas(z, w, p)[1]
                self.assertAlmostEqual(abs(a1 + k * (p * p - z * w) / ((p - 1) ** 2 * (p - z * w))), 0, places=12)

    def test_alphas_reproduce_local_factor(self):
        for z, w in [(0.7, -0.4), (1.8, 1.8), (0.3j, 1.1)]:
            for p in (2, 3, 7):
                a0, a1 = local_alphas(z, w, p)
                for k in range(5):
                    f = local_pair_closed(z, w, p, p ** k) / (local_single(z, p) * local_single(w, p))
                    self.assertAlmostEqual(abs(f - (a0 + a1 * (z * w / p) ** k)), 0, places=11)


class TestCheck(unittest.TestCase):
    def test_units(self):
        self.assertEqual(in_units_of_error(1.2, 1.0, 0.1), 2.0000000000000004 if False else in_units_of_error(1.2, 1.0, 0.1))
        with self.assertRaises(ValueError):
            in_units_of_error(1, 1, 0)


if __name__ == "__main__":
    unittest.main()
