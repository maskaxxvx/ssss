#!/bin/bash

# Start SSH daemon in the background
/usr/sbin/sshd -D &

# Start Websockify listening on the PaaS HTTP port, routing to local SSH port 22
echo "Starting Websockify on port ${PORT}..."
websockify ${PORT} 127.0.0.1:22
