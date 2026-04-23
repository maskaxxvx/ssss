FROM ubuntu:22.04

# Prevent interactive prompts during apt installations
ENV DEBIAN_FRONTEND=noninteractive

# Install OpenSSH and Python3
RUN apt-get update && \
    apt-get install -y openssh-server python3 python3-pip && \
    pip3 install websockify && \
    apt-get clean

# Setup SSH directory
RUN mkdir /var/run/sshd

# Create your SSH user and password (edit "vpnohm" to whatever you prefer)
RUN useradd -m -s /bin/bash vpnohm && \
    echo "vpnohm:vpnohm" | chpasswd

# Configure SSH to allow password authentication
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Copy startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

# The platform will provide a $PORT variable, defaulting to 8000 if not set
ENV PORT=8000
EXPOSE $PORT

# Start the services
CMD ["/start.sh"]
