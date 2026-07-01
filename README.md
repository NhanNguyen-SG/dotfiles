# macOS Dotfiles

Public-safe shell and tool configuration for an Apple Silicon development
workstation.

## Files

- `.zprofile`: initializes Homebrew in login shells
- `.zshrc`: interactive Zsh history, completion, fzf, and aliases
- `.gitconfig.example`: Git defaults with placeholder identity
- `ssh_config.example`: SSH client examples without keys or real host details

## Install manually

Review every file before linking or copying it. Back up existing configuration:

```sh
cp ~/.zprofile ~/.zprofile.backup
cp ~/.zshrc ~/.zshrc.backup
```

Then copy only the files you want:

```sh
cp .zprofile ~/.zprofile
cp .zshrc ~/.zshrc
cp .gitconfig.example ~/.gitconfig
mkdir -p ~/.ssh
cp ssh_config.example ~/.ssh/config
chmod 700 ~/.ssh
chmod 600 ~/.ssh/config
```

Replace placeholder Git identity and SSH host values locally. Never commit
private keys, access tokens, credential stores, shell history, or real secrets.
