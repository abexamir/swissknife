# swissknife

A slim container image with the tools infrastructure jobs need: data transfer over SSH,
loop/btrfs volume handling and network checks. Alpine-based, `linux/amd64` and `linux/arm64`.

```bash
docker run --rm -it ghcr.io/abexamir/swissknife
kubectl run -it --rm debug --image=ghcr.io/abexamir/swissknife -- sh
```

## Tools

| Area | Tools |
|---|---|
| Transfer | rsync, ssh, sshd, scp, curl |
| Storage | losetup, mount, umount, findmnt, blkid, lsblk, btrfs, getfattr/setfattr, getfacl/setfacl |
| Network | mtr, plus busybox ip, ping, nc, nslookup |
| Other | jq, zstd, tini; busybox for the shell and coreutils |

Keep it slim: add a package only when a job needs it. Add the package in `Dockerfile` and its
command in `tools.txt`; CI checks every command in `tools.txt` is on `PATH`.

- Root's password field is `*`, so sshd accepts root public-key logins. No host keys or
  authorized keys are baked in; mount your own.

## Tags

- `latest`: `main`.
- `X.Y.Z`, `X.Y`: release tags `vX.Y.Z`.
- `sha-<commit>`: every build. Pin this or a release tag in workloads.
- `YYYYMMDD`: the weekly rebuild with Alpine security updates.
