# swissknife: the tools infrastructure jobs need, in one image.
FROM alpine:3.22

RUN apk add --no-cache \
      bash coreutils findutils grep sed gawk diffutils less vim tini tzdata ca-certificates \
      tar gzip xz zstd pigz pv \
      curl wget jq yq-go openssl git \
      rsync openssh-client openssh-server openssh-sftp-server rclone restic \
      util-linux e2fsprogs xfsprogs btrfs-progs lvm2 zfs attr acl \
      mtr bind-tools iproute2 iputils netcat-openbsd socat tcpdump ethtool iperf3 \
      procps htop lsof strace \
      postgresql17-client \
      kubectl \
 # Pubkey-only root logins: OpenSSH refuses accounts whose password field starts with "!".
 && sed -i 's/^root:!/root:*/' /etc/shadow \
 && rm -rf /etc/ssh/ssh_host_* /usr/share/man /usr/share/doc

COPY tools.txt /usr/share/swissknife/tools.txt

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["bash"]
