#!/bin/bash
./health.sh app.log > report-$(date +%F).txt
echo "Report saved as report-$(date +%F).txt"

