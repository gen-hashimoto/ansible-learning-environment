# docker/target/Dockerfile
FROM rockylinux:9

# Install basic packages required for the target node
RUN dnf -y update && \
    dnf -y install \
        openssh-server sudo python3 && \
    dnf clean all

# Configure SSH daemon and generate default host keys
RUN mkdir -p /var/run/sshd && \
    ssh-keygen -A

# Create the ansible user and configure passwordless sudo
RUN useradd -m ansible && \
    echo 'ansible:ansible' | chpasswd && \
    echo 'ansible ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/ansible

# Copy the public key to enable passwordless SSH access for the ansible user
COPY ../../keys/ansible_lab_key.pub /home/ansible/.ssh/authorized_keys

# Set appropriate permissions for the SSH directory and key file
RUN chmod 700 /home/ansible/.ssh && \
    chmod 600 /home/ansible/.ssh/authorized_keys && \
    chown -R ansible:ansible /home/ansible/.ssh

# Disable password authentication for SSH
RUN sed -ri 's/^#?PasswordAuthentication .*/PasswordAuthentication no/' /etc/ssh/sshd_config

EXPOSE 22

# Start the SSH daemon in the foreground
CMD [ "/usr/sbin/sshd", "-D" ]