#!/bin/bash

echo "🚀 Starting DevOps environment setup..."

# Base directories
DIRS=("logs" "configs" "scripts")

# Create directories if they don't exist
for dir in "${DIRS[@]}"; do
    if [ -d "$dir" ]; then
        echo "Directory already exists: $dir"
    else
        mkdir "$dir"
        echo "Created directory: $dir"
    fi
done

# Create files
LOG_FILE="logs/system.log"
CONF_FILE="configs/app.conf"
SCRIPT_FILE="scripts/backup.sh"

# system.log
if [ ! -f "$LOG_FILE" ]; then
    echo "System initialized successfully." > "$LOG_FILE"
    echo "Created file: $LOG_FILE"
fi

# app.conf
if [ ! -f "$CONF_FILE" ]; then
    echo "APP_ENV=production" > "$CONF_FILE"
    echo "Created file: $CONF_FILE"
fi

# backup.sh
if [ ! -f "$SCRIPT_FILE" ]; then
    echo "#!/bin/bash" > "$SCRIPT_FILE"
    echo "echo \"Running backup...\"" >> "$SCRIPT_FILE"
    echo "Created file: $SCRIPT_FILE"
fi

# Set permissions
chmod 644 "$LOG_FILE"      # rw-r--r--
chmod 444 "$CONF_FILE"     # r--r--r--
chmod 755 "$SCRIPT_FILE"   # rwxr-xr-x

echo
echo "📁 Directory structure:"
tree

echo
echo "🔐 Permissions overview:"
ls -lR

echo
echo "✅ Setup complete."
