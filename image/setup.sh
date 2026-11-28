#!/bin/bash
# Runs inside the new system (chroot, no network): users, sudo, prompt.
set -e
useradd -m -s /bin/bash user
echo "user:password" | chpasswd
echo "root:password" | chpasswd
echo "user ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/user && chmod 440 /etc/sudoers.d/user
echo "linux-lab" > /etc/hostname
cat >> /home/user/.bashrc <<'RC'
export PS1="\[\e[1;32m\]\u@linux-lab\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ "
export PATH="$PATH:/usr/games"
alias ll="ls -alF" la="ls -A" l="ls -CF"
echo "Welcome to the Linux Lab — a real Debian running in your browser. Try: ls, pwd, man ls"
RC
chown user:user /home/user/.bashrc
apt-get clean && rm -rf /var/lib/apt/lists/* /var/cache/apt/*.bin
