@echo off
:: --- CONFIGURATION ---
set "SOURCE=C:\Users\\ource Code"
set "DEST=C:\Users\OneDrive\Source Code"
set "LOGFILE=%TEMP%\OneDriveSync_Log.txt"

:: --- THE COMMAND ---
:: /MIR   - Mirrors the directory (Adds new, Updates changed, Deletes removed)
:: /XD    - EXCLUDES these folders (Add any others you want to skip here)
:: /MON:1 - Re-run if at least 1 change is detected
:: /MOT:2 - Check for changes every 2 minutes
:: /MT:32 - Multi-threaded for speed
:: /R:2   - Retry only 2 times on busy files (to prevent hanging)
:: /W:5   - Wait 5 seconds between retries
:: /NP    - No Progress (cleaner for background logs)

:loop
:: Run robocopy once (without /MON /MOT)
robocopy "%SOURCE%" "%DEST%" /MIR /XD node_modules .git .next dist /R:2 /W:5 /MT:32 /NP /LOG+:"%LOGFILE%"

:: Wait for 120 seconds (2 minutes)
timeout /t 120 /nobreak

:: Go back and do it again
goto loop