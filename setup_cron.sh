#!/bin/bash

# Path to the project in WSL (assuming D: is mounted at /mnt/d)
PROJECT_DIR="/mnt/d/Projects/File Organizer"
SCRIPT_PATH="$PROJECT_DIR/auto.py"

echo "Setting up Cron job for WSL Ubuntu..."

# 1. Ensure watchdog is installed in the system python or a venv
# For simplicity, we'll assume the user wants to use a WSL-specific venv or system python
# Check if watchdog is installed
if ! python3 -c "import watchdog" &> /dev/null; then
    echo "Installing watchdog for WSL Python..."
    pip3 install watchdog
fi

# 2. Create a wrapper script to kill Windows instances and start the Linux one
WRAPPER_SCRIPT="$PROJECT_DIR/run_auto_wsl.sh"

cat <<EOF > "$WRAPPER_SCRIPT"
#!/bin/bash
# Kill any existing Windows instances of the script
taskkill.exe /F /FI "IMAGENAME eq pythonw.exe" /FI "COMMANDLINE eq *auto.py*" 2>/dev/null

# Kill any existing Linux instances of the script
pkill -f "python3 \"$SCRIPT_PATH\""

# Start the script in the background
nohup python3 "$SCRIPT_PATH" > "$PROJECT_DIR/organizer_wsl.log" 2>&1 &
EOF

chmod +x "$WRAPPER_SCRIPT"

# 3. Add to crontab if not already there
CRON_JOB="@reboot \"$WRAPPER_SCRIPT\""
(crontab -l 2>/dev/null | grep -v "$WRAPPER_SCRIPT"; echo "$CRON_JOB") | crontab -

echo "Cron job added successfully!"
echo "To start it now, run: $WRAPPER_SCRIPT"
