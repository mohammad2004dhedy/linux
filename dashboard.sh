#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE="$PROJECT_DIR/workspace"
REPORTS="$PROJECT_DIR/reports"
BACKUPS="$PROJECT_DIR/backups"
LOGS="$PROJECT_DIR/logs"
DATA="$PROJECT_DIR/data"

mkdir -p "$WORKSPACE" "$REPORTS" "$BACKUPS" "$LOGS" "$DATA"

pause_screen() {
    echo
    read -p "Press Enter to continue..."
}

show_system_info() {
    clear
    echo "===== System Information ====="
    echo "Hostname: $(hostname)"
    echo "Current User: $(whoami)"
    echo "Date: $(date)"
    echo
    echo "Uptime:"
    uptime
    echo
    echo "Kernel Information:"
    uname -a
    echo
    echo "Disk Usage:"
    df -h
    echo
    echo "Memory Usage:"
    free -h
    pause_screen
}

show_users_groups() {
    clear
    echo "===== Users and Groups Information ====="
    echo "Current User: $(whoami)"
    echo
    echo "User ID Information:"
    id
    echo
    echo "Current User Groups:"
    groups
    echo
    echo "System Users:"
    cut -d: -f1 /etc/passwd | head -20
    echo
    read -p "Enter a group name to show its information: " group_name
    getent group "$group_name"
    pause_screen
}

file_manager() {
    while true
    do
        clear
        echo "===== File and Directory Manager ====="
        echo "Safe Folder: $WORKSPACE"
        echo "1. Create File"
        echo "2. Create Directory"
        echo "3. List Files"
        echo "4. Copy File"
        echo "5. Move or Rename File"
        echo "6. Remove File"
        echo "7. Back"
        echo "Choose an option:"
        read choice

        case "$choice" in
            1)
                read -p "Enter file name: " file_name
                touch "$WORKSPACE/$file_name"
                echo "File created."
                ;;
            2)
                read -p "Enter directory name: " dir_name
                mkdir -p "$WORKSPACE/$dir_name"
                echo "Directory created."
                ;;
            3)
                ls -la "$WORKSPACE"
                ;;
            4)
                read -p "Enter source file name: " src
                read -p "Enter destination file name: " dest
                if [ -f "$WORKSPACE/$src" ]; then
                    cp "$WORKSPACE/$src" "$WORKSPACE/$dest"
                    echo "File copied."
                else
                    echo "Source file not found."
                fi
                ;;
            5)
                read -p "Enter current file name: " old
                read -p "Enter new file name: " new
                if [ -e "$WORKSPACE/$old" ]; then
                    mv "$WORKSPACE/$old" "$WORKSPACE/$new"
                    echo "File moved or renamed."
                else
                    echo "File not found."
                fi
                ;;
            6)
                read -p "Enter file name to remove: " file_name
                if [ -f "$WORKSPACE/$file_name" ]; then
                    rm "$WORKSPACE/$file_name"
                    echo "File removed."
                else
                    echo "File not found or not a regular file."
                fi
                ;;
            7)
                break
                ;;
            *)
                echo "Invalid choice."
                ;;
        esac

        pause_screen
    done
}

permission_audit() {
    clear
    echo "===== Permission Audit ====="
    echo "Workspace Permissions:"
    ls -la "$WORKSPACE"
    echo
    echo "Executable files:"
    find "$WORKSPACE" -type f -perm /111
    echo
    echo "World-writable files:"
    find "$WORKSPACE" -type f -perm -002
    echo
    echo "Recommended safer permission for normal files:"
    echo "chmod 644 filename"
    pause_screen
}

text_log_analyzer() {
    clear
    echo "===== Text / Log File Analyzer ====="
    echo "Available files in data folder:"
    ls "$DATA"
    echo
    read -p "Enter file name to analyze: " file_name
    file_path="$DATA/$file_name"

    if [ ! -f "$file_path" ]; then
        echo "File not found."
        pause_screen
        return
    fi

    echo
    echo "Line count:"
    wc -l "$file_path"
    echo
    read -p "Enter keyword to search: " keyword
    echo "Search results:"
    grep -n "$keyword" "$file_path"
    echo
    echo "Unique sorted lines:"
    sort "$file_path" | uniq
    echo
    echo "First column:"
    cut -d' ' -f1 "$file_path"
    echo
    echo "Uppercase content:"
    tr '[:lower:]' '[:upper:]' < "$file_path"
    pause_screen
}

backup_manager() {
    clear
    echo "===== Backup Manager ====="
    backup_name="backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    tar -czf "$BACKUPS/$backup_name" "$WORKSPACE" "$DATA" 2>/dev/null
    echo "Backup created:"
    echo "$BACKUPS/$backup_name"
    echo
    echo "Backup list:"
    ls -lh "$BACKUPS"
    pause_screen
}

generate_report() {
    clear
    report_file="$REPORTS/full_report_$(date +%Y%m%d_%H%M%S).txt"

    echo "Smart Linux Admin Dashboard Report" > "$report_file"
    echo "=================================" >> "$report_file"
    echo "Date: $(date)" >> "$report_file"
    echo "Hostname: $(hostname)" >> "$report_file"
    echo "Current User: $(whoami)" >> "$report_file"
    echo "" >> "$report_file"

    echo "System Information:" >> "$report_file"
    uname -a >> "$report_file"
    echo "" >> "$report_file"

    echo "Disk Usage:" >> "$report_file"
    df -h >> "$report_file"
    echo "" >> "$report_file"

    echo "Memory Usage:" >> "$report_file"
    free -h >> "$report_file"
    echo "" >> "$report_file"

    echo "User and Group Information:" >> "$report_file"
    id >> "$report_file"
    groups >> "$report_file"
    echo "" >> "$report_file"

    echo "Workspace Contents:" >> "$report_file"
    ls -la "$WORKSPACE" >> "$report_file"
    echo "" >> "$report_file"

    echo "Permission Audit:" >> "$report_file"
    echo "Executable files:" >> "$report_file"
    find "$WORKSPACE" -type f -perm /111 >> "$report_file"
    echo "World-writable files:" >> "$report_file"
    find "$WORKSPACE" -type f -perm -002 >> "$report_file"
    echo "" >> "$report_file"

    echo "Backup History:" >> "$report_file"
    ls -lh "$BACKUPS" >> "$report_file" 2>/dev/null
    echo "" >> "$report_file"

    echo "Sample Log Error Count:" >> "$report_file"
    grep "ERROR" "$DATA/sample.log" | wc -l >> "$report_file"

    echo "Report generated successfully:"
    echo "$report_file"
    echo
    cat "$report_file"
    pause_screen
}

main_menu() {
    while true
    do
        clear
        echo "===================================="
        echo " Smart Linux Admin Dashboard"
        echo "===================================="
        echo "1. Show System Information"
        echo "2. Users and Groups Information"
        echo "3. File and Directory Manager"
        echo "4. Permission Audit"
        echo "5. Text / Log File Analyzer"
        echo "6. Backup Manager"
        echo "7. Generate Full Report"
        echo "8. Exit"
        echo "===================================="
        read -p "Choose an option: " option

        case "$option" in
            1)
                show_system_info
                ;;
            2)
                show_users_groups
                ;;
            3)
                file_manager
                ;;
            4)
                permission_audit
                ;;
            5)
                text_log_analyzer
                ;;
            6)
                backup_manager
                ;;
            7)
                generate_report
                ;;
            8)
                echo "Goodbye."
                exit 0
                ;;
            *)
                echo "Invalid option."
                pause_screen
                ;;
        esac
    done
}

main_menu
