$host.UI.RawUI.BackgroundColor = 'Black'
$host.UI.RawUI.ForegroundColor = 'White'
$host.UI.RawUI.WindowTitle = "Windows Security Health"
Clear-Host

Write-Host ""
Write-Host "  ██████╗ ██╗ ██████╗██╗  ██╗    ██████╗  ██████╗ ██╗     ██╗     " -ForegroundColor Red
Write-Host "  ██╔══██╗██║██╔════╝██║ ██╔╝    ██╔══██╗██╔═══██╗██║     ██║     " -ForegroundColor Red
Write-Host "  ██████╔╝██║██║     █████╔╝     ██████╔╝██║   ██║██║     ██║     " -ForegroundColor Red
Write-Host "  ██╔══██╗██║██║     ██╔═██╗     ██╔══██╗██║   ██║██║     ██║     " -ForegroundColor Red
Write-Host "  ██║  ██║██║╚██████╗██║  ██╗    ██║  ██║╚██████╔╝███████╗███████╗" -ForegroundColor Red
Write-Host ""
Write-Host "              Never gonna give you up..."    -ForegroundColor Cyan
Write-Host "              Never gonna let you down..."   -ForegroundColor Cyan
Write-Host "              Never gonna run around and desert you..." -ForegroundColor Cyan
Write-Host ""

# Never Gonna Give You Up — beep melody
# Key: A major  A4=440 B4=494 C#5=554 D5=587 E5=659 F#5=740
$notes = @(
    @(440,150),@(494,150),@(587,300),@(494,150),
    @(740,300),@(740,300),@(659,600),@(0,200),
    @(440,150),@(494,150),@(587,300),@(494,150),
    @(659,300),@(659,300),@(587,150),@(554,150),@(494,600),@(0,200),
    @(440,150),@(494,150),@(587,300),@(494,150),
    @(587,500),@(440,300),@(523,150),@(494,600)
)
foreach ($n in $notes) {
    if ($n[0] -gt 0) { [Console]::Beep($n[0], $n[1]) } else { Start-Sleep -Milliseconds $n[1] }
}

Start-Sleep -Seconds 3
exit
