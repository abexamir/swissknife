# swissknife: a slim image with the tools infrastructure jobs need.
# Busybox covers the shell and coreutils; add a package only when a job needs it.
FROM alpine:3.22

RUN apk add --no-cache \
      tini curl jq zstd \
      rsync openssh-server openssh-client-default \
      losetup mount umount findmnt blkid lsblk btrfs-progs attr acl \
      mtr \
 # Pubkey-only root logins: OpenSSH refuses accounts whose password field starts with "!".
 && sed -i 's/^root:!/root:*/' /etc/shadow \
 && rm -rf /etc/ssh/ssh_host_* /usr/share/man /usr/share/doc

COPY tools.txt /usr/share/swissknife/tools.txt

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["sh"]
