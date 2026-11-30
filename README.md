# swissknife

One container image with the tools infrastructure jobs need: data transfer, backups, storage,
networking, PostgreSQL and Kubernetes. Alpine-based, `linux/amd64` and `linux/arm64`.

```bash
docker run --rm -it ghcr.io/abexamir/swissknife
kubectl run -it --rm debug --image=ghcr.io/abexamir/swissknife -- bash
```

## Tools

| Area | Tools |
|---|---|
| Transfer and backup | rsync, ssh/sshd/scp/sftp, rclone, restic, curl, wget |
| Archives | tar, gzip, xz, zstd, pigz, pv |
| Storage | util-linux (losetup, mount, findmnt, lsblk, blkid), e2fsprogs, xfsprogs, btrfs-progs, zfs, lvm2, attr, acl |
| Network | mtr, dig, ip, ping, nc, socat, tcpdump, ethtool, iperf3 |
| Debug | ps, htop, lsof, strace |
| Databases | psql, pg_dump (PostgreSQL 17) |
| Other | bash, coreutils, jq, yq, openssl, git, kubectl, vim, tini |

`tools.txt` lists the commands CI checks are on `PATH`. Add a package in `Dockerfile` and its
command in `tools.txt`.

- Root's password field is `*`, so sshd accepts root public-key logins. No host keys or
  authorized keys are baked in; mount your own.
- The `zfs` userland must match the host's ZFS kernel module to manage pools.

## Tags

- `latest`: `main`.
- `X.Y.Z`, `X.Y`: release tags `vX.Y.Z`.
- `sha-<commit>`: every build. Pin this or a release tag in workloads.
- `YYYYMMDD`: the weekly rebuild with Alpine security updates.
