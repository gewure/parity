# Exploration state — none in progress (7 Dec 2026)

*Written for pick-up by someone with no context. Append as you go, do not rewrite. When an exploration
concludes, its result moves to `KNOWLEDGE.md` (§1, §2, §3 if something was wrong) and this file starts over.*

*Scratch code, logs and data belong next to this file. Messy is fine. Undated or unexplained is not.*

## Where this stands right now

No exploration in progress. The next candidates are in `KNOWLEDGE.md` §0b.

## Item format

**Question.** … **Setup.** (script, parameters, runtime) … **Numbers.** (output or log path) …
**Reading.** … **Status.** confirmed / refuted / inconclusive (and what would decide it).

## 2026-12-08 — J2 numerics (concluded)

**Question.** Do prime-pair counts across shifts h show structure beyond 𝔖(h)? **Setup.** `explore/j2/residuals.py`
(x = 10⁶, 10⁷, 10⁸; even h ≤ 2000; bitset counts), controls `cramer_check.py`, `sieved_model.py`. **Numbers.** Residual
std / Poisson std: real primes 0.465 / 0.494 / 0.526; sieved models y = 5, 100, 1000 at 10⁷: 0.888 / 0.757 / 0.578.
**Reading.** The sub-Poisson rigidity is local sieve structure. **Status.** Concluded: no structure beyond 𝔖(h) (ROADMAP §2.24).
