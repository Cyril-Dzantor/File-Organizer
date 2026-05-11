# File Organizer

Python script to monitor the Downloads folder and automatically move files into subdirectories based on their extensions.

## Features

- **Directory monitoring**: Uses the `watchdog` library to detect new files.
- **Extension-based sorting**: Sorts files into the following categories:
  - **Documents**: .txt, .pdf, .docx, .pptx
  - **Softwares**: .exe, .msi
  - **Videos**: .mp4, .mov
  - **Archives**: .zip, .rar
  - **Images**: .jpg, .jpeg, .png
- **Duplicate handling**: Renames files if a file with the same name already exists in the destination.
- **Cross-Platform persistence**: Scripts for Windows Task Scheduler and WSL/Linux Crontab.
- **Logging**: Logs file movements and errors to `organizer.log`.

## Installation

### Prerequisites
- Python 3.x
- `watchdog` library

```bash
pip install watchdog
```

## Setup and Persistence

### Windows
To run the script automatically at logon:
1. Open PowerShell as Administrator.
2. Run:
   ```powershell
   .\setup_task.ps1
   ```
This registers a Scheduled Task that executes `run_auto.bat`.

### WSL / Linux
To set up a cron job for the script:
1. Open terminal.
2. Run:
   ```bash
   chmod +x setup_cron.sh
   ./setup_cron.sh
   ```

## Project Structure

- `auto.py`: Main script for monitoring and moving files.
- `setup_task.ps1`: Windows Task Scheduler setup.
- `setup_cron.sh`: WSL/Linux Crontab setup.
- `run_auto.bat`: Batch file to launch the script on Windows.
- `.gitignore`: Excludes virtual environments and logs.
- `organizer.log`: Activity log.
