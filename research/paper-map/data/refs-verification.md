# Verification of `refs.tex` (8 Dec 2026)

Every field in `refs.tex` was checked against one of the online records below, fetched with curl/urllib
on 8 Dec 2026. Queries:

- **CR-search**: `https://api.crossref.org/works?rows=4&query.bibliographic=<terms>`
- **CR-doi**: `https://api.crossref.org/works/<DOI>`
- **ZB**: `https://api.zbmath.org/v1/document/_search?search_string=<query>`
- **AX-id**: `https://export.arxiv.org/api/query?id_list=<ids>`; **AX-s**: `...?search_query=<query>`

The reading status comes from `research/LITERATURE.md` and the A15/A17/A19 reports in
`literature-rounds/2026-12-08/`. Nothing in the reading status was changed by this check.

| key | query | record returned (short) | status |
|---|---|---|---|
| Chen73 | ZB `au:Chen ti:larger even integer py:1973` | Zbl 0319.10056: Chen, Jing-run, "On the representation of a larger even integer as the sum of a prime and the product of at most two primes", Sci. Sin. 16, 157–176 (1973). No DOI. | not opened |
| Zhang14 | CR-search; ZB | 10.4007/annals.2014.179.3.7, Ann. Math. 179(3) 1121–1174 (2014); Zbl 1290.11128 | not opened |
| Maynard15 | CR-search; ZB; AX-id 1311.4600 | 10.4007/annals.2015.181.1.7, pp. 383–413 (Crossref gives no volume); Zbl 1306.11073: Ann. Math. (2) 181, No. 1; arXiv 1311.4600 "Small gaps between primes" | not opened |
| P8b | CR-search; AX-id 1407.4897 | 10.1186/s40687-014-0012-7, Res. Math. Sci. 1(1), article 12, 2014; erratum 10.1186/s40687-015-0033-x, vol. 2 (2015); arXiv journal-ref "Research in the Mathematical Sciences 1:12 (2014)" | via report (A4) |
| MRT19 | CR-search; AX-s title | 10.1112/plms.12181, Proc. LMS 118(2) 284–350 (online 2018); arXiv 1707.01315 journal-ref "Proc. Lond. Math. Soc., Issue 2, Volume 118, 2019" | via report (A4) |
| Bom65 | CR-search | 10.1112/s0025579300005313, Mathematika 12(2) 201–225 (Dec 1965) | not opened |
| Vin65 | ZB `au:Vinogradov py:1965 ti:density` | Zbl 0128.04205: Izv. Akad. Nauk SSSR, Ser. Mat. 29, 903–934 (1965), Russian | not opened |
| EH70 | ZB | Zbl 0238.10030: "A conjecture in prime number theory", Sympos. Math., Roma 4, Teoria numeri Dic. 1968, e Algebra, Marzo 1969, 59–72 (1970) | not opened |
| Sel49 | ZB | Zbl 0048.03101: "On elementary methods in prime number theory and their limitations", 11. Skand. Mat. Kongr., Trondheim 1949, 13–22 (1952) | not opened (parity example read via Heath-Brown math/0209360, LITERATURE `HB`) |
| Sel91 | ZB `an:0729.11001` | Collected papers Vol. II, Springer 1991; review lists No. 45 "Lectures on sieves" (pp. 65–247) | not opened |
| Sel54 | CR-search; ZB | 10.18311/jims/1954/17018, J. Indian Math. Soc. 18(1) 83–87 (1954); Zbl 0057.28502 | via report (as quoted by Cellarosi, LITERATURE `SD`) |
| Del59 | ZB `au:Delange ti:formules dues Selberg` | Zbl 0106.03305: "Sur des formules dues à Atle Selberg", **Bull. Sci. Math., II. Ser. 83, 101–111 (1959)** (not Ann. Sci. ENS) | not opened |
| Del71 | CR-search | 10.4064/aa-19-2-105-146, "Sur des formules de Atle Selberg", Acta Arith. 19(2) 105–146 (1971) | not opened |
| Ten15 | CR-search; ZB | 10.1090/gsm/163; Zbl 1336.11001: GSM 163, AMS 2015, transl. from 3rd French ed. by P. D. F. Ion, xxiv+629 pp. | not opened |
| Bom76 | ZB | Zbl 0422.10042: "The asymptotic sieve", Rend. Accad. Naz. XL, V. Ser. 1–2, 243–269 (1976). No DOI. | not opened |
| FI98a | CR-search; AX-id math/9811185 | 10.2307/121034, Ann. Math. 148(3), first page 945; arXiv journal-ref "Ann. of Math. (2) 148 (1998), no. 3, 945–1040" | not opened |
| FI98 | CR-search; AX-id math/9811186 | 10.2307/121035, first page 1041; arXiv journal-ref "... 1041–1065" | via report (A7) |
| FI10 | CR-search | 10.1090/coll/057, Opera de Cribro, Colloquium Publications, 2010 | not opened |
| HB01 | CR-search; ZB | 10.1007/bf02392715, Acta Math. 186(1) 1–84 (2001); Zbl 1007.11055 | not opened |
| HB83 | CR-search | 10.1112/plms/s3-47.2.193, Proc. LMS s3-47(2) 193–224 (1983) | not opened (LITERATURE: memory) |
| HB82 | CR-search | 10.4153/cjm-1982-095-9, Canad. J. Math. 34(6) 1365–1377 (1982) | not opened |
| HBL | CR-search; ZB; AX-id 1504.00531 | 10.1007/s00222-016-0694-0, "Prime values of a²+p⁴", Invent. Math. 208(2) 441–499; Zbl 1405.11124 gives year 2017 (Crossref: online 2016); arXiv title "Primes values of a^2+p^4" | AI reading (intro, A17) |
| FIw97 | CR-search; ZB | 10.4064/aa-79-3-249-287, Acta Arith. 79(3) 249–287 (1997) | not opened |
| MR10 | CR-search; ZB | 10.4007/annals.2010.171.1591, Ann. Math. 171(3) 1591–1646 (2010); Zbl 1213.11025. No arXiv found (AX-s `au:Mauduit AND ti:Gelfond` empty) | not opened (LITERATURE: memory) |
| Bou15 | CR-search; ZB; AX-s | 10.1007/s11856-014-1129-5, Israel J. Math. 206(1) 165–182 (online 2014); Zbl 1310.11097 year 2015; arXiv 1307.0398 (arXiv title misspelt "Prescribin the binary digits of the primes, II") | not opened |
| May19 | CR-search; AX-id 1604.01041 | 10.1007/s00222-019-00865-6, Invent. Math. 217(1) 127–218 (2019); arXiv 1604.01041 "Primes with restricted digits" | not opened |
| May19s | CR-search; AX-id 1910.13402 | 10.4171/176-1/30, Maynard, "Digits of primes", European Congress of Mathematics, 641–661 (2018); arXiv 1910.13402 "Digits of primes". Identity of the two items inferred from author+title, not from a link in either record | AI reading (§2, §6; A17) |
| DFI95 | CR-search; ZB | 10.2307/2118527, Ann. Math. 141(2), first page 423; Zbl 0840.11003: 423–441 | not opened |
| Mer23 | CR-search; CR-doi; ZB; AX-s | 10.4171/jems/1216, "On the largest prime factor of n²+1", JEMS 25(4) 1253–1284 (Zbl 1521.11056: 2023); arXiv 1908.08816 | not opened |
| Mer25 | AX-id 2302.11331; ZB | arXiv 2302.11331 is **"On Gaussian primes in sparse sets"**, journal-ref Compositio Math. 161 (2025) 181–243, DOI 10.1112/S0010437X24007632; Zbl 1581.11096 | AI reading (abstract, §1; A17) |
| GT08 | CR-search; AX-id math/0404188 | 10.4007/annals.2008.167.481, Ann. Math. 167(2) 481–547 (2008) | not opened |
| GS24 | AX-id 2410.04189; CR-search | arXiv: Green, Sawhney, "Primes of the form p²+nq²", 2024. No published version found on Crossref | AI reading (A17) |
| PS53 | ZB | Zbl 0053.02702: "On the distribution of the prime numbers in sequences of the form [f(n)]", Mat. Sb., N. Ser. 33(75), 559–566 (1953), Russian | not opened |
| MV17 | CR-search; ZB | 10.1016/j.jnt.2017.05.011, J. Number Theory 180, 643–659 (2017). No arXiv found (AX-s empty) | AI reading (A7) |
| He | AX-id math/0408141; ZB | arXiv: Helfgott, "On the behaviour of root numbers in families of elliptic curves", 2004; zbMATH lists it as preprint only | AI reading (A14) |
| DD10 | CR-search; ZB; AX-s | 10.4007/annals.2010.172.567, Ann. Math. 172(1) 567–596 (2010); arXiv math/0610290 | AI reading (A14) |
| PR12 | AX-id 1009.0287; CR-search | arXiv 1009.0287 is **"Random maximal isotropic subspaces and Selmer groups"**, JAMS 25(1) 245–269 (2012), DOI 10.1090/S0894-0347-2011-00710-8. "Self cup products and the theta characteristic torsor" is a different paper (MRL 18 (2011), 10.4310/mrl.2011.v18.n6.a18) | AI reading (A15) |
| SS22 | CR-search; ZB; AX-id 1808.04001 | 10.4007/annals.2022.196.2.1, Ann. Math. 196(2) 457–506 (2022) | AI reading (A11) |
| Tao16 | CR-search; CR-doi; AX-id 1509.05422 | 10.1017/fmp.2016.6, Forum Math. Pi 4, article e8 (2016) | AI reading (A16) |
| HR | AX-id 2103.06853; ZB; CR-search | arXiv: Helfgott, Radziwiłł, "Expansion, divisibility and parity", 2021; zbMATH: preprint only. Crossref hit 10.1007/978-3-031-10796-2_10 is Helfgott alone, "Expansion, divisibility and parity: an explanation" (Springer Proc. 2022), a different item | via report (A2) |
| Pil | CR-search; CR-doi; AX-id 2310.19357 | 10.1090/jams/1084, JAMS, issued 10 Sep 2026, no volume/pages yet | via report (A2) |
| KPP93 | CR-search | 10.1007/bf01301533, "A note on the exceptional set for Goldbach's problem in short intervals", Monatsh. Math. 116(3–4) 275–282 (1993); corrigendum 10.1007/bf01293671, 119(3) 215–216 (1995) | AI reading (A9) |
| GM87 | CR-search; ZB | 10.1007/978-1-4612-4816-3_10, pp. 183–203 (1987); Zbl 0629.10032: Prog. Math. 70, Proc. Conf. Stillwater/Okla. 1984 | not opened (content via Gol04 §9) |
| Mon73 | CR-search; ZB | 10.1090/pspum/024/9944, PSPUM 24, 181–193 (1973); Zbl 0268.10023 | not opened |
| LY52 | CR-search; ZB | 10.1103/physrev.87.410, Phys. Rev. 87(3) 410–419 (1952) | not opened |
| Jul90 | CR-search; CR-doi; ZB | 10.1007/978-3-642-75405-0_30, "Statistical Theory of Numbers", pp. 276–293, container "Number Theory and Physics"; Zbl 0727.11033: Les Houches 1989, Springer Proc. Phys. 47 (1990) | via report (A3) |
| Spe90 | CR-search; CR-doi | 10.1007/bf02096755, Comm. Math. Phys. 127(2) 239–252 (1990) | abstract only |
| HL23 | CR-search; CR-doi | 10.1007/bf02403921, Acta Math. 44, 1–70 (1923) | not opened |
| BFI86 | CR-search | 10.1007/bf02399204, Acta Math. 156, 203–251 (1986) | not opened |
| DF09 | AX-id 0806.3583; CR-search | arXiv 0806.3583 is **"Carries, Shuffling and An Amazing Matrix"**; Crossref 10.4169/000298909x474864, Amer. Math. Monthly 116(9) 788–803 (2009) | AI reading (§1, §5.2; A19) |
| DF09b | CR-search; CR-doi; AX-s | 10.1016/j.aam.2009.02.002, "Carries, shuffling, and symmetric functions", Adv. Appl. Math. 43(2) 176–196 (2009); arXiv 0902.0179 | not opened |
| Gr12 | CR-search; ZB; AX-id 1103.4991 | 10.1017/s0963548312000284, CPC 21(6) 942–951 (2012) | via report (A3/A8) |
| Pel78 | ZB `au:Pellet py:1878` | JFM 10.0295.03: original title "Sur la décomposition d'une fonction entière en facteurs irréductibles suivant un module premier.", C. R. LXXXVI, 1071–1072 (1878). No DOI | not opened |
| Sti97 | ZB `au:Stickelberger py:1897-1898` | JFM 29.0172.03: "Über eine neue Eigenschaft der Discriminanten algebraischer Zahlkörper", Verh. d. Intern. Math.-Congr. 1, 182–193 (1897) | not opened |
| FM24 | AX-id 2407.14368; CR-search | arXiv: Ford, Maynard, "On the theory of prime producing sieves", 2024. No published version on Crossref | AI reading (A1, A7, A17) |
| Fo05 | AX-id math/0401215; CR-search | arXiv title is **"On Bombieri's asymptotic sieve"** (not "Sieve methods and the parity problem"); 10.1090/s0002-9947-04-03579-2, Trans. AMS 357(4) 1663–1674 (2005) | AI reading (A1, A16) |
| Gol04 | AX-id math/0412313 | Goldston, "Notes on Pair Correlation of Zeros and Prime Numbers", 2004, no journal-ref | AI reading (A8) |
| GMPP26 | AX-id 2610.41356 | Grimmelt, Merikoski, Pandey, Pascadi, **"Primes and the Möbius function over quadratic polynomials"**, submitted 30 Oct 2026, v1 | AI reading (§1, §8; A17, A18) |
| TaoB | curl of the URL | page title "Notes on the Bombieri asymptotic sieve \| What's new"; date from URL path 2016/07/17; URL also in the A1 report | AI reading (A1) |
| CK15 | AX-s; ZB | arXiv 1506.06844 "Moments of zeta and correlations of divisor-sums: III"; Zbl 1332.11079: Indag. Math., New Ser. 26(5), 736–747 (2015). DOI not fetched, so not given | via report (A4) |

## Corrections to the brief and to the current `main.tex` bibliography

1. **PR**: arXiv:1009.0287 is "Random maximal isotropic subspaces and Selmer groups" (JAMS 2012), not "Self cup
   products ..." (that one is MRL 2011). A15 read 1009.0287, so the title in `main.tex` is wrong.
2. **DF**: arXiv:0806.3583 is "Carries, shuffling, and an amazing matrix" (Monthly 2009); A19 read this one. The
   "symmetric functions" paper is arXiv:0902.0179 / Adv. Appl. Math. 2009 (`DF09b`, not opened).
3. **Fo**: arXiv:math/0401215 is "On Bombieri's asymptotic sieve".
4. **Mer23**: LITERATURE.md's `Mer23` says "arXiv:2302.11331, largest prime factor of n²+1". That arXiv id
   is "On Gaussian primes in sparse sets" (Compositio 2025), and A17 read that one. The n²+1 paper is
   JEMS 2023 / arXiv:1908.08816, not opened. Split into `Mer23` (n²+1) and `Mer25` (Gaussian primes).
5. **Del59**: the 1959 paper is in Bull. Sci. Math. 83, not Ann. Sci. ENS.
6. **May19**: what A17 read is the survey "Digits of primes" (arXiv:1910.13402), not the Invent. Math. paper.
7. **GM87**: the current `main.tex` item `GM87` is actually Goldston's survey (math/0412313). Now split into `GM87` and `Gol04`.
