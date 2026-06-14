# Linux Commands Used in the Project

| Command | Purpose |
|---|---|
| mkdir | Create folders |
| ls | List files and directories |
| ls -la | Show detailed file information and permissions |
| touch | Create empty files |
| cp | Copy files |
| mv | Move or rename files |
| rm | Remove files |
| chmod | Add execute permission to the script |
| whoami | Show current user |
| id | Show user ID and group ID information |
| groups | Show user groups |
| date | Show current date and time |
| hostname | Show computer hostname |
| uptime | Show how long the system has been running |
| uname -a | Show kernel and system information |
| df -h | Show disk usage |
| free -h | Show memory usage |
| grep | Search for keywords in text files |
| sort | Sort text lines |
| uniq | Remove duplicate repeated lines |
| cut | Extract columns from text |
| tr | Convert text to uppercase |
| find | Search files by conditions |
| tar | Create compressed backup files |
| cat | Display file content |
| > | Write output to a file |
| >> | Append output to a file |
| pipe | Send output from one command to another |

## Pipe Example
grep "ERROR" data/sample.log | wc -l

This command searches for ERROR lines and counts them.

## Redirection Example
echo "Report Title" > reports/report.txt
date >> reports/report.txt

The first command creates or overwrites the report file. The second command appends the date to the same file.
