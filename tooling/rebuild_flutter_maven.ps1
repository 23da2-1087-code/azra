$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$EngineVersion = (Get-Content 'C:\flutter\bin\cache\engine.stamp').Trim()

function Copy-ZipEntries {
    param(
        [Parameter(Mandatory = $true)]
        [string] $SourceJar,
        [Parameter(Mandatory = $true)]
        [string] $DestinationJar,
        [string[]] $IncludeExact = @(),
        [switch] $ExcludeLib
    )

    $TempJar = "$DestinationJar.tmp"
    if (Test-Path $TempJar) {
        Remove-Item -LiteralPath $TempJar -Force
    }

    $IncludeSet = @{}
    foreach ($EntryName in $IncludeExact) {
        $IncludeSet[$EntryName] = $true
    }

    $Source = [System.IO.Compression.ZipFile]::OpenRead($SourceJar)
    $DestStream = [System.IO.File]::Open($TempJar, [System.IO.FileMode]::CreateNew)
    $Dest = [System.IO.Compression.ZipArchive]::new(
        $DestStream,
        [System.IO.Compression.ZipArchiveMode]::Create
    )

    try {
        foreach ($Entry in $Source.Entries) {
            if ($Entry.FullName.EndsWith('/')) {
                continue
            }

            $ShouldInclude = $true
            if ($IncludeExact.Count -gt 0) {
                $ShouldInclude = $IncludeSet.ContainsKey($Entry.FullName)
            }
            if ($ExcludeLib -and $Entry.FullName.StartsWith('lib/')) {
                $ShouldInclude = $false
            }
            if (-not $ShouldInclude) {
                continue
            }

            $NewEntry = $Dest.CreateEntry(
                $Entry.FullName,
                [System.IO.Compression.CompressionLevel]::Optimal
            )
            $InputStream = $Entry.Open()
            $OutputStream = $NewEntry.Open()
            try {
                $InputStream.CopyTo($OutputStream)
            } finally {
                $OutputStream.Dispose()
                $InputStream.Dispose()
            }
        }
    } finally {
        $Dest.Dispose()
        $DestStream.Dispose()
        $Source.Dispose()
    }

    Move-Item -LiteralPath $TempJar -Destination $DestinationJar -Force
}

$AbiArtifacts = @(
    @{
        Id = 'armeabi_v7a_release'
        Source = 'C:\flutter\bin\cache\artifacts\engine\android-arm-release\flutter.jar'
        Lib = 'lib/armeabi-v7a/libflutter.so'
    },
    @{
        Id = 'arm64_v8a_release'
        Source = 'C:\flutter\bin\cache\artifacts\engine\android-arm64-release\flutter.jar'
        Lib = 'lib/arm64-v8a/libflutter.so'
    },
    @{
        Id = 'x86_64_release'
        Source = 'C:\flutter\bin\cache\artifacts\engine\android-x64-release\flutter.jar'
        Lib = 'lib/x86_64/libflutter.so'
    }
)

foreach ($Artifact in $AbiArtifacts) {
    $OutputJar = Join-Path $RepoRoot (
        "local_maven\io\flutter\$($Artifact.Id)\1.0.0-$EngineVersion\" +
        "$($Artifact.Id)-1.0.0-$EngineVersion.jar"
    )
    Copy-ZipEntries `
        -SourceJar $Artifact.Source `
        -DestinationJar $OutputJar `
        -IncludeExact @($Artifact.Lib)
}

$EmbeddingJar = Join-Path $RepoRoot (
    "local_maven\io\flutter\flutter_embedding_release\1.0.0-$EngineVersion\" +
    "flutter_embedding_release-1.0.0-$EngineVersion.jar"
)
Copy-ZipEntries `
    -SourceJar 'C:\flutter\bin\cache\artifacts\engine\android-arm64-release\flutter.jar' `
    -DestinationJar $EmbeddingJar `
    -ExcludeLib

Get-ChildItem -Path (Join-Path $RepoRoot 'local_maven\io\flutter') -Recurse -File -Filter '*.jar' |
    ForEach-Object {
        "$($_.FullName.Replace($RepoRoot + '\', '')) $($_.Length)"
    }
