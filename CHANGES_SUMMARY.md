# Manuscript sync summary — through 2026-09-14

GitHub and Overleaf are now fully synced (both at commit `6e88617`). This covers everything that happened since the last sync point (`ee279bb`, "Restrict main text to dichotomous items") — 20 commits from three contributors: **Karl** (local R work + Overleaf), **Andreas Jensen** (coauthor, editing directly on Overleaf), and inline replies signed **"STK"** (Sebastian Kvist) answering Andreas's queries in the text itself.

## 1. Structural changes to the manuscript

- **Section renamed:** "Item Screening" → **"Methods"** (label `sec:it_sec` kept, so all cross-references still work).
- **New "Results" section**, replacing the old inline SPADI example. It now presents a **new primary worked example: the Actinic Keratosis Quality of Life (AKQoL) data** (99 respondents, 10 items, 2 covariates — sex and age), walked through Steps 1–6 with real numbers and tables.
- **The SPADI worked example was demoted to an appendix only** (`sec:AppSPADI`) — it's no longer in the main text at all.
- **The "Conclusion" section (including "Beyond twigg") was removed** during Karl's merge on 9/11 ("taking Overleaf's article.tex as base"). The manuscript now ends at Discussion → bibliography → appendices.
- **Monte Carlo p-values removed, then reopened:** Karl's `a09ae0d` commit deleted the Monte Carlo conditional-independence algorithm and switched all prose to asymptotic p-values only, "for consistency and reproducibility." STK's later edits to the `twigg` package apparently reintroduced a Monte Carlo *option*, prompting a new, still-open TODO at `article.tex:696` asking whether the manuscript should standardize on asymptotic p-values despite MC being available again.
- **Appendix relabeling:** `sec:App1` → `sec:App-gamma` (now titled "Association measures" directly in the `\section{}` wrapper rather than via an inner `\section*{}`), `sec:AppB` → `sec:App-multiple-testing`.
- **Duplicate label fixed:** `eq:also-sufficient` (used twice) split into `eq:also-sufficient` and `eq:also-sufficient-example`.

## 2. Content tightened to match "SCREEN J" pseudocode

Three commits (`0f01726`, `bc43d28`, plus Andreas's `330511f`) shortened the Step 3–6 prose so it tracks the original DIGRAM SCREEN J Pascal pseudocode more closely, while keeping the worked examples and formal test statements intact.

## 3. New standalone technical note: DIGRAM SCREEN J comparison

**`SCREEN_J_manuscript_comparison.tex`** (1,242 lines, compiles standalone — not `\input` into `article.tex`) is a detailed, source-referenced comparison of the manuscript's six-step procedure against the original Pascal DIGRAM SCREEN J implementation. Its abstract lists confirmed differences in: local-dependence priorities, updating of candidate sets, DIF purification, test statistics, score-effect selection, and the scope of subsequent graph checks. This is the basis for most of the coauthor TODOs below.

## 4. Coauthor TODOs (`\coauthortodo{}` margin notes)

17 total, inserted by Andreas and answered inline (in blue) by STK where resolved.

### Resolved (10) — STK has replied inline
| Location | Topic |
|---|---|
| `article.tex:142` | IRF should be increasing in $\theta$ when $Y_j=1$ (dichotomous model) — fixed |
| `article.tex:187` | Example indices — fixed |
| `article.tex:268` | A stray fifth "evidence list" was listed but never used — removed |
| `article.tex:490` | Notation fixed: should be $\text{SOURCE}(C_A)$/$\text{SOURCE}(C_B)$ |
| `article.tex:505` | Degenerate-test concern — addressed (see Andreas/STK email 9/13) |
| `article.tex:524` | Step 6 example graph updated to match the stated rule and Table 6 |
| `article.tex:577` | DIF threshold: `twigg` was reporting the wrong adjusted-$p$ column (`padj.BH` instead of `your.adjusted.p`) — table values corrected |
| `article.tex:680` | Step 6 repeated-DIF-test $p$-values — updated `step6_check_gllrm()` now gives correct values under `p_value_method = "asymptotic"` |
| `article.tex:714` | Subscore count should exclude the empty subset ($2^{k-1}-1$) — Andreas's correction accepted |
| `Appendix - multiple testing.tex:5` | $p$-value ordering should use $\leq$ (ties allowed) — confirmed, `twigg` uses `stats::p.adjust(method="BH")` which handles ties |

### Still open (7)
| Location | Topic |
|---|---|
| `article.tex:167` | Are $\lambda_{ij}$, $\delta_{il}$ interaction coefficients or binary indicators? Needs clarification. |
| `article.tex:696` | **(STK)** Monte Carlo p-values are back as an option in `twigg` — should the manuscript be updated for consistency? |
| `Appendix - algorithms.tex:64` | Partial-$\gamma$ algorithm returns only $\gamma$, but later steps need $p$-values — variance estimate/tail calc undocumented; DIGRAM equivalence unverified |
| `Appendix - algorithms.tex:115` | Zero-weight strata make the weighted partial-$\gamma$ formula undefined ($0\cdot\text{NA}$) — needs a convention |
| `Appendix - algorithms.tex:185` | Two significant directions of opposite sign fall into no evidence list — undefined behavior in the LD elimination algorithm |
| `Appendix - association measures.tex:8` | Index collision (item vs. stratum) and a $0(0/0)$ term when $C_l+D_l=0$ |
| `Appendix - general item response model.tex:21` | Reconcile $\alpha_i$ vs. category-specific $\alpha_{iy_i}$; distinguish counts $n_L,n_G$ from collections $L,G$ |

## 5. New supporting files (R analysis pipeline for the AK data)

All added by Karl's local session on 9/11, running the `twigg` package's six-step procedure on the new AK dataset:

- `ak_item_screening.R` — runs the full six-step screening on the AK data
- `compare_ak_data.R`, `export_ak_csv.R` — read/reconcile `ak.sav` and `ak.sas7bdat`, export `ak.csv`
- `ak.csv`, `ak.sav`, `ak.sas7bdat` — the AK dataset in three formats
- `ak_data_description.md` — generated data dictionary
- `twigg_function_overview.R` / `.md` — auto-generated overview of all exported `twigg` functions and bundled toy datasets
- `R/New_data_analysis_for_report.R`, `R/README.txt`, `R.zip` — extracted `twigg` install instructions and SPADI analysis script
- **`Appendix - AK data example.tex`** — ⚠️ **written but never wired into `article.tex`** (no `\input`, no `\begin{appendices}` block references it). It appears to have been superseded by inlining the AK example directly into the new "Results" section instead. This file is currently orphaned — let me know if you want it deleted or actually included as an appendix.

## 6. Bibliography

One new reference added: `north-2002` (Monte Carlo methods, cited as an alternative to asymptotic $p$-values).

## 7. Other new files present locally but **not tracked in git** (unchanged from before — flagging again since more have appeared)

- `SCREEN_J_PSEUDOCODE.pdf` — likely the DIGRAM SCREEN J reference used for §3 above
- `bjd12036_sm_datas1.doc` — a supplementary-materials file (possibly the AKQoL paper's supplement)
- `item-screening.pdf` — looks like a locally-compiled build output, not a source file

These were left untracked consistent with the earlier decision not to commit the 2011 reference PDF. Let me know if any should be added to the repo.

## 8. Compile status

Recompiled on Overleaf after the merge: **0 errors, 0 warnings**, 15 info-level overfull/underfull-hbox notices (routine, from the new wide result tables — not a problem).

## 9. What I did in this session

1. Fetched and fast-forward merged 8 new Overleaf commits into the local repo (no conflicts).
2. Added `.gitignore` (had been created locally but never committed) and committed it.
3. Pushed the merged history to both Overleaf and GitHub — both remotes now at `6e88617`.
4. Recompiled on Overleaf to confirm the merged manuscript still builds cleanly.
5. Wrote this summary.

I did not touch any of the open coauthor TODOs or the orphaned AK appendix file — those are content/editorial decisions for you and Andreas.
