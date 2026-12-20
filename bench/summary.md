Time per sort, ours vs AlphaDev: throughput / latency. Minus means ours is faster.

Ours under AlphaDev's rules:

| Machine | sort4 | sort5 | sort6 | sort7 | sort8 |
|---|---|---|---|---|---|
| gcp-c2d (AMD EPYC 7B13) | -10% / -5% | +8% / +8% | +6% / +6% | -9% / -9% | +1% / +1% |
| gcp-c4 (INTEL(R) XEON(R) PLATINUM 8581C CPU @ 2.30GHz) | +15% / +4% | -0% / -15% | +7% / +10% | -0% / -9% | +9% / +9% |
| gcp-n2 (Intel(R) Xeon(R) CPU @ 2.80GHz) | +8% / +4% | +1% / -10% | +4% / +4% | -4% / -3% | +4% / +3% |
| gcp-n2d (AMD EPYC 7B13) | -10% / -5% | +8% / +8% | +6% / +6% | -9% / -9% | +1% / +1% |
| oracle-epyc9j14 (AMD EPYC 9J14 96-Core Processor) | +11% / +11% | -6% / +0% | +4% / +9% | -6% / -7% | +11% / +11% |

Ours with cmp/cmov reading memory:

| Machine | sort3 | sort4 | sort5 | sort6 | sort7 | sort8 |
|---|---|---|---|---|---|---|
| gcp-c2d (AMD EPYC 7B13) | -30% / +46% | -10% / -10% | +0% / +0% | -6% / -6% | -4% / -4% | -7% / -7% |
| gcp-c4 (INTEL(R) XEON(R) PLATINUM 8581C CPU @ 2.30GHz) | +15% / +47% | +0% / -2% | -0% / -15% | -0% / +6% | +3% / +3% | +2% / +4% |
| gcp-n2 (Intel(R) Xeon(R) CPU @ 2.80GHz) | +21% / -19% | -0% / +3% | +6% / -13% | +0% / +6% | +1% / -2% | -2% / +1% |
| gcp-n2d (AMD EPYC 7B13) | -30% / +47% | -10% / -10% | +0% / -0% | -6% / -6% | -4% / -4% | -7% / -7% |
| oracle-epyc9j14 (AMD EPYC 9J14 96-Core Processor) | +13% / +55% | +0% / +0% | -3% / +0% | -1% / +2% | +3% / +1% | +3% / +2% |
