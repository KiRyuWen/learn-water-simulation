# Installs portable, pinned tools into <repo>/.tools. Nothing is installed system-wide.
#   setup.cmd              install everything
#   setup.cmd -Only git    install selected tools only
# Keep this file ASCII: Windows PowerShell 5.1 misreads UTF-8 without a BOM.
param([string[]]$Only)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # the progress bar makes downloads very slow
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$root  = Split-Path -Parent $PSScriptRoot
$tools = Join-Path $root '.tools'

# Exe = file that must exist once the tool is installed (relative to .tools/<Name>).
# Strip = leading folders to drop from the archive.
$manifest = @(
    @{ Name = 'git'; Exe = 'cmd\git.exe'; Strip = 0
       Url  = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2/MinGit-2.56.1.2-64-bit.zip'
       Sha  = 'e9a9cad9be796c049d2bf709aadb728d85615011675b8e0c67548bda66f30d28' }
    @{ Name = 'cmake'; Exe = 'bin\cmake.exe'; Strip = 1
       Url  = 'https://github.com/Kitware/CMake/releases/download/v4.5.2/cmake-4.5.2-windows-x86_64.zip'
       Sha  = '146cb18047db605762c0ac1297fc52236d6d03ac0b866a40bbd680534d96d01d' }
    @{ Name = 'ninja'; Exe = 'ninja.exe'; Strip = 0
       Url  = 'https://github.com/ninja-build/ninja/releases/download/v1.13.2/ninja-win.zip'
       Sha  = '07fc8261b42b20e71d1720b39068c2e14ffcee6396b76fb7a795fb460b78dc65' }
    @{ Name = 'w64devkit'; Exe = 'bin\g++.exe'; Strip = 1
       Url  = 'https://github.com/skeeto/w64devkit/releases/download/v2.12.1/w64devkit-x64-2.12.1.7z.exe'
       Sha  = '4b83a2d99084cd47a63d7845cfcf6cb21423a2b941ef59f7b17d152d82e3333a' }
)

function Install-Tool($t) {
    $dest = Join-Path $tools $t.Name
    if (Test-Path (Join-Path $dest $t.Exe)) { Write-Host "[ok]   $($t.Name)"; return }

    Write-Host "[get]  $($t.Name)  $($t.Url)"
    $work = Join-Path $tools "_tmp_$($t.Name)"
    if (Test-Path $work) { Remove-Item $work -Recurse -Force }
    $out = Join-Path $work 'out'
    New-Item -ItemType Directory -Force $out | Out-Null

    $file = Join-Path $work (Split-Path $t.Url -Leaf)
    Invoke-WebRequest $t.Url -OutFile $file -UseBasicParsing
    $actual = (Get-FileHash $file -Algorithm SHA256).Hash
    if ($actual -ne $t.Sha) { throw "$($t.Name): SHA-256 mismatch, refusing to use it (got $actual)" }

    if ($file.EndsWith('.zip')) {
        & "$env:SystemRoot\System32\tar.exe" -xf $file -C $out
        if ($LASTEXITCODE) { throw "$($t.Name): extraction failed" }
    } else {
        # Self-extracting 7-Zip archive.
        $p = Start-Process $file -ArgumentList '-y', "-o`"$out`"" -Wait -PassThru
        if ($p.ExitCode) { throw "$($t.Name): extraction failed" }
    }

    $src = $out
    for ($i = 0; $i -lt $t.Strip; $i++) {
        $src = (Get-ChildItem $src -Directory | Select-Object -First 1).FullName
    }
    if (-not (Test-Path (Join-Path $src $t.Exe))) { throw "$($t.Name): $($t.Exe) not found in archive" }
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
    Move-Item $src $dest
    Remove-Item $work -Recurse -Force
    Write-Host "[done] $($t.Name)"
}

if ($Only) {
    $unknown = $Only | Where-Object { $_ -notin $manifest.Name }
    if ($unknown) { throw "Unknown tool: $($unknown -join ', ')" }
}
foreach ($t in $manifest) {
    if (-not $Only -or $t.Name -in $Only) { Install-Tool $t }
}

# Settings live in the portable Git's own config, not in the PC's user profile.
$git = Join-Path $tools 'git\cmd\git.exe'
if (Test-Path $git) {
    # Keep the GitHub login inside .tools so logout.cmd can wipe it (shared PC).
    $cred = (Join-Path $tools 'credentials') -replace '\\', '/'
    $settings = [ordered]@{
        'credential.helper'          = 'manager'
        'credential.credentialStore' = 'dpapi'
        'credential.dpapiStorePath'  = $cred
        'init.defaultBranch'         = 'main'
        # Repo owner's identity; the noreply address keeps the real email private.
        'user.name'                  = 'KiRyuWen'
        'user.email'                 = '69204026+KiRyuWen@users.noreply.github.com'
    }
    foreach ($k in $settings.Keys) {
        & $git config --system --replace-all $k $settings[$k]
        if ($LASTEXITCODE) { throw "git config failed: $k" }
    }
}
Write-Host 'Setup finished.'
