# Requires Windows PowerShell 5.1+ or PowerShell 7+.
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)
$OutputEncoding = [Console]::OutputEncoding
$ErrorActionPreference = 'Stop'

function ConvertFrom-EscapedUnicode {
    param([string]$Text)
    return [regex]::Unescape($Text)
}

function Install-Skill {
    param([string]$Source, [string]$Destination, [string]$Stamp)
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Destination) | Out-Null
    if (Test-Path -LiteralPath $Destination) {
        Move-Item -LiteralPath $Destination -Destination "$Destination.bak-$Stamp"
    }
    Copy-Item -LiteralPath $Source -Destination $Destination -Recurse -Force
}

function Test-InstalledApp {
    param([string[]]$Candidates)
    foreach ($candidate in $Candidates) {
        if ($candidate -and (Test-Path -LiteralPath $candidate)) { return $true }
    }
    return $false
}

function Main {
    $homeDir = if ($env:USERPROFILE) { $env:USERPROFILE } elseif ($HOME) { $HOME } else { [Environment]::GetFolderPath('UserProfile') }
    $installDir = Join-Path $homeDir 'second-brain-generator'
    $claudeSkill = Join-Path $homeDir '.claude\skills\second-brain-generator'
    $codexSkill = Join-Path $homeDir '.agents\skills\second-brain-generator'

    if ($env:SBG_UNINSTALL -eq '1') {
        @($claudeSkill, $codexSkill, $installDir) | ForEach-Object {
            if (Test-Path -LiteralPath $_) { Remove-Item -LiteralPath $_ -Recurse -Force }
        }
        Write-Output (ConvertFrom-EscapedUnicode '\u0110\u00e3 g\u1ee1 Second Brain Generator. C\u00e1c th\u01b0 m\u1ee5c .bak c\u0169 kh\u00f4ng b\u1ecb \u0111\u1ee5ng t\u1edbi.')
        return
    }

    $tempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("second-brain-generator-" + [Guid]::NewGuid().ToString('N'))
    try {
        New-Item -ItemType Directory -Force -Path $tempDir | Out-Null
        $archiveFile = Join-Path $tempDir 'repo.zip'
        if ($env:SBG_ZIP_URL) {
            $archiveUrl = $env:SBG_ZIP_URL
        } elseif ($env:SBG_REF) {
            $archiveUrl = "https://github.com/samnguyen80/second-brain-generator/archive/$($env:SBG_REF).zip"
        } else {
            $archiveUrl = 'https://github.com/samnguyen80/second-brain-generator/archive/refs/heads/main.zip'
        }
        Write-Output (ConvertFrom-EscapedUnicode '\u0110ang t\u1ea3i Second Brain Generator...')
        try {
            Invoke-WebRequest -UseBasicParsing -Uri $archiveUrl -OutFile $archiveFile
        } catch {
            throw "$(ConvertFrom-EscapedUnicode 'Kh\u00f4ng t\u1ea3i \u0111\u01b0\u1ee3c g\u00f3i t\u1eeb: ')$archiveUrl. $($_.Exception.Message)"
        }
        $unpacked = Join-Path $tempDir 'unpacked'
        try {
            Expand-Archive -LiteralPath $archiveFile -DestinationPath $unpacked -Force
        } catch {
            throw "$(ConvertFrom-EscapedUnicode 'Kh\u00f4ng gi\u1ea3i n\u00e9n \u0111\u01b0\u1ee3c g\u00f3i t\u1ea3i v\u1ec1. H\u00e3y ki\u1ec3m tra m\u1ea1ng ho\u1eb7c SBG_ZIP_URL. ')$($_.Exception.Message)"
        }
        $repoDir = Get-ChildItem -LiteralPath $unpacked -Directory | Select-Object -First 1
        if (-not $repoDir -or -not (Test-Path -LiteralPath (Join-Path $repoDir.FullName 'skills\second-brain-generator'))) {
            throw (ConvertFrom-EscapedUnicode 'G\u00f3i t\u1ea3i v\u1ec1 kh\u00f4ng c\u00f3 skills\second-brain-generator. H\u00e3y ki\u1ec3m tra SBG_REF ho\u1eb7c SBG_ZIP_URL.')
        }
        foreach ($required in @('examples', 'docs', 'README.md', 'chatgpt-project-instructions.md')) {
            if (-not (Test-Path -LiteralPath (Join-Path $repoDir.FullName $required))) { throw "$(ConvertFrom-EscapedUnicode 'G\u00f3i t\u1ea3i v\u1ec1 thi\u1ebfu ')$required." }
        }

        $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
        Install-Skill (Join-Path $repoDir.FullName 'skills\second-brain-generator') $claudeSkill $stamp
        Install-Skill (Join-Path $repoDir.FullName 'skills\second-brain-generator') $codexSkill $stamp

        @('docs', 'examples', 'README.md', 'second-brain-generator-skill.zip', 'chatgpt-project-instructions.md', 'chatgpt-project-files') | ForEach-Object {
            $item = Join-Path $installDir $_
            if (Test-Path -LiteralPath $item) { Remove-Item -LiteralPath $item -Recurse -Force }
        }
        New-Item -ItemType Directory -Force -Path $installDir | Out-Null
        Copy-Item -LiteralPath (Join-Path $repoDir.FullName 'examples') -Destination (Join-Path $installDir 'examples') -Recurse -Force
        Copy-Item -LiteralPath (Join-Path $repoDir.FullName 'docs') -Destination (Join-Path $installDir 'docs') -Recurse -Force
        Copy-Item -LiteralPath (Join-Path $repoDir.FullName 'README.md') -Destination (Join-Path $installDir 'README.md') -Force
        Copy-Item -LiteralPath (Join-Path $repoDir.FullName 'chatgpt-project-instructions.md') -Destination (Join-Path $installDir 'chatgpt-project-instructions.md') -Force
        $chatgptFiles = Join-Path $installDir 'chatgpt-project-files'
        New-Item -ItemType Directory -Force -Path $chatgptFiles | Out-Null
        foreach ($file in @('README.md', 'docs\huong-dan-thiet-lap.md', 'docs\ho-tro-ung-dung.md')) {
            Copy-Item -LiteralPath (Join-Path $repoDir.FullName $file) -Destination $chatgptFiles -Force
        }
        Compress-Archive -LiteralPath (Join-Path $repoDir.FullName 'skills\second-brain-generator') -DestinationPath (Join-Path $installDir 'second-brain-generator-skill.zip') -Force

        Write-Output "`n$(ConvertFrom-EscapedUnicode '\u0110\u00e3 c\u00e0i Second Brain Generator:')"
        Write-Output "- Claude Code: $claudeSkill"
        Write-Output "- Codex: $codexSkill"
        Write-Output "$(ConvertFrom-EscapedUnicode '- Brain m\u1eabu, t\u00e0i li\u1ec7u v\u00e0 g\u00f3i c\u00e0i: ')$installDir"
        if (Get-Command claude -ErrorAction SilentlyContinue) {
            Write-Output (ConvertFrom-EscapedUnicode '- Claude Code \u0111\u00e3 \u0111\u01b0\u1ee3c ph\u00e1t hi\u1ec7n.')
            Write-Output (ConvertFrom-EscapedUnicode '  Ti\u1ebfp theo: m\u1edf PowerShell \u1edf th\u01b0 m\u1ee5c mu\u1ed1n \u0111\u1eb7t brain, ch\u1ea1y claude, r\u1ed3i g\u00f5: T\u1ea1o second brain cho t\u00f4i.')
        } else {
            Write-Output (ConvertFrom-EscapedUnicode '- Ch\u01b0a th\u1ea5y Claude Code. C\u00e0i ch\u00ednh th\u1ee9c r\u1ed3i ch\u1ea1y l\u1ea1i n\u1ebfu c\u1ea7n:')
            Write-Output '  Windows PowerShell: irm https://claude.ai/install.ps1 | iex'
        }
        $localAppData = $env:LOCALAPPDATA
        $programFiles = $env:ProgramFiles
        $claudeApps = @()
        $codexApps = @()
        $chatgptApps = @()
        if ($localAppData) {
            $claudeApps += Join-Path $localAppData 'Programs\Claude\Claude.exe'
            $codexApps += Join-Path $localAppData 'Programs\Codex\Codex.exe'
            $chatgptApps += Join-Path $localAppData 'Programs\ChatGPT\ChatGPT.exe'
        }
        if ($programFiles) {
            $claudeApps += Join-Path $programFiles 'Claude\Claude.exe'
            $codexApps += Join-Path $programFiles 'Codex\Codex.exe'
            $chatgptApps += Join-Path $programFiles 'ChatGPT\ChatGPT.exe'
        }
        if ((Get-Command codex -ErrorAction SilentlyContinue) -or (Test-InstalledApp $codexApps)) {
            Write-Output (ConvertFrom-EscapedUnicode '- Codex \u0111\u00e3 \u0111\u01b0\u1ee3c ph\u00e1t hi\u1ec7n. M\u1edf terminal t\u1ea1i brain r\u1ed3i ch\u1ea1y codex; Codex s\u1ebd \u0111\u1ecdc AGENTS.md.')
        } else { Write-Output (ConvertFrom-EscapedUnicode '- Ch\u01b0a th\u1ea5y Codex; skill \u0111\u00e3 s\u1eb5n trong ~/.agents/skills cho l\u1ea7n c\u00e0i Codex sau.') }
        if (Test-InstalledApp $claudeApps) {
            Write-Output (ConvertFrom-EscapedUnicode '- Claude Desktop/Cowork \u0111\u00e3 \u0111\u01b0\u1ee3c ph\u00e1t hi\u1ec7n. V\u00e0o Customize > Skills, t\u1ea3i second-brain-generator-skill.zip; Cowork l\u00e0m vi\u1ec7c tr\u1ef1c ti\u1ebfp tr\u00ean th\u01b0 m\u1ee5c brain.')
        } else { Write-Output (ConvertFrom-EscapedUnicode '- Ch\u01b0a ph\u00e1t hi\u1ec7n Claude Desktop/Cowork. Khi c\u00f3 \u1ee9ng d\u1ee5ng, t\u1ea3i ZIP skill trong th\u01b0 m\u1ee5c \u0111\u00e3 c\u00e0i l\u00ean Customize > Skills.') }
        if (Test-InstalledApp $chatgptApps) {
            Write-Output (ConvertFrom-EscapedUnicode '- ChatGPT Desktop \u0111\u00e3 \u0111\u01b0\u1ee3c ph\u00e1t hi\u1ec7n. T\u1ea1o Project, d\u00e1n chatgpt-project-instructions.md v\u00e0o Project settings, r\u1ed3i t\u1ea3i c\u00e1c file trong chatgpt-project-files/ l\u00ean.')
        } else { Write-Output (ConvertFrom-EscapedUnicode '- Ch\u01b0a ph\u00e1t hi\u1ec7n ChatGPT Desktop. Khi d\u00f9ng ChatGPT, t\u1ea1o Project r\u1ed3i d\u00f9ng b\u1ed9 file ChatGPT trong th\u01b0 m\u1ee5c \u0111\u00e3 c\u00e0i.') }
        Write-Output (ConvertFrom-EscapedUnicode 'Kh\u00f4ng c\u1ea7n quy\u1ec1n admin, kh\u00f4ng s\u1eeda PATH v\u00e0 kh\u00f4ng g\u1eedi d\u1eef li\u1ec7u c\u1ee7a b\u1ea1n \u0111i \u0111\u00e2u ngo\u00e0i l\u1ea7n t\u1ea3i g\u00f3i n\u00e0y.')
    } finally {
        if (Test-Path -LiteralPath $tempDir) { Remove-Item -LiteralPath $tempDir -Recurse -Force }
    }
}

try {
    Main
} catch {
    [Console]::Error.WriteLine("$(ConvertFrom-EscapedUnicode 'L\u1ed7i: ')$($_.Exception.Message)")
    exit 1
}
