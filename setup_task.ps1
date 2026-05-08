$taskName = "DownloadsFolderOrganization"
$batchFile = "D:\Projects\File Organizer\run_auto.bat"

# Create the action (running the batch file via cmd)
$action = New-ScheduledTaskAction -Execute "C:\Windows\System32\cmd.exe" -Argument "/c `"$batchFile`""

# Create the trigger (at logon)
$trigger = New-ScheduledTaskTrigger -AtLogOn

# Set settings to allow running on battery and start when available
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

# Register the task
Register-ScheduledTask `
    -TaskName $taskName `
    -Action $action `
    -Trigger $trigger `
    -Settings $settings `
    -Description "Automatically organizes downloaded files" `
    -Force

Write-Host "Task '$taskName' has been registered successfully."

    