# Renders infographics\prompts\html\promptNNN.html to 16:9 PNGs (2400 x 1350) in "new folder" with headless Edge.
# Prints each page's fit scale: 1.00 = natural size; low values mean a crowded page; "OVER" means it still overflows;
# "WIDE" means something is wider than its box (a cut-off code line, overlapping cards); "TIMEOUT" means Edge
# hung three times on that page (rerun it with -First N -Last N).
# Usage:  pwsh -File infographics\prompts\render_prompts.ps1              # all pages
#         pwsh -File infographics\prompts\render_prompts.ps1 -First 1 -Last 25
param([int]$First = 1, [int]$Last = 250, [int]$Threads = 6)

$ErrorActionPreference = 'Stop'
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") |
    Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $edge) { throw 'Microsoft Edge was not found.' }
$outDir = Join-Path (Split-Path (Split-Path $PSScriptRoot)) 'new folder'
New-Item -ItemType Directory -Force $outDir | Out-Null

$pages = Get-ChildItem (Join-Path $PSScriptRoot 'html') -Filter 'prompt*.html' |
    Where-Object { $n = [int]($_.BaseName -replace '\D'); $n -ge $First -and $n -le $Last } | Sort-Object Name

$pages | ForEach-Object -ThrottleLimit $Threads -Parallel {
    $html = $_
    $profileDir = Join-Path $env:TEMP ("edge-headless-prompt-$PID-" + [Threading.Thread]::CurrentThread.ManagedThreadId)
    $url = 'file:///' + ($html.FullName -replace '\\', '/')
    $png = Join-Path $using:outDir ($html.BaseName + '.png')
    $common = @('--headless=new', '--disable-gpu', '--hide-scrollbars', "--user-data-dir=$profileDir", '--window-size=1600,900', '--virtual-time-budget=3000')

    # Headless Edge now and then never exits: give each call 60 s, then kill it (and its child processes) and retry.
    function Invoke-Edge([string[]]$EdgeArgs) {
        for ($try = 1; $try -le 3; $try++) {
            $psi = [Diagnostics.ProcessStartInfo]::new($using:edge)
            foreach ($a in $EdgeArgs) { $psi.ArgumentList.Add($a) }
            $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.UseShellExecute = $false
            $p = [Diagnostics.Process]::Start($psi)
            $out = $p.StandardOutput.ReadToEndAsync(); $null = $p.StandardError.ReadToEndAsync()
            if ($p.WaitForExit(60000)) { return $out.Result }
            $p.Kill($true)
        }
        return $null
    }

    $dom = Invoke-Edge ($common + @('--dump-dom', $url))
    if ($null -eq $dom) { "{0}  TIMEOUT" -f $html.BaseName; return }
    $scale = if ($dom -match 'data-s="([\d.]+)"') { $Matches[1] } else { '?' }
    $over = if ($dom -match 'data-over="1"') { 'OVER' } else { '' }
    if ($dom -match 'data-wide="([^"0][^"]*)"') { $over += ' WIDE ' + $Matches[1] }
    if ($null -eq (Invoke-Edge ($common + @('--force-device-scale-factor=1.5', "--screenshot=$png", $url)))) { $over += ' TIMEOUT' }
    "{0}  {1}  {2}" -f $html.BaseName, $scale, $over
}
