Part 1: DevOps Concepts

Task 1: Problems in the Company's Setup

Problem 1: Slow Deployment

Developers complete features in two weeks, but operations deploys only once every three months. This creates a delay between development and delivery.

DevOps Solution: DevOps uses Continuous Integration and Continuous Delivery (CI/CD) to automate building, testing and deployment. This allows smaller updates to be released more frequently.

Problem 2: Poor Collaboration and Blaming

Developers and operations teams work separately and blame each other when a release fails. There is no shared responsibility.

DevOps Solution: DevOps encourages collaboration, communication and shared responsibility. Both teams work together to identify problems and fix them.

Task 2: Eight Stages of DevOps Lifecycle

Plan – Jira

Code – Git

Build – Maven

Test – JUnit

Release – GitHub

Deploy – Ansible

Operate – Linux

Monitor – Prometheus

Task 3: Five CALMS Pillars

Culture: Team members communicate and help each other instead of blaming one another.

Automation: Use scripts to automate repetitive tasks such as testing and deployment.

Lean: Divide large tasks into smaller tasks and deliver them regularly.

Measurement: Track deployment frequency and failed builds to measure progress.

Sharing: Share knowledge, code and solutions with all team members.

Task 4: DORA Metrics and Three Ways

(a) Four DORA Metrics

Speed Metrics:

Deployment Frequency – How often new code is deployed.

Lead Time for Changes – Time taken for a code change to reach production.

Stability Metrics:

Change Failure Rate – Percentage of deployments that cause failures.

Time to Restore Service – Time required to recover from a service failure.

(b) Three Ways

An automated test that fails a push within minutes – Feedback

A blameless review after an outage – Continual Learning

Releasing small changes every day instead of one big release every quarter – Flow
# Part 2: Linux Command Line

## Part 2, Task 1
Commands:
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux

Output:
/home/mathew_vbox/assignment/linux:
data

/home/mathew_vbox/assignment/linux/data:
archive  reports

/home/mathew_vbox/assignment/linux/data/archive:

/home/mathew_vbox/assignment/linux/data/reports:

Explanation:
`mkdir -p` creates the `reports` and `archive` directories along with any missing parent folders (`assignment`, `linux`, `data`), and `ls -R` lists the full directory tree recursively.

## Part 2, Task 2
Commands:
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l

Output:
total 4
drwxrwxr-x 4 mathew_vbox mathew_vbox 4096 Dec  3 15:17 data
-rw-r----- 1 mathew_vbox mathew_vbox    0 Dec  3 15:35 report.txt
-rwxr-xr-- 1 mathew_vbox mathew_vbox    0 Dec  3 15:35 run.sh

Explanation:
For `report.txt`, mode `640` (`rw-r-----`) gives the owner read and write (`4+2=6`), the group read only (`4`), and others no access (`0`). For `run.sh`, mode `754` (`rwxr-xr--`) gives the owner read, write, and execute (`4+2+1=7`), the group read and execute (`4+1=5`), and others read only (`4`).

![Part 2 Task 2](screenshots/p2t2.png)

## Part 2, Task 3
Commands:
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep "ERROR" server.log | wc -l
grep "WARN" server.log | wc -l
grep "ERROR" server.log | grep "disk"

Output:
5
2
ERROR disk full
ERROR disk full
ERROR disk full

Explanation:
`grep` filters matching lines, the pipe `|` passes those lines to the next command, `wc -l` counts matching lines (`5` for `ERROR` and `2` for `WARN`), and chaining two `grep` commands returns only lines matching both `ERROR` and `disk`.

## Part 2, Task 4
Commands:
sleep 600 &
ps
kill 11184
sleep 600 &
ps
kill -9 11204
ps

Output:
[1] 11184
  PID TTY          TIME CMD
 4339 pts/0    00:00:00 bash
11184 pts/0    00:00:00 sleep
11187 pts/0    00:00:00 ps
[1]+  Terminated              sleep 600
[1] 11204
  PID TTY          TIME CMD
 4339 pts/0    00:00:00 bash
11204 pts/0    00:00:00 sleep
11206 pts/0    00:00:00 ps
[1]+  Killed                  sleep 600
  PID TTY          TIME CMD
 4339 pts/0    00:00:00 bash
11217 pts/0    00:00:00 ps

Explanation:
Plain `kill` sends SIGTERM so the process can exit cleanly and release resources, whereas `kill -9` sends SIGKILL to force immediate termination without cleanup. Use plain `kill` first for normal shutdowns, and use `kill -9` only when a process hangs or ignores termination.

![Part 2 Task 4](screenshots/p2t4.png)

## Part 2, Task 5
Commands:
whoami
groups
sudo apt update

Output:
mathew_vbox
mathew_vbox adm cdrom sudo dip plugdev users lpadmin lxd vboxsf
Hit:1 http://security.ubuntu.com/ubuntu resolute-security InRelease
Hit:2 http://pk.archive.ubuntu.com/ubuntu resolute InRelease
Hit:3 http://pk.archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:4 http://pk.archive.ubuntu.com/ubuntu resolute-backports InRelease
136 packages can be upgraded. Run 'apt list --upgradable' to see them.

Explanation:
Using `sudo` for single commands limits elevated privileges only to the specific command that needs them, reducing the risk of accidental system-wide damage or unauthorized changes compared to staying logged in as `root`.
# Part 3: Git and GitHub

## Part 3, Task 1
Commands:
cd ~/devops-assignment-1
git init
git config user.name
git config user.email

Output:
Reinitialized existing Git repository in /home/mathew_vbox/devops-assignment-1/.git/
Mathew jamil
mathewjamil65@gmail.com

Explanation:
`git init` initializes the Git repository in `devops-assignment-1`, while `git config user.name` and `git config user.email` show the author name and email recorded on commits.

## Part 3, Task 2
Commands:
printf "*.log\ntmp/\n.env\n" > .gitignore
touch README.md answers.md server.log .env
mkdir -p tmp
touch tmp/temp.txt
git status
git add README.md answers.md .gitignore screenshots/
git commit -m "Configure gitignore and core repo files"

Output:
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	new file:   .gitignore
	new file:   README.md

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	answers..md

[main b5bec68] Configure gitignore and core repo files
 2 files changed, 10 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md

Explanation:
Adding `*.log`, `tmp/`, and `.env` to `.gitignore` ignores `server.log`, `tmp/`, and `.env` so they do not show up in `git status` before staging and committing the tracked files.

## Part 3, Task 3
Commands:
echo "DevOps Assignment 1 Repository" >> README.md
git status
git add README.md
git status
git commit -m "Update README in Part 3"

Output:
Changes not staged for commit:
	modified:   README.md

Changes to be committed:
	modified:   README.md

[main c6ad1ce] Update README in Part 3
 1 file changed, 1 insertion(+)

Explanation:
Editing `README.md` places the change in the working directory; `git add README.md` moves it to the staging area; and `git commit` saves it into the repository.

## Part 3, Task 4
Commands:
git branch -M main
git remote add origin git@github.com:mathewjamil/devops-assignment-1.git
git push -u origin main
git remote -v
git log --oneline

Output:
origin	git@github.com:mathewjamil/devops-assignment-1.git (fetch)
origin	git@github.com:mathewjamil/devops-assignment-1.git (push)
c6ad1ce (HEAD -> main) Update README in Part 3
b5bec68 Configure gitignore and core repo files
dd43811 Complete Part 2: Linux command line
84de634 Add Part 2 Task 2 screenshot
e649481 Completed part 1 devops concepts

Explanation:
The empty GitHub repository is added as `origin` using SSH, pushed to `main` with `-u`, and verified with `git remote -v` and `git log --oneline` showing five commits across the assignment parts.

# Part 6 Notes
# Part 4: Branching, Merge Conflicts and Pull Requests

## Part 4, Task 1
Commands:
git checkout -b add-notes
echo "# Notes" > notes.md
git add notes.md
git commit -m "Add notes.md on add-notes branch"
echo "First DevOps note for Part 4." >> notes.md
git add notes.md
git commit -m "Update notes.md on add-notes branch"
git checkout main
git merge add-notes
git branch -d add-notes
git log --oneline --graph

Output:
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
Deleted branch add-notes (was a9e0263).
* a9e0263 (HEAD -> main) Update notes.md on add-notes branch
* 6dda2fb Add notes.md on add-notes branch
* 1231f17 (origin/main) Complete Part 3: Git and GitHub

Explanation:
This merge was a fast-forward merge because `main` had no new commits after `add-notes` branched off, so Git simply moved the `main` branch pointer forward to `a9e0263` without creating a separate merge commit.

## Part 4, Task 2
Commands:
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt on main"
git checkout -b branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Change greeting in branch-a"
git checkout main
git checkout -b branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Change greeting in branch-b"
git checkout main
git merge branch-a
git merge branch-b
cat greeting.txt
printf "Hello from A\nHello from B\n" > greeting.txt
git add greeting.txt
git commit -m "Resolve merge conflict in greeting.txt keeping both greetings"
git branch -d branch-a branch-b

Conflict File Output:
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b

Explanation:
`<<<<<<< HEAD` marks the start of the current branch (`main`) version, `=======` separates the conflicting changes, and `>>>>>>> branch-b` marks the end of the incoming `branch-b` version. Git could not resolve the conflict automatically because both branches modified the same line with different text, requiring manual resolution to keep both greetings.

## Part 4, Task 3
Commands:
git clone git@github.com:<PARTNER_USERNAME>/devops-assignment-1.git
git checkout -b add-mathew-tip
mkdir -p tips
printf "Automate repetitive tasks early.\nKeep commits small and clear.\nTest changes before merging to main.\n" > tips/mathew.md
git add tips/mathew.md
git commit -m "Add DevOps tips from Mathew"
git push -u origin add-mathew-tip

Output:
- My PR to Partner: <PENDING_PARTNER_SESSION_PR_LINK>
- Partner's PR to Me: <PENDING_PARTNER_SESSION_PR_LINK>

Explanation:
Task 3 (partner fork, pull request creation, and code review/merge) will be completed together with the partner and added here before final submission.

## Part 4, Task 4
Commands:
git add answers.md
git commit -m "Start Part 6 section in answers.md, Closes #1"
git push origin main

Output:
Closed Issue Link: https://github.com/mathewjamil/devops-assignment-1/issues/1 (closed in commit c96138f)

Explanation:
Created GitHub Issue #1 titled "Add Part 6 notes" with the `documentation` label and closed it automatically by pushing a commit to `main` whose message contained `Closes #1`[cite: 8].
# Part 5: Services, Environment Variables and SSH

## Part 5, Task 1
Commands:
sudo apt update && sudo apt install -y apache2
sudo systemctl status apache2 --no-pager
sudo systemctl stop apache2
sudo systemctl is-active apache2 || true
sudo systemctl status apache2 --no-pager
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
sudo journalctl -u apache2 --since today --no-pager

Screenshots:
![Part 5 Task 1 - Stopped](screenshots/p5t1_stopped.png)
![Part 5 Task 1 - Enabled and Logs](screenshots/p5t1.png)

Explanation:
`systemctl start` starts the `apache2` service immediately in the current running session, whereas `systemctl enable` configures `apache2` so it starts automatically on subsequent system boots.

## Part 5, Task 2
Commands:
export APP_ENV=staging
echo "$APP_ENV"
printenv APP_ENV
# In a new terminal:
echo "New terminal APP_ENV: [$APP_ENV]"
printenv APP_ENV || echo "Not set in new terminal"

Screenshot:
![Part 5 Task 2](screenshots/p5t2.png)

Explanation:
`export APP_ENV=staging` defines the environment variable only in the current shell session and its child processes, so a newly opened independent terminal does not have it set. To make an environment variable permanent for a user, you add the `export` line to `~/.bashrc` (or `~/.profile` / `~/.zshrc` depending on the shell).
# Part 5: Services, Environment Variables and SSH

## Part 5, Task 1
Commands:
sudo apt update && sudo apt install -y apache2
sudo systemctl status apache2 --no-pager
sudo systemctl stop apache2
sudo systemctl is-active apache2 || true
sudo systemctl status apache2 --no-pager
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
sudo journalctl -u apache2 --since today --no-pager

Screenshots:
![Part 5 Task 1 - Stopped](screenshots/p5t1_stopped.png)
![Part 5 Task 1 - Enabled and Logs](screenshots/p5t1.png)

Explanation:
`systemctl start` starts the `apache2` service immediately in the current running session, whereas `systemctl enable` configures `apache2` so it starts automatically on subsequent system boots.

## Part 5, Task 2
Commands:
export APP_ENV=staging
echo "$APP_ENV"
printenv APP_ENV
# In a new terminal:
echo "New terminal APP_ENV: [$APP_ENV]"
printenv APP_ENV || echo "Not set in new terminal"

Screenshot:
![Part 5 Task 2](screenshots/p5t2.png)

Explanation:
`export APP_ENV=staging` defines the environment variable only in the current shell session and its child processes, so a newly opened independent terminal does not have it set. To make an environment variable permanent for a user, you add the `export` line to `~/.bashrc` (or `~/.profile` / `~/.zshrc` depending on the shell).
# Part 6: Bash Scripting and Cron

## Part 6, Task 1
Script: `scripts/sys_report.sh`
Output:
Hostname: Ubuntu
Date: 2026-12-05
Current User: mathew_vbox
Disk Usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda2        25G  7.0G   17G  31% /

Explanation:
`sys_report.sh` uses command substitution (`$(hostname)` and `$(date +%Y-%m-%d)`) to store the hostname and date in variables, then prints the hostname, date, current user (`$(whoami)`), and root disk usage (`df -h /`).

## Part 6, Task 2
Script: `scripts/backup_linux.sh`
Output:
=== Case 1: Normal Run ===
Backup created: /home/mathew_vbox/assignment/backups/linux-2026-12-05-0730.tar.gz
Exit code: 0
linux/
linux/data/
linux/data/reports/
linux/data/archive/
linux/report.txt
linux/run.sh
linux/server.log
=== Case 2: Missing Source Folder ===
Error: Source folder /home/mathew_vbox/assignment/linux does not exist.
Exit code: 1

Explanation:
`backup_linux.sh` checks whether `~/assignment/linux` exists; if missing, it prints an error to `stderr` and exits with code `1`. Otherwise, it creates `~/assignment/backups` if needed and archives `linux` into `linux-YYYY-MM-DD-HHMM.tar.gz`.

## Part 6, Task 3
Script: `scripts/site_check.sh`
Output:
=== Test 1: Apache2 Running ===
OK
Exit code: 0
=== Test 2: Apache2 Stopped ===
FAIL (000)
Exit code: 1

Explanation:
`site_check.sh` fetches only the HTTP status code of `http://localhost` using `curl -s -o /dev/null -w "%{http_code}"`, prints `OK` with exit code `0` for `200`, or prints `FAIL (<code>)` and exits with code `1` otherwise.

## Part 6, Task 4
Crontab Entry and Log Output:
*/2 * * * * /home/mathew_vbox/devops-assignment-1/scripts/site_check.sh >> /home/mathew_vbox/assignment/cron.log 2>&1
OK
OK

Crontab Time Fields (Not Installed):
- (a) Every day at 14:30: `30 14 * * *`
- (b) Every Monday to Friday at 06:00: `0 6 * * 1-5`

Explanation:
Scheduled `site_check.sh` every 2 minutes using absolute paths and redirected both stdout and stderr (`2>&1`) to `~/assignment/cron.log`.
