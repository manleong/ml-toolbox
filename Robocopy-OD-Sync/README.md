# OneDrive Source Sync (OSS) 🚀

A lightweight, background utility to sync source code to OneDrive while automatically ignoring heavy dependency folders like node_modules.

This tool uses a "Ghost Launcher" and Windows FileSystemWatcher to provide instant, invisible backups without slowing down your PC or triggering corporate password prompts.

## 🌟 Features
- Instant Sync: Backs up files the moment you save.
- Selective Backup: Specifically ignores node_modules, .git, .next, and dist.
- Zero Visibility: No black terminal windows or pop-ups at login.
- Resource Efficient: Sits at 0% CPU; only wakes up on file changes.
- No-Admin Friendly: Works within standard user permissions.

---

## 🛠️ Installation & Setup

### 1. Create the Script Folder
Create a folder named C:\Scripts. This will host your sync engine.

### 2. Create the PowerShell Engine (OneDriveSync.ps1)
Create a file named C:\Scripts\OneDriveSync.ps1 and paste your PowerShell script inside. 
(Ensure your $Source and $Destination paths are correct).

### 3. Create the Ghost Launcher (GhostLaunch.vbs)
To hide the black console window, create C:\Scripts\GhostLaunch.vbs and paste the following:

Set objShell = CreateObject("WScript.Shell")
objShell.Run "powershell.exe -ExecutionPolicy Bypass -File ""C:\Scripts\OneDriveSync.ps1""", 0, True

---

## 🕒 Task Scheduler Configuration
This makes the sync start automatically (and invisibly) when you log in.

1. Open Task Scheduler and click "Create Task" (not Basic Task).
2. General Tab:
   - Name: OneDrive_Source_Sync
   - Security: Select "Run only when user is logged on".
   - Hidden: CHECK THIS BOX.
3. Triggers Tab:
   - New > Begin the task: "At log on".
4. Actions Tab:
   - Action: "Start a program".
   - Program/script: wscript.exe
   - Add arguments: "C:\Scripts\GhostLaunch.vbs" (include the quotes).
   - Start in: C:\Scripts
5. Settings Tab:
   - Uncheck "Stop the task if it runs longer than...".
   - Check "If the task fails, restart every: 1 minute".
   - Dropdown: "Do not start a new instance".

---

## 🔍 Monitoring & Troubleshooting
- Task Manager: Check the "Details" tab for powershell.exe and wscript.exe.
- Logs: View the sync history at %TEMP%\OneDriveSync_Log.txt.
- Status: Task Scheduler should show status "Running" (0x41301).

---

### ⚠️ Disclaimer
This tool uses the Robocopy /MIR command. Deleting a file in your local Source folder will delete it in the OneDrive backup. This is a sync tool, not a long-term archive.