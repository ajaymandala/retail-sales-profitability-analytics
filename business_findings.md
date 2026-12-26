# Verified business findings

Source: fictional retail dataset (2024–2025). All amounts in INR, excluding tax and overhead; profit means gross profit.

| KPI | Result |
|---|---:|
| Order lines | 1,599 |
| Orders | 1,028 |
| Units | 2,744 |
| Net revenue | INR 6,139,340 |
| Gross profit | INR 909,514 |
| Gross margin | 14.8% |
| Average order value | INR 5,972 |

## Findings and actions

1. Revenue rose from INR 2,781,385 in 2024 to INR 3,357,954 in 2025 (20.7%). Confirm whether growth persists when comparing equal-length periods; order volume is deliberately higher in the synthetic 2025 scenario.
2. South led revenue (INR 2,074,319); benchmark its channel mix against other regions rather than simply expanding inventory.
3. Technology led gross profit (INR 452,012); Headphones was the top product by gross profit (INR 185,120). Prioritize margin and sell-through together.
4. The 25–30% discount band produced 230 loss-making lines and a gross margin of -5.8%, compared with 26.3% at 0–10%. Pilot tighter discount rules and monitor conversion; this association alone does not establish causation.

## Discount diagnostic

| Discount band | Lines | Revenue | Gross profit | Margin | Loss lines |
|---|---:|---:|---:|---:|---:|
| 0-10% | 857 | INR 3,174,192 | INR 833,332 | 26.3% | 0 |
| 15-20% | 368 | INR 1,182,394 | INR 180,474 | 15.3% | 0 |
| 25-30% | 374 | INR 1,782,754 | INR -104,291 | -5.8% | 230 |

## Validation

CSV arithmetic and foreign keys: passed. Analysis SELECT queries: executed on SQLite-compatible SQL in memory; MySQL import and MySQL-specific DDL were not runtime-tested. PBIP JSON parse, bindings, embedded CSV equality and layout bounds: passed. Power BI Desktop runtime, refresh and DAX execution: not verified.
