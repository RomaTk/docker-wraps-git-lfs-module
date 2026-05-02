# docker-wraps-git-lfs-module
Implements module git-lfs for docker wraps environment.

## Usage
Add `docker-wraps-git-lfs-module` to as submodule to your project:
```bash
git submodule add https://github.com/RomaTk/docker-wraps-git-lfs-module.git modules/<name-you-like>
```

## Wraps:
After that you will have the following wraps available:
- [File - envs.json](./envs.json)
    - `git-lfs-get-latest-version`
    - `git-lfs-download-without-configs`
    - `git-lfs-download-with-configs`
    - `git-lfs-install`
    - `git-lfs-install-test` - only for testing porposes

You can specify which version of git-lfs you want to use by modifying `build.run.before` in `git-lfs-install` wrap. Within:
```bash
source ./env-scripts/git-lfs/install/prepare-before-build.sh && main "<VERSION>" "linux" "./dockers/git-lfs"
```
if no version is specified, latest stable version will be used.

As for git-lfs necessary to use git, it is recommended to use https://github.com/RomaTk/docker-wraps-git-module.git together with this module.

## Requirements

To use you need to have modules:
- https://github.com/RomaTk/docker-wraps-backups-module.git
    - This module will allow to avoid rebuilding images if they are already built.
- https://github.com/RomaTk/docker-wraps-ubuntu-module.git
    - This module will allow to have ubuntu image as base for git-lfs images.
- https://github.com/RomaTk/docker-wraps-install-some-util-module.git
    - This module will provide env-scripts for common way to install some utils in the docker wraps environment.
