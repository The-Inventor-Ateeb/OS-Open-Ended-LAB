#!/bin/bash
# writes the current time into a log file so we can see that cron ran it
echo "Cron test ran at $(date)" >> /home/user/cron_test.log
