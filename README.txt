Linux Shell Scripts Project - Final Submission

Name: Anoop Reddy Thokala
Mail: anoopreddythokala@gmail.com

This folder contains 5 shell scripts for my Linux System Administration Project.

----------------------------------------
Scripts Included:

1. Task1_disk_alert.sh
   - Checks root disk usage.
   - Sends email alert if usage exceeds threshold (default 80%).
   - Logs to /var/log/disk_alert.log.

2. Task2_old_file_archiver.sh
   - Finds files older than 30 days in /home/kali/Documents/test.
   - Moves those files from /home/kali/Documents/test to /home/kali/Documents/archive

3. Task5_zombie_detector.sh
   - Detects zombie processes.
   - Logs details to /var/log/zombie_processes.log.

4. Task43_extract_usernames.sh
   - Extracts usernames from /etc/passwd.
   - Saves to userlist.txt.

5. Task44_boot_history.sh
   - Displays last 5 system reboots.
   - Prints directly to console.

----------------------------------------
Execution Instructions:

- Make all scripts executable: chmod +x task*.sh
- Run scripts using: sudo ./scriptname.sh
