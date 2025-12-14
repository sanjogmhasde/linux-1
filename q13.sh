#!/bin/bash
# Example: schedule a script.sh at 5 PM daily
echo "0 17 * * * /path/to/script.sh" | crontab -
echo "Task scheduled."

