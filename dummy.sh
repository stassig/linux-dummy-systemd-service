#!/bin/bash

while true; do
    message="$(date '+%Y-%m-%d %H:%M:%S') Dummy service is running..."

    # Write the message to the service log file.
    echo "$message" >> /var/log/dummy-service.log

    # Print the message so systemd stores it in the journal.
    echo "$message"

    # Wait 10 seconds before writing the next message.
    sleep 10
done