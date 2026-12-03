param(
    [Parameter(Mandatory = $true)][string]$Source,
    [Parameter(Mandatory = $true)][string]$Destination,
    [Parameter(Mandatory = $true)][string]$Image
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.Drawing

$sourcePath = (Resolve-Path -LiteralPath $Source).Path
$imagePath = (Resolve-Path -LiteralPath $Image).Path
$destinationPath = [System.IO.Path]::GetFullPath($Destination)
if ($sourcePath -eq $destinationPath) { throw 'Source and destination must differ.' }
if (Test-Path -LiteralPath $destinationPath) { throw "Destination already exists: $destinationPath" }

$imageInfo = [System.Drawing.Image]::FromFile($imagePath)
try {
    if ($imageInfo.Width -ne 2 * $imageInfo.Height) {
        throw 'Replacement image must keep the original 2:1 aspect ratio.'
    }
} finally {
    $imageInfo.Dispose()
}

$mediaPart = 'ppt/media/image7.png'
$sourceZip = [System.IO.Compression.ZipFile]::OpenRead($sourcePath)
try {
    if (-not $sourceZip.GetEntry($mediaPart)) { throw "Missing package part: $mediaPart" }
    $rels = $sourceZip.GetEntry('ppt/slides/_rels/slide10.xml.rels')
    $reader = [System.IO.StreamReader]::new($rels.Open())
    try {
        if (-not $reader.ReadToEnd().Contains('Target="../media/image7.png"')) {
            throw 'Slide 10 does not reference the expected media part.'
        }
    } finally {
        $reader.Dispose()
    }

    $outputStream = [System.IO.File]::Open($destinationPath, [System.IO.FileMode]::CreateNew)
    $destinationZip = [System.IO.Compression.ZipArchive]::new($outputStream, [System.IO.Compression.ZipArchiveMode]::Create, $false)
    try {
        foreach ($entry in $sourceZip.Entries) {
            $newEntry = $destinationZip.CreateEntry($entry.FullName, [System.IO.Compression.CompressionLevel]::Optimal)
            $newEntry.LastWriteTime = $entry.LastWriteTime
            $newEntry.ExternalAttributes = $entry.ExternalAttributes
            $output = $newEntry.Open()
            try {
                if ($entry.FullName -eq $mediaPart) {
                    $input = [System.IO.File]::OpenRead($imagePath)
                } else {
                    $input = $entry.Open()
                }
                try { $input.CopyTo($output) } finally { $input.Dispose() }
            } finally {
                $output.Dispose()
            }
        }
    } finally {
        $destinationZip.Dispose()
    }
} finally {
    $sourceZip.Dispose()
}

"Replaced $mediaPart in $destinationPath"
