# Runs the module tests. Dependencies are looked for in -Deps, else beside the
# repository (as CI checks them out). The client test starts tests/fake_server.tg on a
# free port; it never talks to a real adb server.
param([string]$Deps = '')

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
if (-not $Deps) { $Deps = Split-Path $root -Parent }
$daomai = if ($env:DAOMAI) { $env:DAOMAI } else { 'daomai' }
$work = Join-Path $root 'work/test'
if (Test-Path $work) { Remove-Item -Recurse -Force $work }
New-Item -ItemType Directory -Force $work | Out-Null

$paths = @('--path', $root)
foreach ($name in 'tigr_bytesutil', 'tigr_net', 'tigr_fs', 'tigr_win32') {
    $folder = Join-Path $Deps $name
    if (-not (Test-Path $folder)) { Write-Host "missing dependency folder $folder"; exit 1 }
    $paths += '--path', $folder
}

$out = & $daomai run @paths (Join-Path $root 'tests/test_hostproto.tg')
$out
if ($LASTEXITCODE -ne 0 -or -not ($out -contains 'ALL_OK: True')) { Write-Host 'test_hostproto failed'; exit 1 }

if ($PSVersionTable.PSEdition -eq 'Core' -and -not $IsWindows) {
    Write-Host 'client tests skipped: adbclient is Windows only'
    exit 0
}

$suffix = '.exe'
foreach ($name in 'fake_server', 'test_client') {
    & $daomai build (Join-Path $root "tests/$name.tg") -o (Join-Path $work "$name$suffix") @paths --mem-stats
    if ($LASTEXITCODE -ne 0) { Write-Host "cannot build $name"; exit 1 }
}

$portFile = Join-Path $work 'port.txt'
$server = Start-Process -FilePath (Join-Path $work "fake_server$suffix") -ArgumentList "`"$portFile`"" -PassThru -NoNewWindow -RedirectStandardOutput (Join-Path $work 'server.out') -RedirectStandardError (Join-Path $work 'server.err')
try {
    for ($i = 0; $i -lt 200; $i++) {
        if ((Test-Path $portFile) -and (Get-Content $portFile -Raw)) { break }
        Start-Sleep -Milliseconds 50
    }
    $port = [int](Get-Content $portFile -Raw)
    $scratch = Join-Path $work 'files'
    & (Join-Path $work "test_client$suffix") $port $scratch
    $status = $LASTEXITCODE
} finally {
    if (-not $server.WaitForExit(10000)) { $server.Kill() }
}
if ($status -ne 0) { exit 1 }
exit 0
