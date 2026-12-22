# How we ran the revision round: notes for the next review

* Written 18 Dec 2026, after the resubmission of the Rasch item-fit paper (H:\\item-screening). Use this as the recipe for the next round with the same set-up: two referee reports as PDF, the files in the project folder, and the manuscript on Overleaf. When you start a new round, upload this file together with the two reports, and say which paper it is, which Overleaf project it lives in, and which file is the submitted version. Then start with section 2.

## 1\. The set-up

* **Referee reports.** Two PDFs in the project folder (subfolder "reviewer-comments"). They are confidential and listed in `.gitignore`. Never commit them, upload them to a public place, quote them in public files, or try to work out who the reviewers are.
* **Submitted manuscript.** `main.tex` is the record of what was sent. Do not change it unless Karl asks. All revisions go into a working copy, `revised.tex`. Appendices are separate files (`Appendix-\\\*.tex`) that `revised.tex` pulls in.
* **Response letter.** `response-letter.qmd`, one entry per reviewer point (R1.1, R1.2, ... R2.10). Each entry gives the reviewer's point, then "Response." The letter is rendered to HTML and to PDF.
* **Overleaf.** The same files are on Overleaf, and Karl edits there too. The main document on Overleaf is `main.tex`. Do not change which file is the main document without a decision by Karl.
* **Scratch folder.** Compile in the session's scratch folder, not in H:. LaTeX and Quarto fail on the long network paths. Copy the finished PDF back into H:\\item-screening.

## 2\. Start of the round

1. Read both reports in full. Make a numbered list (R1.1 ..., R2.1 ...) and give each point its own entry in the letter, in the order of the reports. Keep the reviewer's words in each entry.
2. Before editing anything, check that the local files and Overleaf agree. Pull Karl's online edits first (section 4). If he has edited, merge his changes into the local copy and keep his wording.
3. Make or update `revised.tex` from the current Overleaf copy, not from an old local copy.
4. Write the status in `CLAUDE.md`: the date, what is done, what is open, and the fingerprints of the files on Overleaf (section 4).

## 3\. Working point by point

* For each point, change `revised.tex` or an appendix file, then add or edit the response in the letter. Note the line numbers in the status.
* Use Karl's own sentences where he gave them. Where I drafted the text, say so and mark it for him to check. Do not describe a change as made until it is in `revised.tex`.
* Cross-references between responses (for example "see R2.6") go through anchors in the letter, so they can be followed in the HTML.
* Every claim in a response must be true of the revised text. Check each one against the text before the round ends. In this round we found one gap: a response said the purpose had been stated more clearly, but the sentence was not yet in the manuscript.
* Keep study-design wording precise. For example, "same design" rather than "matched".
* Open decisions for Karl go into `CLAUDE.md` as a list. Do not settle statistical choices yourself. Give the options and a recommendation.

## 4\. Overleaf: how syncing worked

* Overleaf is read and changed through Claude in Chrome, in Karl's own Chrome, where he is logged in to Overleaf.
* Proof that two copies are the same: a fingerprint of each file, made of (a) the number of lines, (b) the length in UTF-16 code units, and (c) an FNV-1a hash of the text with line endings converted to LF. Record the three numbers in `CLAUDE.md` after every check or upload.
* To read the fingerprint of the open Overleaf file, run this in the Overleaf tab (JavaScript tool):

```
(() => { const fnv = s => { let h = 0x811c9dc5; for (let k = 0; k < s.length; k++) { const c = s.charCodeAt(k); for (const b of \\\[c \\\& 0xff, c >> 8]) { h ^= b; h = Math.imul(h, 0x01000193) >>> 0; } } return h.toString(16).padStart(8, '0'); }; const t = document.querySelector('.cm-content').cmView.view.state.doc.toString().replace(/\\\\r\\\\n/g, '\\\\n'); return JSON.stringify({ lines: t.split('\\\\n').length, units: t.length, fnv: fnv(t) }); })()
```

* Some output is blocked by the browser tool when it contains certain text. If that happens, read the text in slices.
* To find the lines that differ, hash each line the same way and compare the two lists.
* **Before any upload**, read the Overleaf copy and check that it still matches the last recorded fingerprint. If it does not, someone edited it online. Pull those edits and reconcile them first. Never overwrite a file that has changed since the last check.
* **Upload only after Karl says yes in this chat.** In Overleaf, use the file tree's Add (+) menu, then Upload, choose the file, and press Overwrite for an existing file. A new file (for example a new appendix file) is uploaded the same way.
* After an upload, Overleaf shows "Document Updated Externally" in the open tab. This is expected. Reload the page, read the fingerprint again, and check it against the local file.
* Overleaf keeps earlier versions under History (top right of the editor). That is the way back if something was overwritten.
* Close the Chrome tabs opened for the work when you are done.
* "Sync with Overleaf" means: pull first, then upload the pending local changes once Karl has said yes.

## 5\. Compiling and rendering

* Compile `revised.tex`, with its appendix files, `biblio.bib` and the figures, in the scratch folder using TinyTeX (latexmk). Check that there are no undefined references, note the page count, and check the appendix letters (A, B, C, ...).
* Copy `revised.pdf` back to H:\\item-screening and check the copy with `cmp`. Check again at the end of the session. Once, the copied letter PDF disappeared from H:\\item-screening after a successful copy and had to be copied again.
* **Letter HTML.** Render `response-letter.qmd` in H:\\item-screening with Quarto (self-contained HTML). Open it in Chrome with Start-Process, not in the file pane.
* **Letter PDF.** Render from a scratch copy of the `.qmd` with a PDF header: xelatex and Times New Roman, so that the Greek letter χ shows. The `.qmd` in H:\\item-screening stays unchanged. Re-render after every change to the letter.

## 6\. Problems we had and what fixed them

* **Text added to the submitted file on Overleaf by mistake** (Karl, 18 Dec). We found it by comparing the Overleaf `main.tex` line by line with the local submitted file. The changed sentences were moved into `revised.tex` at the matching paragraphs and removed from `main.tex`. Check afterwards that the submitted file still matches its git version.
* **Two appendices blocks.** The LaTeX appendix package restarts the letters in each block, so the first appendix of the second block printed as "A". Use one block for all appendices, with each appendix in its own file.
* **Lost space.** The edit tool once joined two sentences ("package.Again"). After edits, search for joined words.
* **Line endings.** `revised.tex` uses Windows line endings (CRLF). Keep them, and compare line counts after edits.
* **Bibliography (apacite).** Names and acronyms need braces. Page ranges need an en dash. The issue number prints only from the `number` field. `@Manual` and `@inproceedings` add extra text. Check the printed list, not only the `.bib` file.
* **Data files for reviewers.** If a reviewer cannot read a data file, test it with the app's own upload code before replying.

## 7\. Who decides what

* **Karl decides:** the wording of responses, whether a change is made, which file is the main document on Overleaf, what goes to a public place (GitHub, Overleaf), and what is resubmitted.
* **I do:** the file work, the checks, the renders, the status notes, and a list of open points with options.
* **Nothing** goes to Overleaf, GitHub or an e-mail without a clear yes in the chat.

## 8\. Wrap-up checklist

* \[ ] `revised.tex` and the appendix files match the Overleaf copy, with the fingerprints recorded in `CLAUDE.md`
* \[ ] `revised.pdf` recompiled from the final `revised.tex`; page count and appendix letters checked
* \[ ] Letter HTML and PDF re-rendered after the last change; both files exist in H:\\item-screening
* 
* \[ ] Every claim in a response checked against the revised text
* \[ ] Open points for Karl listed in `CLAUDE.md`
* \[ ] Chrome tabs closed; reviewer PDFs not committed; nothing pushed without a request

