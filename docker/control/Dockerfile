# docker/control/Dockerfile
FROM rockylinux:9

# Install basic packages required for the Ansible control node
RUN dnf -y update && \
    dnf -y install \
        python3 python3-pip \
        openssh-clients sudo \
        vim less && \
    dnf clean all

# Create the ansible user and configure passwordless sudo
RUN useradd -m ansible && \
    echo 'ansible:ansible' | chpasswd && \
    echo 'ansible ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/ansible && \
    chmod 440 /etc/sudoers.d/ansible
    
# Prepare SSH directory so ssh can write known_hosts
RUN mkdir -p /home/ansible/.ssh && \
    chown -R ansible:ansible /home/ansible/.ssh && \
    chmod 700 /home/ansible/.ssh
    
# Create /ansible as root and assign ownership to the ansible user
RUN mkdir -p /ansible && \
    chown ansible:ansible /ansible

# Install Ansible
# Adjust the version as needed
RUN pip3 install --no-cache-dir "ansible-core>=2.15,<2.16"

USER ansible
WORKDIR /ansible
