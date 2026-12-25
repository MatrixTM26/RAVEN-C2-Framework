#!/usr/bin/env bash
set -euo pipefail

ScriptDirectory="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ToolsDirectory="$ScriptDirectory/.FormatTools"
OutputDirectory="FormattedOutput"
VirtualEnvironment="$ToolsDirectory/VirtualEnvironment"
PrettierBinary="$ToolsDirectory/node_modules/.bin/prettier"
InstallRequested="False"
WriteMode=""
Languages=()
Targets=()
SuccessCount=0
FailureCount=0
TemporaryFile=""

trap '[ -z "$TemporaryFile" ] || rm -f "$TemporaryFile"' EXIT

ShowUsage() {
    printf '%s\n' \
        "Usage: bash format.sh [--install] [--lang <language>...] [--file <path>...] [--overwrite | --copy]" \
        "Languages: java js html css python c csharp c# cpp (default: all)" \
        "--file accepts files or directories (default: current directory)"
}

StopWithError() {
    printf 'Error: %s\n' "$1" >&2
    exit 1
}

NormalizeLanguage() {
    case "$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')" in
        java) echo "Java" ;;
        js|javascript) echo "JavaScript" ;;
        html) echo "Html" ;;
        css) echo "Css" ;;
        python) echo "Python" ;;
        c) echo "C" ;;
        "c#"|csharp) echo "CSharp" ;;
        cpp|"c++") echo "CPlusPlus" ;;
        *) return 1 ;;
    esac
}

ParseArguments() {
    local CurrentOption="" Argument Language
    [ "$#" -gt 0 ] || { ShowUsage; exit 0; }
    for Argument in "$@"; do
        case "$Argument" in
            --install) InstallRequested="True"; CurrentOption="" ;;
            --overwrite|--copy)
                local RequestedMode="Copy"
                [ "$Argument" = "--copy" ] || RequestedMode="Overwrite"
                [ -z "$WriteMode" ] || [ "$WriteMode" = "$RequestedMode" ] || StopWithError "Use only one of --overwrite or --copy"
                WriteMode="$RequestedMode"
                CurrentOption="" ;;
            --lang|--file) CurrentOption="$Argument" ;;
            --help) ShowUsage; exit 0 ;;
            --*) StopWithError "Unknown option: $Argument" ;;
            *)
                case "$CurrentOption" in
                    --lang)
                        Language="$(NormalizeLanguage "$Argument")" || StopWithError "Unsupported language: $Argument"
                        Languages+=("$Language") ;;
                    --file) Targets+=("$Argument") ;;
                    *) StopWithError "Unexpected argument: $Argument" ;;
                esac ;;
        esac
    done
}

FindPython() {
    local Candidate
    for Candidate in python3 python; do
        if command -v "$Candidate" >/dev/null 2>&1; then
            echo "$Candidate"
            return 0
        fi
    done
    return 1
}

VirtualBinary() {
    if [ -d "$VirtualEnvironment/Scripts" ]; then
        echo "$VirtualEnvironment/Scripts/$1"
    else
        echo "$VirtualEnvironment/bin/$1"
    fi
}

RunningOnTermux() {
    [ -n "${TERMUX_VERSION:-}" ] || [[ "${PREFIX:-}" == *com.termux* ]]
}

CommandExists() {
    command -v "$1" >/dev/null 2>&1
}

DetectPackageManager() {
    local Candidate
    if RunningOnTermux; then
        echo "pkg"
        return 0
    fi
    for Candidate in apt-get dnf yum pacman zypper apk xbps-install emerge; do
        if CommandExists "$Candidate"; then
            echo "$Candidate"
            return 0
        fi
    done
    return 1
}

RunAsAdministrator() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif CommandExists sudo; then
        sudo "$@"
    elif CommandExists doas; then
        doas "$@"
    else
        StopWithError "Root access required to run: $*"
    fi
}

InstallSystemPackages() {
    local PackageManager="$1"
    shift
    case "$PackageManager" in
        pkg) pkg install -y "$@" ;;
        apt-get) RunAsAdministrator apt-get update && RunAsAdministrator apt-get install -y "$@" ;;
        dnf|yum) RunAsAdministrator "$PackageManager" install -y "$@" ;;
        pacman) RunAsAdministrator pacman -S --needed --noconfirm "$@" ;;
        zypper) RunAsAdministrator zypper --non-interactive install "$@" ;;
        apk) RunAsAdministrator apk add "$@" ;;
        xbps-install) RunAsAdministrator xbps-install -Sy "$@" ;;
        emerge) RunAsAdministrator emerge --noreplace "$@" ;;
    esac
}

RequirementsAvailable() {
    local PythonCommand
    CommandExists node && CommandExists npm || return 1
    PythonCommand="$(FindPython)" || return 1
    "$PythonCommand" -c "import venv, ensurepip" >/dev/null 2>&1
}

InstallRequirements() {
    local PackageManager Packages=()
    ! RequirementsAvailable || return 0
    PackageManager="$(DetectPackageManager)" || StopWithError "Unknown package manager, install Node.js, npm and Python 3 with venv manually"
    case "$PackageManager" in
        pkg) Packages=(nodejs python) ;;
        apt-get) Packages=(nodejs npm python3 python3-venv) ;;
        dnf|yum) Packages=(nodejs npm python3) ;;
        pacman) Packages=(nodejs npm python) ;;
        zypper) Packages=(nodejs npm python3) ;;
        apk) Packages=(nodejs npm python3) ;;
        xbps-install) Packages=(nodejs python3) ;;
        emerge) Packages=(net-libs/nodejs dev-lang/python) ;;
    esac
    InstallSystemPackages "$PackageManager" "${Packages[@]}"
    RequirementsAvailable || StopWithError "Node.js, npm or Python 3 venv still missing"
}

InstallSystemClangFormat() {
    local PackageManager PackageName
    ! CommandExists clang-format || return 0
    PackageManager="$(DetectPackageManager)" || StopWithError "Unknown package manager, install clang-format manually"
    case "$PackageManager" in
        pkg|pacman|zypper) PackageName="clang" ;;
        apt-get) PackageName="clang-format" ;;
        dnf|yum|xbps-install) PackageName="clang-tools-extra" ;;
        apk) PackageName="clang-extra-tools" ;;
        emerge) PackageName="llvm-core/clang" ;;
    esac
    InstallSystemPackages "$PackageManager" "$PackageName"
    CommandExists clang-format || StopWithError "clang-format not found after installing $PackageName"
}

InstallFormatters() {
    local PythonCommand NodeMajorVersion
    InstallRequirements
    NodeMajorVersion="$(node -p 'process.versions.node.split(".")[0]')"
    [ "$NodeMajorVersion" -ge 14 ] || StopWithError "Node.js 14 or newer required, found version $NodeMajorVersion"
    PythonCommand="$(FindPython)"
    mkdir -p "$ToolsDirectory"
    npm install --prefix "$ToolsDirectory" --no-fund --no-audit prettier@3
    if [ ! -x "$(VirtualBinary python)" ] || ! "$(VirtualBinary python)" -m pip --version >/dev/null 2>&1; then
        rm -rf "$VirtualEnvironment"
        "$PythonCommand" -m venv "$VirtualEnvironment"
    fi
    "$(VirtualBinary python)" -m pip install --quiet --upgrade black
    if RunningOnTermux || ! "$(VirtualBinary python)" -m pip install --quiet --upgrade --only-binary=:all: clang-format; then
        InstallSystemClangFormat
    fi
    echo "Installation completed: $ToolsDirectory"
}

ResolveTool() {
    local LocalPath="$1" CommandName="$2"
    if [ -x "$LocalPath" ]; then
        echo "$LocalPath"
    elif command -v "$CommandName" >/dev/null 2>&1; then
        command -v "$CommandName"
    else
        StopWithError "$CommandName not found, run: bash format.sh --install"
    fi
}

DetectLanguage() {
    local FileName
    FileName="$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')"
    case "$FileName" in
        *.min.js|*.min.css) return 1 ;;
        *.java) echo "Java" ;;
        *.js|*.jsx|*.mjs|*.cjs) echo "JavaScript" ;;
        *.html|*.htm) echo "Html" ;;
        *.css) echo "Css" ;;
        *.py) echo "Python" ;;
        *.c) echo "C" ;;
        *.h) if LanguageSelected "CPlusPlus" && ! LanguageSelected "C"; then echo "CPlusPlus"; else echo "C"; fi ;;
        *.cs) echo "CSharp" ;;
        *.cpp|*.cc|*.cxx|*.hpp|*.hh|*.hxx) echo "CPlusPlus" ;;
        *) return 1 ;;
    esac
}

LanguageSelected() {
    local Language
    [ "${#Languages[@]}" -gt 0 ] || return 0
    for Language in "${Languages[@]}"; do
        [ "$Language" != "$1" ] || return 0
    done
    return 1
}

RunFormatter() {
    local Language="$1" SourceFile="$2" FormatterPath
    case "$Language" in
        JavaScript|Html|Css)
            FormatterPath="$(ResolveTool "$PrettierBinary" prettier)" || return 1
            "$FormatterPath" --config "$ScriptDirectory/.prettierrc" --stdin-filepath "$SourceFile" < "$SourceFile" ;;
        Python)
            FormatterPath="$(ResolveTool "$(VirtualBinary black)" black)" || return 1
            "$FormatterPath" --quiet --config "$ScriptDirectory/pyproject.toml" --stdin-filename "$SourceFile" - < "$SourceFile" ;;
        *)
            FormatterPath="$(ResolveTool "$(VirtualBinary clang-format)" clang-format)" || return 1
            "$FormatterPath" "--style=file:$ScriptDirectory/.clang-format" "--assume-filename=$SourceFile" < "$SourceFile" ;;
    esac
}

FormatFile() {
    local SourceFile="$1" Language DestinationFile RelativePath
    Language="$(DetectLanguage "$SourceFile")" || return 0
    LanguageSelected "$Language" || return 0
    TemporaryFile="$(mktemp)"
    if ! RunFormatter "$Language" "$SourceFile" > "$TemporaryFile"; then
        echo "Failed: $SourceFile" >&2
        FailureCount=$((FailureCount + 1))
        rm -f "$TemporaryFile"
        return 0
    fi
    DestinationFile="$SourceFile"
    if [ "$WriteMode" = "Copy" ]; then
        RelativePath="${SourceFile#"$PWD"/}"
        RelativePath="${RelativePath#./}"
        RelativePath="${RelativePath#/}"
        RelativePath="${RelativePath//..\//ParentDirectory/}"
        DestinationFile="$OutputDirectory/$RelativePath"
        mkdir -p "$(dirname "$DestinationFile")"
    fi
    cat "$TemporaryFile" > "$DestinationFile"
    rm -f "$TemporaryFile"
    SuccessCount=$((SuccessCount + 1))
    echo "Formatted: $DestinationFile"
}

FormatTarget() {
    local Target="$1" SourceFile
    if [ -f "$Target" ]; then
        if ! DetectLanguage "$Target" >/dev/null; then
            echo "Skipped unsupported file: $Target" >&2
            return 0
        fi
        FormatFile "$Target"
    elif [ -d "$Target" ]; then
        while IFS= read -r -d '' SourceFile <&3; do
            FormatFile "$SourceFile"
        done 3< <(find "${Target%/}/" -mindepth 1 \( -type d \( -name .git -o -name node_modules -o -name .FormatTools -o -name "$OutputDirectory" -o -name .venv -o -name venv -o -name __pycache__ -o -name build -o -name dist -o -name target -o -name bin -o -name obj -o -name vendor \) -prune \) -o -type f -print0)
    else
        echo "Not found: $Target" >&2
        FailureCount=$((FailureCount + 1))
    fi
}

Main() {
    local Target
    ParseArguments "$@"
    if [ "$InstallRequested" = "True" ]; then
        InstallFormatters
        [ -n "$WriteMode" ] || [ "${#Languages[@]}" -gt 0 ] || [ "${#Targets[@]}" -gt 0 ] || return 0
    fi
    [ -n "$WriteMode" ] || StopWithError "Choose --overwrite or --copy"
    [ "${#Targets[@]}" -gt 0 ] || Targets=(".")
    for Target in "${Targets[@]}"; do
        FormatTarget "$Target"
    done
    echo "Success: $SuccessCount, Failed: $FailureCount"
    [ "$FailureCount" -eq 0 ]
}

Main "$@"
