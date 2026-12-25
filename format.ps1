$ErrorActionPreference = "Stop"

$ScriptDirectory = $PSScriptRoot
$ToolsDirectory = Join-Path $ScriptDirectory ".FormatTools"
$VirtualEnvironment = Join-Path $ToolsDirectory "VirtualEnvironment"
$OutputDirectory = "FormattedOutput"
$ExcludedDirectories = @(".git", "node_modules", ".FormatTools", $OutputDirectory, ".venv", "venv", "__pycache__", "build", "dist", "target", "bin", "obj", "vendor")
$Script:InstallRequested = $false
$Script:WriteMode = ""
$Script:Languages = @()
$Script:Targets = @()
$Script:SuccessCount = 0
$Script:FailureCount = 0

function ShowUsage {
    Write-Host "Usage: .\format.ps1 [--install] [--lang <language>...] [--file <path>...] [--overwrite | --copy]"
    Write-Host "Languages: java js html css python c csharp c# cpp (default: all)"
    Write-Host "--file accepts files or directories (default: current directory)"
}

function NormalizeLanguage([string]$Name) {
    switch ($Name.ToLowerInvariant()) {
        "java" { return "Java" }
        "js" { return "JavaScript" }
        "javascript" { return "JavaScript" }
        "html" { return "Html" }
        "css" { return "Css" }
        "python" { return "Python" }
        "c" { return "C" }
        "c#" { return "CSharp" }
        "csharp" { return "CSharp" }
        "cpp" { return "CPlusPlus" }
        "c++" { return "CPlusPlus" }
        default { throw "Unsupported language: $Name" }
    }
}

function ParseArguments([object[]]$Arguments) {
    $CurrentOption = ""
    foreach ($Argument in @($Arguments | ForEach-Object { $_ })) {
        $Value = [string]$Argument
        if ($Value -eq "--install") {
            $Script:InstallRequested = $true
            $CurrentOption = ""
        }
        elseif ($Value -eq "--overwrite" -or $Value -eq "--copy") {
            $RequestedMode = "Copy"
            if ($Value -eq "--overwrite") { $RequestedMode = "Overwrite" }
            if ($Script:WriteMode -and $Script:WriteMode -ne $RequestedMode) { throw "Use only one of --overwrite or --copy" }
            $Script:WriteMode = $RequestedMode
            $CurrentOption = ""
        }
        elseif ($Value -eq "--lang" -or $Value -eq "--file") {
            $CurrentOption = $Value
        }
        elseif ($Value.StartsWith("--")) {
            throw "Unknown option: $Value"
        }
        elseif ($CurrentOption -eq "--lang") {
            foreach ($Name in $Value.Split(",", [System.StringSplitOptions]::RemoveEmptyEntries)) {
                $Script:Languages += NormalizeLanguage $Name.Trim()
            }
        }
        elseif ($CurrentOption -eq "--file") {
            $Script:Targets += $Value
        }
        else {
            throw "Unexpected argument: $Value"
        }
    }
}

function CommandExists([string]$Name) {
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

function FindPython {
    foreach ($Candidate in @("py", "python", "python3")) {
        if (CommandExists $Candidate) {
            try {
                & $Candidate -c "import venv, ensurepip" *> $null
                if ($LASTEXITCODE -eq 0) { return $Candidate }
            }
            catch {
                continue
            }
        }
    }
    return $null
}

function VirtualBinary([string]$Name) {
    $WindowsBinary = Join-Path (Join-Path $VirtualEnvironment "Scripts") "$Name.exe"
    if (Test-Path -LiteralPath $WindowsBinary) { return $WindowsBinary }
    return Join-Path (Join-Path $VirtualEnvironment "bin") $Name
}

function InstallWithWinget([string]$PackageIdentifier) {
    if (-not (CommandExists "winget")) { throw "winget not found, install $PackageIdentifier manually" }
    winget install --exact --id $PackageIdentifier --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -ne 0) { throw "Failed to install $PackageIdentifier" }
    $MachinePath = [Environment]::GetEnvironmentVariable("Path", "Machine")
    $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $env:Path = "$MachinePath;$UserPath;$env:Path"
}

function InstallFormatters {
    if (-not (CommandExists "npm")) { InstallWithWinget "OpenJS.NodeJS.LTS" }
    if (-not (FindPython)) { InstallWithWinget "Python.Python.3.13" }
    $PythonCommand = FindPython
    if (-not $PythonCommand) { throw "Python 3 not found, open a new terminal and run --install again" }
    if (-not (CommandExists "npm")) { throw "npm not found, open a new terminal and run --install again" }
    New-Item -ItemType Directory -Force -Path $ToolsDirectory | Out-Null
    npm install --prefix $ToolsDirectory --no-fund --no-audit prettier@3
    if ($LASTEXITCODE -ne 0) { throw "Prettier installation failed" }
    if (-not (Test-Path -LiteralPath (VirtualBinary "python"))) {
        & $PythonCommand -m venv $VirtualEnvironment
        if ($LASTEXITCODE -ne 0) { throw "Virtual environment creation failed" }
    }
    & (VirtualBinary "python") -m pip install --quiet --upgrade black clang-format
    if ($LASTEXITCODE -ne 0) { throw "Black or clang-format installation failed" }
    Write-Host "Installation completed: $ToolsDirectory"
}

function ResolveTool([string]$LocalPath, [string]$CommandName) {
    if (Test-Path -LiteralPath $LocalPath) { return $LocalPath }
    $Command = Get-Command $CommandName -ErrorAction SilentlyContinue
    if ($Command) { return $Command.Source }
    throw "$CommandName not found, run: .\format.ps1 --install"
}

function LanguageSelected([string]$Language) {
    return ($Script:Languages.Count -eq 0) -or ($Script:Languages -contains $Language)
}

function DetectLanguage([string]$Path) {
    $FileName = [System.IO.Path]::GetFileName($Path).ToLowerInvariant()
    if ($FileName -match "\.min\.(js|css)$") { return $null }
    switch -Regex ($FileName) {
        "\.java$" { return "Java" }
        "\.(js|jsx|mjs|cjs)$" { return "JavaScript" }
        "\.(html|htm)$" { return "Html" }
        "\.css$" { return "Css" }
        "\.py$" { return "Python" }
        "\.c$" { return "C" }
        "\.h$" {
            if (($Script:Languages -contains "CPlusPlus") -and ($Script:Languages -notcontains "C")) { return "CPlusPlus" }
            return "C"
        }
        "\.cs$" { return "CSharp" }
        "\.(cpp|cc|cxx|hpp|hh|hxx)$" { return "CPlusPlus" }
    }
    return $null
}

function RunFormatter([string]$Language, [string]$FileName) {
    if (@("JavaScript", "Html", "Css") -contains $Language) {
        $PrettierName = "prettier"
        if ($env:OS -eq "Windows_NT") { $PrettierName = "prettier.cmd" }
        $LocalPath = Join-Path (Join-Path (Join-Path $ToolsDirectory "node_modules") ".bin") $PrettierName
        $FormatterPath = ResolveTool $LocalPath "prettier"
        & $FormatterPath --config (Join-Path $ScriptDirectory ".prettierrc") --log-level warn --write $FileName | Out-Host
    }
    elseif ($Language -eq "Python") {
        $FormatterPath = ResolveTool (VirtualBinary "black") "black"
        & $FormatterPath --quiet --config (Join-Path $ScriptDirectory "pyproject.toml") $FileName | Out-Host
    }
    else {
        $FormatterPath = ResolveTool (VirtualBinary "clang-format") "clang-format"
        $StylePath = Join-Path $ScriptDirectory ".clang-format"
        & $FormatterPath "--style=file:$StylePath" -i $FileName | Out-Host
    }
    if ($LASTEXITCODE -ne 0) { throw "Formatter exit code $LASTEXITCODE" }
}

function CopyDestination([string]$SourceFile) {
    $BaseDirectory = (Get-Location).ProviderPath.TrimEnd("\", "/") + [System.IO.Path]::DirectorySeparatorChar
    if ($SourceFile.StartsWith($BaseDirectory, [System.StringComparison]::OrdinalIgnoreCase)) {
        $RelativePath = $SourceFile.Substring($BaseDirectory.Length)
    }
    else {
        $RelativePath = $SourceFile.Replace(":", "").TrimStart("\", "/")
    }
    return Join-Path (Join-Path (Get-Location).ProviderPath $OutputDirectory) $RelativePath
}

function FormatFile([string]$SourceFile) {
    $Language = DetectLanguage $SourceFile
    if (-not $Language -or -not (LanguageSelected $Language)) { return }
    $WorkingDirectory = Join-Path ([System.IO.Path]::GetTempPath()) ([System.Guid]::NewGuid().ToString("N"))
    try {
        New-Item -ItemType Directory -Path $WorkingDirectory | Out-Null
        $FileName = [System.IO.Path]::GetFileName($SourceFile)
        $WorkingFile = Join-Path $WorkingDirectory $FileName
        [System.IO.File]::Copy($SourceFile, $WorkingFile)
        Push-Location -LiteralPath $WorkingDirectory
        try { RunFormatter $Language (Join-Path "." $FileName) }
        finally { Pop-Location }
        $DestinationFile = $SourceFile
        if ($Script:WriteMode -eq "Copy") {
            $DestinationFile = CopyDestination $SourceFile
            [System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($DestinationFile)) | Out-Null
        }
        [System.IO.File]::WriteAllBytes($DestinationFile, [System.IO.File]::ReadAllBytes($WorkingFile))
        $Script:SuccessCount++
        Write-Host "Formatted: $DestinationFile"
    }
    catch {
        $Script:FailureCount++
        Write-Host "Failed: $SourceFile ($($_.Exception.Message))"
    }
    finally {
        Remove-Item -LiteralPath $WorkingDirectory -Recurse -Force -ErrorAction SilentlyContinue
    }
}

function DiscoverFiles([string]$Directory) {
    foreach ($Item in Get-ChildItem -LiteralPath $Directory -Force) {
        if (-not $Item.PSIsContainer) {
            FormatFile $Item.FullName
        }
        elseif (($ExcludedDirectories -notcontains $Item.Name) -and -not ($Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
            DiscoverFiles $Item.FullName
        }
    }
}

function FormatTarget([string]$Target) {
    if (Test-Path -LiteralPath $Target -PathType Leaf) {
        $SourceFile = (Get-Item -LiteralPath $Target -Force).FullName
        if (-not (DetectLanguage $SourceFile)) {
            Write-Host "Skipped unsupported file: $Target"
            return
        }
        FormatFile $SourceFile
    }
    elseif (Test-Path -LiteralPath $Target -PathType Container) {
        DiscoverFiles (Get-Item -LiteralPath $Target -Force).FullName
    }
    else {
        Write-Host "Not found: $Target"
        $Script:FailureCount++
    }
}

function Main([object[]]$Arguments) {
    if (-not $Arguments -or $Arguments -contains "--help") {
        ShowUsage
        return 0
    }
    ParseArguments $Arguments
    if ($Script:InstallRequested) {
        InstallFormatters | Out-Host
        if (-not $Script:WriteMode -and $Script:Languages.Count -eq 0 -and $Script:Targets.Count -eq 0) { return 0 }
    }
    if (-not $Script:WriteMode) { throw "Choose --overwrite or --copy" }
    if ($Script:Targets.Count -eq 0) { $Script:Targets = @(".") }
    foreach ($Target in $Script:Targets) { FormatTarget $Target }
    Write-Host "Success: $($Script:SuccessCount), Failed: $($Script:FailureCount)"
    if ($Script:FailureCount -gt 0) { return 1 }
    return 0
}

try {
    exit (Main $args)
}
catch {
    Write-Host "Error: $($_.Exception.Message)"
    exit 1
}
