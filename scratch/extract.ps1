$src = "FA26SE080_InviteMe-Digital Wedding Invitation and Guest Management_ChiLTQ6.docx"
$tempZip = "scratch/temp.zip"
$tempDir = "scratch/unzipped"
$outputPath = "scratch/extracted_content.txt"

if (-not (Test-Path "scratch")) { New-Item -ItemType Directory -Path "scratch" | Out-Null }
if (Test-Path $tempDir) { Remove-Item -Recurse -Force $tempDir }

# Copy file to temporary zip location to bypass locks
Copy-Item $src $tempZip -Force

# Expand archive
Expand-Archive -Path $tempZip -DestinationPath $tempDir -Force

$xmlPath = "$tempDir/word/document.xml"
if (Test-Path $xmlPath) {
    [xml]$xml = Get-Content $xmlPath -Encoding UTF8
    $nsManager = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
    $nsManager.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")
    
    $nodes = $xml.SelectNodes("//w:p", $nsManager)
    $lines = @()
    foreach ($node in $nodes) {
        $txt = $node.InnerText
        if (-not [string]::IsNullOrWhiteSpace($txt)) {
            $lines += $txt.Trim()
        }
    }
    $lines | Out-File $outputPath -Encoding utf8
    Write-Host "Extraction complete! Extracted" $lines.Count "paragraphs to $outputPath"
} else {
    Write-Host "Error: word/document.xml not found!"
}
