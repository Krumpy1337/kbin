$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$k = "$env:LOCALAPPDATA\Programs\K\bin\k.exe"
$outDir = Join-Path $root 'dist\pkgs'
$srvDir = 'C:\Users\cjcot\Documents\KrumpyOS\tools\kpkg-server\pkgs'

New-Item -ItemType Directory -Force -Path $outDir | Out-Null
New-Item -ItemType Directory -Force -Path $srvDir | Out-Null

$pkgs = @(
    @{ name = 'hello';  src = 'packages\hello.k';      desc = 'ELF64  hello world binary (/bin/hello)' },
    @{ name = 'fib';    src = 'packages\fib.k';        desc = 'ELF64  fibonacci(40) benchmark (/bin/fib)' },
    @{ name = 'kfetch'; src = 'packages\kfetch_bin.k'; desc = 'ELF64  Ring-3 system info (/bin/kfetch)' },
    @{ name = 'kcalc';  src = 'packages\kcalc.k';      desc = 'ELF64  integer calculator (/bin/kcalc)' }
)

$indexLines = @()
Push-Location $root
try {
    foreach ($p in $pkgs) {
        $dst = Join-Path $outDir $p.name
        & $k build $p.src -o $dst
        if ($LASTEXITCODE -ne 0) { throw "build failed for $($p.name)" }
        Copy-Item $dst (Join-Path $srvDir $p.name) -Force
        $sz = (Get-Item $dst).Length
        Write-Host "Built $($p.name): $sz bytes"
        $indexLines += "$($p.name.PadRight(8)) $($p.desc) [$sz B]"
    }
    $idxText = ($indexLines -join "`n") + "`n"
    [IO.File]::WriteAllText((Join-Path $root 'dist\index.txt'), $idxText)
    [IO.File]::WriteAllText('C:\Users\cjcot\Documents\KrumpyOS\tools\kpkg-server\index.txt', $idxText)
} finally {
    Pop-Location
}
