[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Replace-Uuid {
    param(
        [Parameter(Mandatory)]
        [string] $Text,

        [Parameter(Mandatory)]
        [string] $Pattern,

        [Parameter(Mandatory)]
        [string] $Value,

        [Parameter(Mandatory)]
        [string] $Label
    )

    $matches = [regex]::Matches($Text, $Pattern)
    if ($matches.Count -ne 1) {
        throw "Expected one $Label UUID, found $($matches.Count)."
    }

    return [regex]::Replace(
        $Text,
        $Pattern,
        { param($match) $match.Groups[1].Value + $Value + $match.Groups[2].Value },
        1
    )
}

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$idlPath = Join-Path $repositoryRoot 'WinMergePlugin.idl'
$idl = [IO.File]::ReadAllText($idlPath)

$interfaceId = [guid]::NewGuid().ToString('D').ToUpperInvariant()
$libraryId = [guid]::NewGuid().ToString('D').ToUpperInvariant()
$classId = [guid]::NewGuid().ToString('D').ToUpperInvariant()

$idl = Replace-Uuid $idl '(?s)(\[\s*object,\s*uuid\()[0-9A-F-]+(\),\s*dual,)' $interfaceId 'interface'
$idl = Replace-Uuid $idl '(?s)(\[\s*uuid\()[0-9A-F-]+(\),\s*version\()' $libraryId 'type library'
$idl = Replace-Uuid $idl '(?s)(\[\s*uuid\()[0-9A-F-]+(\),\s*helpstring\("WinMergeScript Class"\))' $classId 'coclass'

[IO.File]::WriteAllText($idlPath, $idl, [Text.UTF8Encoding]::new($false))

Write-Host 'Generated a new COM identity:'
Write-Host "  IID:   $interfaceId"
Write-Host "  LIBID: $libraryId"
Write-Host "  CLSID: $classId"
Write-Host 'Commit the updated WinMergePlugin.idl so these IDs remain stable.'