<#
image-resize.ps1

Batch-generate resized copies of images in the ./images folder using ImageMagick.
Prerequisites:
 - ImageMagick (magick) available on PATH. On Windows install from https://imagemagick.org

This script will create resized copies with suffixes: -480.jpg, -800.jpg, -1200.jpg (preserves extension)

Usage:
    .\image-resize.ps1

Note: This script will skip files that already have a matching resized target.
#>

$widths = @(480,800,1200)
$srcDir = Join-Path (Get-Location) 'images'
if (-not (Test-Path $srcDir)) {
    Write-Host "Images folder not found: $srcDir"
    exit 1
}

Get-ChildItem -Path $srcDir -File | ForEach-Object {
    $file = $_
    $ext = $file.Extension
    $name = $file.BaseName
    foreach ($w in $widths) {
        $out = Join-Path $srcDir ("$name-$w$ext")
        if (Test-Path $out) { Write-Host "Skipping existing: $out"; continue }
        Write-Host "Generating: $out"
        & magick "$($file.FullName)" -resize ${w}x "$out"
    }
}
Write-Host "Done. Resized images are in the images/ folder with -480/-800/-1200 suffixes."