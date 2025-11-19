<#
run-audit.ps1

Starts a simple local static server and attempts to run Lighthouse CLI against it.
Prerequisites:
 - Node.js installed (for http-server)
 - npm package 'http-server' available via npx (no install required)
 - (Optional) Lighthouse CLI installed globally: npm i -g lighthouse

Usage: Open PowerShell in the project folder and run:
    .\run-audit.ps1

This script will:
 - start a background http-server on port 8000
 - if 'lighthouse' is available, run it against http://localhost:8000 and write report.html
 - stop the server when finished
#>

$port = 8000
$serverCmd = "npx http-server -p $port -c-1"
Write-Host "Starting static server on http://localhost:$port ..."
$proc = Start-Process -FilePath "powershell" -ArgumentList "-NoProfile -Command $serverCmd" -PassThru
Start-Sleep -Seconds 2

try {
    $lh = Get-Command lighthouse -ErrorAction SilentlyContinue
    if ($lh) {
        Write-Host "Running Lighthouse (this may take a minute)..."
        lighthouse "http://localhost:$port" --output html --output-path report.html
        Write-Host "Lighthouse report written to report.html"
    } else {
        Write-Host "Lighthouse CLI not found. Install with: npm i -g lighthouse"
        Write-Host "You can still open http://localhost:$port in your browser and run the Lighthouse panel in DevTools."
    }
} finally {
    if ($proc -and !$proc.HasExited) {
        Write-Host "Stopping static server..."
        $proc | Stop-Process -Force
    }
}
Write-Host "Done."