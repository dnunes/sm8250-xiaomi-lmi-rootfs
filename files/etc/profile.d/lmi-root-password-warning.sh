# Remind interactive logins until first-boot access is locked down.
if [ -e /etc/lmi/initial-root-password ]; then
  printf '\n*** WARNING: root still uses the password generated at first boot (shown on the console login screen).\n*** Change it: lmi-set-root-password\n'
fi
if [ ! -e /etc/lmi/ssh-key-only ]; then
  printf '*** WARNING: SSH accepts root password logins. Install a key (ssh-copy-id) and run: lmi-ssh-key-only\n\n'
fi
