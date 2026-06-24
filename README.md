# Linear Algebra Notes

OCR-recognized and LaTeX-formatted linear algebra textbook (chapters 1-7 + appendix).

## Pipeline

```
Screenshots (235 PNG) → GLM-OCR (concurrency 2) → DeepSeek V4 Flash (concurrency 16) → 44 section .tex files
```

## Structure

```
linear_algebra_note/
├── linear_algebra.sty        # Shared style file
├── main.tex                  # Single-document source (includes all sections)
├── build.ps1                 # Build script
├── main.pdf                  # Compiled book (208 pages)
├── 01-Linear_Equations/      # 第1章 线性方程组
├── 02-Sets_and_Maps/         # 第2章 集合与映射
├── 03-Matrices/              # 第3章 矩阵
├── 04-Determinants/          # 第4章 行列式
├── 05-Groups_Rings_Fields/   # 第5章 群、环、域
├── 06-Complex_Numbers_Polynomials/  # 第6章 复数和多项式
├── 07-Polynomial_Roots/      # 第7章 多项式的根
└── 08-Appendix/              # 附录、参考文献、索引
```

## Build

```powershell
.\build.ps1          # Compile (2 passes for cross-references)
.\build.ps1 -Clean   # Clean aux files then compile
```

Requires: TeX Live 2025+ with `ctex`, `xelatex`.

## Notes

- Source images are cropped screenshots in `../screenshots/` (960×1350)
- OCR by GLM-OCR, proofreading by DeepSeek V4 Flash
- Some manual LaTeX fixes remain (see errors in compilation output)
