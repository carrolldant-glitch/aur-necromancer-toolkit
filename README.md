# AUR Necromancer toolkit

A clone-ready, revision-pinned tree for safely finding neglected AUR package families and carrying one reviewed candidate into an explicitly approved clean-chroot build.

```text
aur-necromancer
    read-only metadata triage and dependency mapping
              |
              v
human selects and reviews one candidate
              |
              v
devpkgcheck
    pinned Git manifest, human approval artifact, optional clean-chroot build
```

`devpkgcheck` is a workflow companion, not a Python import dependency of Necromancer. Both projects use only Python's standard library at runtime.

## Clone the complete tree

```bash
git clone --recurse-submodules https://github.com/carrolldant-glitch/aur-necromancer-toolkit.git
cd aur-necromancer-toolkit
./check.sh
```

If the repository was cloned without submodules:

```bash
git submodule update --init --recursive
```

## Pinned components

| Component | Revision | Verification |
| --- | --- | --- |
| `aur-necromancer` | `fd5973ef9ecaf90e35dcfe273b38ee8ba7c1fcfa` | 18 tests passed |
| `devpkgcheck` | `e75560d3a9e7ec7855a6a4586f735146aaf11f77` (`2.0.1`) | 27 tests passed; release package separately passed a clean-chroot build |

The umbrella repository pins these exact commits. Updating either component is a deliberate reviewed commit, not an automatic moving target.

## Arch requirements

No third-party Python packages are required at runtime.

- Required: `python`, `git`
- Required only for approved clean-chroot execution: `devtools`
- Development and packaging: `python-build`, `python-installer`, `python-setuptools`, `python-wheel`, `shellcheck`

Official Arch packages are documented rather than vendored into this repository.

## Run from the checkout

```bash
PYTHONPATH=aur-necromancer python -m aur_necromancer --help
PYTHONPATH=devpkgcheck/src python -m devpkgcheck --help
```

Necromancer remains read-only: it ranks official AUR metadata and does not execute PKGBUILDs. devpkgcheck does not build until a human has reviewed and pinned the exact manifest and separately requests `--execute`. That execution may invoke Arch's clean-chroot tooling and therefore remains an explicit host-changing decision.

This GitHub repository is a source/tooling archive. It does not adopt, publish, comment on, vote for, or otherwise act on any AUR package.
