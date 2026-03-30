# --- CONFIGURATION ---
$Source = "C:\Users\Source Code"
$Destination = "C:\Users\OneDrive\Source Code"
$ExcludeDirs = @("node_modules", ".git", ".next", "dist")
$LogFile = "$env:TEMP\OneDriveSync_Log.txt"

# --- SYNC FUNCTION ---
function Run-Sync {
    # We removed /MON and /MOT here so the command runs once and returns control to the watcher
    robocopy $Source $Destination /MIR /XD $ExcludeDirs /R:2 /W:5 /MT:8 /NP /LOG:$LogFile
}

# 1. Run an initial sync when the script starts
Run-Sync

# 2. Setup the "Watcher" to listen for file changes
$Watcher = New-Object System.IO.FileSystemWatcher
$Watcher.Path = $Source
$Watcher.IncludeSubdirectories = $true
$Watcher.EnableRaisingEvents = $true

# 3. Define what happens when a change is detected
$Action = { Run-Sync }

# 4. Bind the watcher to the events
Register-ObjectEvent $Watcher "Changed" -Action $Action
Register-ObjectEvent $Watcher "Created" -Action $Action
Register-ObjectEvent $Watcher "Deleted" -Action $Action
Register-ObjectEvent $Watcher "Renamed" -Action $Action

# 5. KEEP ALIVE LOOP
# This ensures the script never exits, keeping Task Scheduler in "Running" status.
while ($true) { 
    Start-Sleep -Seconds 10 
}