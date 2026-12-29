# A proposed formula for triple covering numbers and projective-plane links in Schönheim-tight coverings

**James Sealtiel** · Independent Researcher, New York, USA · 21 December 2026

[Read the research draft (PDF)](journal.pdf) · [LaTeX source](journal.tex) · [References](refs.bib)

## Lean 4 proof of Theorem 1.4 · 29 December 2026

[Complete Lean source ZIP](Theorem-1.4-Lean.zip) · [Final theorem statements](Final.lean) · [Axiom audit](AXIOM_AUDIT.txt) · [Checksums](LEAN-SHA256SUMS.txt)

Lean 4.19.0 verifies both statements of Theorem 1.4. Write $r=q^2+q+1$.

- For every integer $q \ge 4$, $C(qr,r,3) \ge qr+1$.
- For every prime power $q \ge 4$, $C(qr,r,3)=qr+1$.

For example, $C(84,21,3)=85$. At $q=6$ the result gives only $C(258,43,3) \ge 259$. The proof needs no assumption about the existence of a plane of order six.

The [original December 21 draft](https://github.com/jamessmath/triple-covering-numbers/tree/e90bbe2ef08b114b73a522d3e06e0f7531894ee9) is preserved. The formalization covers Theorem 1.4 and its dependencies. Other structural claims in the draft remain open to independent review. No human peer review is claimed.

### Rebuild the formal proof

On Linux with elan, Git, Python 3 and standard build utilities, download the Lean ZIP above and run

```bash
unzip Theorem-1.4-Lean.zip
cd Theorem-1.4-Lean
bash rebuild_verified.sh
```

The ZIP contains all imports needed by `Final.lean` and pins the Mathlib revision. The script fetches dependencies and builds the proof from source. The final declarations `DotLean002.C_triple_lower` and `DotLean002.C_triple_exact` use only `propext`, `Classical.choice` and `Quot.sound`.

### Related work

Luiz Bizzio’s [Theorem 1.2, version 2](https://doi.org/10.5281/zenodo.25701919) gives a different proof and includes $q=3$. See also the separate [Lean proof of C(120,40,4) = 121](https://github.com/jamessmath/exact-covering-C120-40-4).

## The question

How many groups of 21 people are needed to ensure that every triple among 84 people appears together in at least one group? A construction with 85 groups exists. Theorem 1.4 rules out 84 and gives a formula covering infinitely many instances.

For a prime power $q\ge 4$, put $r=q^2+q+1$. The formula is

$$C(qr,r,3)=qr+1.$$

The argument studies the geometry forced by equality in the counting bound. Section 4 classifies the smallest sets in each link, including separate arguments for small orders. Section 6 compares different links to derive a contradiction. Feedback on those steps is particularly welcome. Please cite a section and the specific inference when reporting a potential gap.

## Reproduce the original manuscript checks

Download and extract [the original manuscript package](triple-covering-numbers.zip) for scripts, checksums and reference outputs.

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
The original Python checks cover selected identities, inequalities and
examples. They do not establish the full theorem. No independent
human peer review has taken place. The results are presented for
critical examination.


Dot, an AI assistant, developed the Lean formalization and ran a clean build. ChatGPT helped check the source against the build records and prepare this update.
