param(
    [switch]$Clean
)

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path

if ($Clean) {
    Get-ChildItem -LiteralPath $Root -Recurse -Include *.aux, *.log, *.out, *.toc, *.synctex.gz, *.bbl, *.blg, *.lof, *.lot | Remove-Item -Force
    Write-Host "==> Cleaned auxiliary files" -ForegroundColor Green
}

Push-Location -LiteralPath $Root
try {
    Write-Host "==> Compiling linear_algebra_note ..." -ForegroundColor Green
    xelatex -interaction=nonstopmode main.tex
    if ($LASTEXITCODE -ne 0) {
        Write-Host "    Warnings during compilation" -ForegroundColor Yellow
    }
    xelatex -interaction=nonstopmode main.tex
    xelatex -interaction=nonstopmode main.tex
    Write-Host "    -> main.pdf" -ForegroundColor Cyan
} finally {
    Pop-Location
}
