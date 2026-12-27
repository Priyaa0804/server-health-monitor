# Server Health Monitor

A bash script that checks the health of a Linux server and saves a dated report.

## What it does
- Shows the date, disk space and memory usage
- Lists the top 5 busiest processes
- Counts ERROR lines in a log file you give it
- Checks whether a service (cron) is running
- Saves the report to a file with today's date in the name

## How to use
```
chmod u+x health.sh run-report.sh
./health.sh app.log
./run-report.sh
```

## What I used
Bash scripting, df, free, ps, grep, if/else, exit codes, output redirection

## What I learned
Write 2 or 3 sentences in your own words about what you learned building this.
