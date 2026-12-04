# Requires Windows PowerShell 5.1+ or PowerShell 7+.
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)
$OutputEncoding = [Console]::OutputEncoding
$ErrorActionPreference = 'Stop'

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
        Write-Output 'Đã gỡ Second Brain Generator. Các thư mục .bak cũ không bị đụng tới.'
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
        Write-Output 'Đang tải Second Brain Generator...'
        try {
            Invoke-WebRequest -UseBasicParsing -Uri $archiveUrl -OutFile $archiveFile
        } catch {
            throw "Không tải được gói từ: $archiveUrl. $($_.Exception.Message)"
        }
        $unpacked = Join-Path $tempDir 'unpacked'
        try {
            Expand-Archive -LiteralPath $archiveFile -DestinationPath $unpacked -Force
        } catch {
            throw "Không giải nén được gói tải về. Hãy kiểm tra mạng hoặc SBG_ZIP_URL. $($_.Exception.Message)"
        }
        $repoDir = Get-ChildItem -LiteralPath $unpacked -Directory | Select-Object -First 1
        if (-not $repoDir -or -not (Test-Path -LiteralPath (Join-Path $repoDir.FullName 'skills\second-brain-generator'))) {
            throw 'Gói tải về không có skills\second-brain-generator. Hãy kiểm tra SBG_REF hoặc SBG_ZIP_URL.'
        }
        foreach ($required in @('examples', 'docs', 'README.md', 'chatgpt-project-instructions.md')) {
            if (-not (Test-Path -LiteralPath (Join-Path $repoDir.FullName $required))) { throw "Gói tải về thiếu $required." }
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

        Write-Output "`nĐã cài Second Brain Generator:"
        Write-Output "- Claude Code: $claudeSkill"
        Write-Output "- Codex: $codexSkill"
        Write-Output "- Brain mẫu, tài liệu và gói cài: $installDir"
        if (Get-Command claude -ErrorAction SilentlyContinue) {
            Write-Output '- Claude Code đã được phát hiện.'
            Write-Output '  Tiếp theo: mở PowerShell ở thư mục muốn đặt brain, chạy claude, rồi gõ: Tạo second brain cho tôi.'
        } else {
            Write-Output '- Chưa thấy Claude Code. Cài chính thức rồi chạy lại nếu cần:'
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
            Write-Output '- Codex đã được phát hiện. Mở terminal tại brain rồi chạy codex; Codex sẽ đọc AGENTS.md.'
        } else { Write-Output '- Chưa thấy Codex; skill đã sẵn trong ~/.agents/skills cho lần cài Codex sau.' }
        if (Test-InstalledApp $claudeApps) {
            Write-Output '- Claude Desktop/Cowork đã được phát hiện. Vào Customize > Skills, tải second-brain-generator-skill.zip; Cowork làm việc trực tiếp trên thư mục brain.'
        } else { Write-Output '- Chưa phát hiện Claude Desktop/Cowork. Khi có ứng dụng, tải ZIP skill trong thư mục đã cài lên Customize > Skills.' }
        if (Test-InstalledApp $chatgptApps) {
            Write-Output '- ChatGPT Desktop đã được phát hiện. Tạo Project, dán chatgpt-project-instructions.md vào Project settings, rồi tải các file trong chatgpt-project-files/ lên.'
        } else { Write-Output '- Chưa phát hiện ChatGPT Desktop. Khi dùng ChatGPT, tạo Project rồi dùng bộ file ChatGPT trong thư mục đã cài.' }
        Write-Output 'Không cần quyền admin, không sửa PATH và không gửi dữ liệu của bạn đi đâu ngoài lần tải gói này.'
    } finally {
        if (Test-Path -LiteralPath $tempDir) { Remove-Item -LiteralPath $tempDir -Recurse -Force }
    }
}

try {
    Main
} catch {
    [Console]::Error.WriteLine("Lỗi: $($_.Exception.Message)")
    exit 1
}
