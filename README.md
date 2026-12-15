# Dotfiles

## Install

Install [Oh My Zsh](https://ohmyz.sh/) in `~/.oh-my-zsh` for the shared Zsh plugins and theme, then run `./install` from the repository root. Dotbot backs up an existing regular `~/.zshrc` before linking the repository version. If you already ran Dotbot, install Oh My Zsh with `--keep-zshrc` to preserve the link, then rerun `./install --only link` to add the custom scripts.

On Arch and Manjaro, the full install also runs the package bootstrap. Use `./install --only link` for links only or `./install --dry-run` to preview the Dotbot tasks. Both commands still run Git submodule setup before invoking Dotbot.

## Optional greetd setup

On a Linux machine that uses greetd with ReGreet and Cage, run the following from the repository root after installing those packages. The command replaces `/etc/greetd/config.toml` and `/etc/greetd/regreet.toml`.

```sh
./dotbot/bin/dotbot -d . -c greetd/install.conf.yaml
```
