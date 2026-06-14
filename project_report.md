# UNIX/Linux Lab Final Project Report

## Project Title
Smart Linux Admin Dashboard

## Course
UNIX / Linux Lab

## Project Option
Option 2: Terminal-Based Linux Admin Dashboard

## Team Members
- Mohammed Dhedy
- Younes Hantoly

## Project Description
Smart Linux Admin Dashboard is a Bash-based terminal application that provides a menu for basic Linux administration tasks. The project runs directly inside the Linux terminal and allows users to display system information, view users and groups, manage files, check permissions, analyze log files, create backups, and generate reports.

The project focuses on practical Linux interaction and demonstrates the use of shell scripting, Linux commands, file operations, permissions, pipes, redirection, text-processing tools, backup management, and report generation.

## Project Objectives
- Build a complete terminal-based Bash application.
- Practice Linux file and directory management.
- Use Linux commands inside a practical system.
- Apply shell scripting concepts such as functions, loops, conditions, and case statements.
- Generate reports using redirection.
- Analyze text files using text-processing commands.
- Create backups using Linux commands.

## Main Features

### 1. Show System Information
Displays hostname, current user, date, uptime, kernel information, disk usage, and memory usage.

### 2. Users and Groups Information
Displays current user, user ID information, current user groups, system users, and selected group information.

### 3. File and Directory Manager
Allows users to create files, create directories, list files, copy files, rename files, and remove files inside a safe workspace folder.

### 4. Permission Audit
Displays workspace permissions and checks executable files and world-writable files.

### 5. Text / Log File Analyzer
Analyzes a selected text or log file. It counts lines, searches for keywords, sorts unique lines, extracts the first column, and converts content to uppercase.

### 6. Backup Manager
Creates compressed backups of the workspace and data folders and stores them inside the backups directory.

### 7. Generate Full Report
Generates a complete report inside the reports directory. The report includes system information, disk usage, memory usage, user and group information, workspace contents, permission audit, backup history, and sample log error count.

## Sample Generated Report Information
- Date: Sat Jun 13 11:52:39 PM EEST 2026
- Hostname: mohammed-Virtualbox
- Current User: mohammed
- Sample Log Error Count: 3

## Sample Text Analyzer Result
When using sample.log and searching for ERROR, the script found:
- ERROR Failed to open file
- ERROR Permission denied
- ERROR Network connection failed

## Conclusion
This project helped us apply Linux commands in a real terminal-based system. We practiced Bash scripting, file management, permissions, users and groups, text processing, backup creation, and report generation.
