# item-screening

Paper + R code on item screening in graphical loglinear Rasch models (algorithm for detecting
local dependence / DIF via graphical models), with a worked example on actinic keratosis (AK)
quality-of-life data. LaTeX manuscript, not a software package.

## Layout
- `article.tex`, `SCREEN_J_manuscript_comparison.tex` — main manuscript(s); `Appendix - *.tex` —
  appendices (AK data example, algorithms, association measures, general item response model,
  multiple testing); `reference.bib` — bibliography.
- `R/` — analysis code: `ak_item_screening.new.R` (current), `New_data_analysis_for_report.R`,
  `README.txt` (notes on the R code). Root also has an older `ak_item_screening.R`,
  `compare_ak_data.R`, `export_ak_csv.R`, `twigg_function_overview.R`/`.md` — check `old/` and
  `CHANGES_SUMMARY.md` before assuming which script is current.
- `ak.csv` / `ak.sas7bdat` / `ak.sav` — the AK example dataset in three formats;
  `ak_data_description.md` documents it.
- `old/` — superseded drafts/scripts, kept for reference only.
- `*.pdf` — reference papers and rendered manuscript/pseudocode outputs.
- `reviewer-comments/` — the reply to the referees. Git ignores this folder because it quotes
  confidential referee reports: keep it there and do not publish it. The letter is
  `response-draft_item-screening.qmd`; render it to PDF with Quarto (`pdf-engine: pdflatex` is set
  in the file). `response-draft_item-screening.html` is the older draft and is superseded.

## Git — two remotes
- `origin` → GitHub (`KarlBangChristensen/item-screening`).
- `overleaf` → the Overleaf project (LaTeX source is co-edited live in Overleaf).
- Pull from `overleaf` before editing `.tex` files — collaborators may have changed them there.
  Merge conflicts between the two remotes on `.tex` files are expected; resolve carefully rather
  than force-pushing over one side.
- Never push to `overleaf` without checking `git status`/`diff` first — an Overleaf push overwrites
  what collaborators see live in the editor.
- Overleaf stores the `.tex` and `.bib` files with LF line endings, as git does here (`core.autocrlf=true`). Build an upload commit with `git add` on a temporary index, not from the raw Windows bytes, or every line will show as changed on Overleaf. Push fast-forward only.

## Conventions
- R scripts are analysis scripts, not a package — no tests; correctness is checked by comparing
  output numbers/figures against the manuscript.
- `.gitignore` is minimal — large generated PDFs/data are tracked; be deliberate about what you add.

## Working across two laptops
- This repo lives on a shared network drive (`H:\`) reachable from both of the user's physical
  locations — it's one working tree, not two clones, so there's no push/pull needed just to switch
  locations. Just start a fresh Claude Code session on whichever laptop is in use.
- Claude's session history and memory are local to each laptop and don't carry over — anything
  durable enough to matter belongs in this file, not in a remembered preference.
- If a previous session ended abruptly (laptop went to sleep mid-write), check for a stale
  `.git/index.lock` before running git commands — it can be left behind and will block commits.
- The `claude` CLI (separate from this desktop app) is installed per-machine, under the Windows
  user profile (`%USERPROFILE%\.local\bin`) — it does **not** come along via the shared `H:\`
  drive. Each laptop needs a one-time setup: run `irm https://claude.ai/install.ps1 | iex` in
  PowerShell, close/reopen PowerShell, then add the install folder to PATH:
  ```powershell
  $currentPath = [Environment]::GetEnvironmentVariable('PATH', 'User')
  [Environment]::SetEnvironmentVariable('PATH', "$currentPath;$env:USERPROFILE\.local\bin", 'User')
  ```
  Close/reopen PowerShell once more and confirm with `claude --version`.

## Current state (as of 21 Dec 2026)
- Response letter: `reviewer-comments/response-draft_item-screening.qmd` (private; not on Overleaf). Its check against the manuscript is `reviewer-comments/overview_letter_vs_manuscript.qmd` (rendered to `.html`). Result for the 55 comments (21 Dec, after the local wording edits of the same day): 49 done, 2 partly (R1.3 re-run, R2.15 script appendix), 0 not done, 3 need Karl's decision or check (G-g, R2.4, R2.5), 1 with no promise (G-f).
- Overleaf head `98a96e8` (21 Dec 2026) holds all manuscript edits of 21 Dec, including the wording edits of the same day (committed locally as `b4ccd6f`). Before that, `b73576b` held the six Methods step heading names. The 21 Dec upload (`5bc84ae`, on top of `1cb52ce`, Figure 2, the Step 5 graph drawn from Table 12) changed `article.tex`, `reference.bib`, `Appendix - algorithms.tex` and `Appendix - AK data example.tex`: Results and Methods step headings use the flow-chart names (Figure 1); step titles in Methods and Appendix D say "Removal" and no longer "spurious evidence"; "survives" is now "confirmed by"; Lauritzen (1996) is added and cited at Step 5; "twigg" is gone. `b73576b` (on top of `5bc84ae`) changed only `article.tex`, for the Methods heading names. The local branch `revision-referee-comments` contains that head (merge commit `fd076bf`). Nothing is pushed to origin. Upload only after Karl's yes.
- Wording edits of 21 Dec (committed as `b4ccd6f`, uploaded as `98a96e8`): changes in `article.tex` and `Appendix - algorithms.tex` (k and "dichotomously coded" defined in 1.1; ordinal scores 0 to M in 1.1.1; start-of-article paragraph on the algorithm; dashed-red convention in the graph box; M1–M3 as a bulleted list; C7 and C9 numbered (6) and (7); legends under three graphs; "elimination" changed to "removal" in spurious-edge wording). The letter and the overview are updated to match; the letter PDF and the overview HTML are re-rendered. Still open: the R1.3 re-run, the R2.15 script appendix (it still names twigg), R2.4, R2.5 and G-g.
- Local LaTeX compiles need a stand-in `listingsutf8.sty`: the TinyTeX install lacks it, and the `tcolorbox [most]` option needs it. A pre-existing error, "There's no line here to end", is reported just after `\maketitle` (title block). Not fixed.
- `.gitignore` differs: the local copy lists `reviewer-comments/`; the Overleaf copy does not.
