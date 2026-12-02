# verbose-tribble

## Description

A Python script that utilizes scheduled Autoruns executions to monitor automatically starting applications and scripts in Windows. A common malware tactic is to enable persistence, and Autoruns is good at finding most of the areas it's possible to establish persistence from.

Entries that VirusTotal flags are shown on a local web page.

![The flagged entries page, rendered from sample data](docs/flagged-entries.png)

*The flagged entries page, shown with sample data.*

### Dependencies

- Python 3.10 or later
- [watchdog](https://pypi.org/project/watchdog/) and [tabulate](https://pypi.org/project/tabulate/) (`pip install -r requirements.txt`)
- [Sysinternals Suite](https://apps.microsoft.com/store/detail/sysinternals-suite/9P7KNL5RWT25?hl=en-us&gl=US) or [Autoruns](https://docs.microsoft.com/en-us/sysinternals/downloads/autoruns)

### Installing

1) Download the project and unzip it to any folder, for example C:\logger. bat.bat and main.py keep their output files in that folder
2) Install the Python dependencies with `pip install -r requirements.txt`
3) Install Autoruns by downloading it and placing the files into "C:\Program Files\SysinternalsSuite". If you install it somewhere else, set `AUTORUNSC` in [config.ini](config.ini)
4) Create the scheduled task. Open PowerShell as administrator in the project folder and run:

   ```powershell
   $task = [xml](Get-Content .\autorunsc.xml -Raw)
   $task.Task.Actions.Exec.Command = '"' + (Join-Path $PWD.ProviderPath bat.bat) + '"'
   Register-ScheduledTask -TaskName autorunsc -Xml $task.OuterXml
   ```

   You can also import autorunsc.xml in Task Scheduler. If the project isn't in C:\logger, change the task's action to point at bat.bat in your folder.

### Executing program

1) Wait for the scheduled task to execute a run, or right-click the created task in Task Scheduler and select Run
2) Execute the Python script [main.py](main.py)
3) Open http://localhost:8080 to see the flagged entries. The page updates after each scan
4) Press Ctrl+C to stop
