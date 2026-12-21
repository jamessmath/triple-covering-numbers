# A proposed formula for triple covering numbers and projective-plane links in Schönheim-tight coverings

**James Sealtiel** · Independent Researcher, New York, USA · 21 December 2026

[Read the research draft (PDF)](journal.pdf) · [LaTeX source](journal.tex) · [References](refs.bib)

**Status — proposed proof, open for independent review.** AI systems developed the arguments under the author's direction. The author has not independently verified the mathematics. There has been no independent human peer review.

## The question

How many groups of 21 people are needed to ensure that every triple among 84 people appears together in at least one group? A construction with 85 groups exists. This draft argues that 84 cannot suffice and proposes a formula covering infinitely many instances.

For a prime power $q\ge 4$, put $r=q^2+q+1$. The proposed formula is

$$C(qr,r,3)=qr+1.$$

The argument studies the geometry forced by equality in the counting bound. Section 4 classifies the smallest sets in each link, including separate arguments for small orders. Section 6 compares different links to derive a contradiction. Feedback on those steps is particularly welcome. Please cite a section and the specific inference when reporting a potential gap.
## Reproduce the results

Download and extract [the full package](triple-covering-numbers.zip) for scripts, checksums and reference outputs.

Use Python 3 with SymPy (tested with Python 3.12.16 and SymPy 1.14.0). Run with assertions enabled. From the extracted directory run each command separately.

```sh
sha256sum -c SHA256SUMS
python scripts/diagonal_candidate_symbolic_check.py
python scripts/q546_threshold_margins.py
python scripts/h_large_weighted_thresholds.py
python scripts/concentrated_extras_examples.py
pdflatex -no-shell-escape -halt-on-error journal.tex
pdflatex -no-shell-escape -halt-on-error journal.tex
```

Check the manifest before rebuilding. PDF bytes can change with the TeX installation and timestamp. The bibliography is embedded in journal.tex. The companion refs.bib is for convenience. The last Python script writes concentrated_extras_examples.json into the working directory.

The checking scripts test selected identities, examples and inequalities. They do not certify the proof. The reference outputs in the extracted checks folder include both the original large-order estimates and the separate checks for small orders. The column labelled “prev” is historical input. The “cov” column corresponds to the covariance table in the manuscript.
## Human contribution and AI use

James Sealtiel directed the project, selected research priorities and
set the scope of the manuscript. ChatGPT (Astra) and Muse developed
the proposed mathematical arguments, including the central proof
and the small-order cases. These systems also drafted the text,
generated the checking scripts, searched the literature and reviewed
the arguments. The author has not independently verified the proofs.
The computational checks cover selected identities, inequalities and
examples. They do not establish the full theorem. No independent
human peer review has taken place. The results are presented for
critical examination.
