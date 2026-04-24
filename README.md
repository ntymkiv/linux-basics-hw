1-3.Resource Monitoring (Disk & RAM)

An automated system for monitoring disk space and Ram usage has been configured.
Bash scripts 'disk_monitor.sh' and 'ram_monitor.sh' have been created.
Scripts are configured to log results to '/var/log/disk_monitor.log' and '/var/log/ram_monitor.log'
*systemd timers* are used to trigger the monitoring every hours. Each service is configured with 'Type=oneshot'.
![Disk Status](Screenshots/systemctl-disk-status.png)
![RAM Status](Screenshots/systemctl-ram-status.png)

4.Log watcher + notifications

A system for collecting critical message (WARNING) from monitoring log files hase been configured.
The script automatically checks disk and memory logs, identifies new lines marked 'WARNING', and generates a consolidated entry containing the date/time, warning text, and the server's hostname.
![Journalctl Disk](Screenshots/journalctl-disk.png)
![Journalctl RAM](Screenshots/journalctl-ram.png)
 
5.Inodes Research

After creating 10,000 empty files, the 'df -i' command showed a sharp decrease in the number of free inodes, while the amount of free disk space (in GB) remained virtually unchanged.
![Inodes Before](Screenshots/df-i-before.png)
![Inodes After](Screenshots/df-i-after.png)

Answers to the questions:

1.The system will return a "No space left on device" error.You not be able to create any new files, directories, or symlinks, even if you have free gigabytes of space, because every new object requires a free index description (inode).
2.Because every file occupies exactly 1 inode to store metadata (permissions, owner, timestamps). Since the file are empty, no data blocks are allocated on the disk, leaving the actual disk capacity unchanged.
3.find / -xdev -type d -exec sh -c 'echo "$(find "$1" -maxdepth 1 | wc -l) $1"'_{} \; | sort -rn | head -n 1

6.Sticky Bit

In this section, a dedicated directory '/home/test_sticky' was created to test the functionality of the *Sticky Bit*. The directory was configured with '1777' permissions, where the leading '1' activates the sticky bit, ensuring that while the directory is globally writable, file deletion is restricted.
![Sticky Bit](Screenshots/sticky-bit.png)

Answers to the questions:

1.The 't' stands for the Sticky Bit. It is a special permission bit set on a directory. When you see a lowercase 't', it means both the executable bit ('x') and the sticky bit are set for "others"
2.The most common example is the '/tmp' directory. It allows all ysers to create, read, and write files, but prevents them from deleting files that belong to someone else.
3.The user will receive an "Operation not permitted" error. Even if the directory has '777' permissions (full access for everyone), the sticky bit ensures that 'only the file owner, the directory owner, or the root user' can delete the file.
4.It provides a vital layer of security in multi-user environments. It allow users to share a common space for work (like a project folder or temporary storage) without the risk of users accidentally or maliciously deleting each others data.

7. Git & GitHub Configuration

Branch Management
Branch Protection: Direct pushes to the `main` branch are disabled. All changes are merged via Pull Requests (PR).
Workflow: We use a feature-branch workflow (e.g., creating a branch, pushing it, and creating a PR to merge into `main`).
![Branch Protection](Screenshots/protected-main.png)
![Branch List](Screenshots/git-branch.png)

SSH Configuration for Multiple Keys
To manage different GitHub accounts (e.g., Personal and Work) on the same machine, the `~/.ssh/config` file was configured:

```text
Host github.com-personal
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_personal

Host github.com-work
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_work