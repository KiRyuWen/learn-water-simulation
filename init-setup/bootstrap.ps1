# For a freshly reset PC: gets portable Git, clones the repo to the Desktop, installs the tools.
# Keep this file ASCII (see setup.ps1).
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

    $repo = 'https://github.com/KiRyuWen/learn-water-simulation.git'
    $dest = Join-Path ([Environment]::GetFolderPath('Desktop')) 'learn-water-simulation'
    # Overrides, used for testing.
    if ($env:WATER_REPO) { $repo = $env:WATER_REPO }
    if ($env:WATER_DEST) { $dest = $env:WATER_DEST }

    if (Test-Path $dest) { throw "$dest already exists. Run init-setup\setup.cmd inside it instead." }

    # Same version and hash as in setup.ps1.
    $url = 'https://github.com/git-for-windows/git/releases/download/v2.56.1.windows.2/MinGit-2.56.1.2-64-bit.zip'
    $sha = 'e9a9cad9be796c049d2bf709aadb728d85615011675b8e0c67548bda66f30d28'
    $tmp = Join-Path $env:TEMP ('water-git-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory "$tmp\git" | Out-Null
    try {
        Write-Host '[get]  git'
        Invoke-WebRequest $url -OutFile "$tmp\git.zip" -UseBasicParsing
        if ((Get-FileHash "$tmp\git.zip" -Algorithm SHA256).Hash -ne $sha) { throw 'git: SHA-256 mismatch' }
        & "$env:SystemRoot\System32\tar.exe" -xf "$tmp\git.zip" -C "$tmp\git"
        if ($LASTEXITCODE) { throw 'git: extraction failed' }

        & "$tmp\git\cmd\git.exe" clone $repo $dest
        if ($LASTEXITCODE) { throw 'git clone failed' }

        # Reuse the Git we just downloaded.
        New-Item -ItemType Directory -Force "$dest\.tools" | Out-Null
        Move-Item "$tmp\git" "$dest\.tools\git"
    } finally {
        Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }

    if ($env:WATER_ONLY) { & "$dest\init-setup\setup.cmd" -Only $env:WATER_ONLY } else { & "$dest\init-setup\setup.cmd" }
    if ($LASTEXITCODE) { throw 'setup failed' }
    Write-Host "Ready: $dest  (open init-setup\dev.cmd to start)"
}
