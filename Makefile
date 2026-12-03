.DEFAULT_GOAL := all

SHELL := /bin/bash

makefile := $(abspath $(lastword $(MAKEFILE_LIST)))
makefile_dir := $(dir $(makefile))

os := $(subst darwin,macos,$(shell uname -s | tr 'A-Z' 'a-z'))

# destination directory
dest ?= $(HOME)

#-------------------------------------------------------------------------------

# dotfile directories {{{

dotfile_dirs :=
dotfile_dirs += $(dest)/.chrome-local-overrides
dotfile_dirs += $(dest)/.cocproxy
dotfile_dirs += $(dest)/.config
dotfile_dirs += $(dest)/.config/alacritty
dotfile_dirs += $(dest)/.config/direnv
dotfile_dirs += $(dest)/.config/direnv/lib
dotfile_dirs += $(dest)/.config/gh-dash
dotfile_dirs += $(dest)/.config/ghostty
dotfile_dirs += $(dest)/.config/git
dotfile_dirs += $(dest)/.config/git/hooks
dotfile_dirs += $(dest)/.config/nekomata
dotfile_dirs += $(dest)/.config/nvim
dotfile_dirs += $(dest)/.config/mise
# dotfile_dirs += $(dest)/.config/ranger
dotfile_dirs += $(dest)/.config/sway
dotfile_dirs += $(dest)/.config/vifm
dotfile_dirs += $(dest)/.config/whipper
dotfile_dirs += $(dest)/.ctags.d
dotfile_dirs += $(dest)/.docker
dotfile_dirs += $(dest)/.ghq
dotfile_dirs += $(dest)/.go
dotfile_dirs += $(dest)/.go/bin
dotfile_dirs += $(dest)/.go/pkg
dotfile_dirs += $(dest)/.go/src
dotfile_dirs += $(dest)/.local
# dotfile_dirs += $(dest)/.nodebrew
# dotfile_dirs += $(dest)/.peco
dotfile_dirs += $(dest)/.pseudo_trash
# dotfile_dirs += $(dest)/.rbenv
dotfile_dirs += $(dest)/.ssh
dotfile_dirs += $(dest)/.ssh/sockets
dotfile_dirs += $(dest)/.vim
dotfile_dirs += $(dest)/.vim/backup
dotfile_dirs += $(dest)/.vim/swap
dotfile_dirs += $(dest)/.vim/undo

ifeq ($(os),macos)
# NOTE: + is space, because GNU Make cannot handle spaces
# see: https://please-sleep.cou929.nu/gnu-make-spaces-in-pathname.html
# see: https://savannah.gnu.org/bugs/index.php?712
# see: https://m-hiyama.hatenablog.com/entry/20140920/1411186147
dotfile_dirs += $(dest)/Memo
dotfile_dirs += $(dest)/Library
dotfile_dirs += $(dest)/Library/Application+Support
dotfile_dirs += $(dest)/Library/Application+Support/Code
dotfile_dirs += $(dest)/Library/Application+Support/Code/User
endif

ifeq ($(os),linux)
dotfile_dirs += $(dest)/.config/Code
dotfile_dirs += $(dest)/.config/Code/User
dotfile_dirs += $(dest)/.urxvt
endif

dotfile_dirs := $(subst +,\\\ ,$(abspath $(strip $(dotfile_dirs))))

# }}}

# symlinks {{{

symlinks :=
symlinks += $(makefile_dir)/alacritty/alacritty.toml $(dest)/.config/alacritty/alacritty.toml
symlinks += $(makefile_dir)/bash/.bash_logout $(dest)/.bash_logout
symlinks += $(makefile_dir)/bash/.bash_profile $(dest)/.bash_profile
symlinks += $(makefile_dir)/bash/.bashrc $(dest)/.bashrc
symlinks += $(makefile_dir)/bash/.bashrc.d $(dest)/.bashrc.d
# symlinks += $(makefile_dir)/ctags/.ctags $(dest)/.ctags
# symlinks += $(makefile_dir)/ctags/.ctagsignore $(dest)/.ctagsignore
symlinks += $(makefile_dir)/direnv/lib/layout_uv.sh $(dest)/.config/direnv/lib/layout_uv.sh
symlinks += $(makefile_dir)/gh-dash/config.yml $(dest)/.config/gh-dash/config.yml
symlinks += $(makefile_dir)/ghostty/config $(dest)/.config/ghostty/config
symlinks += $(makefile_dir)/git/.gitconfig $(dest)/.gitconfig
symlinks += $(makefile_dir)/git/.gitignore $(dest)/.config/git/ignore
symlinks += $(makefile_dir)/git/hooks/pre-commit-gitleaks.sh $(dest)/.config/git/hooks/pre-commit-gitleaks.sh
symlinks += $(makefile_dir)/git/hooks/pre-push-gitleaks.sh $(dest)/.config/git/hooks/pre-push-gitleaks.sh
symlinks += $(makefile_dir)/home-manager $(dest)/.config/home-manager
symlinks += $(makefile_dir)/jujutsu/.jjconfig.toml $(dest)/.jjconfig.toml
# symlinks += $(makefile_dir)/locate/.locate.rc $(dest)/.locate.rc
# symlinks += $(makefile_dir)/mercurial/.hgrc $(dest)/.hgrc
symlinks += $(makefile_dir)/mise/config.toml $(dest)/.config/mise/config.toml
symlinks += $(makefile_dir)/nekomata/.nekomata.json $(dest)/.config/nekomata/.nekomata.json
symlinks += $(makefile_dir)/nekomata/nekomata.lock $(dest)/.config/nekomata/nekomata.lock
symlinks += $(makefile_dir)/nginx/.cocproxy.nginx.conf $(dest)/.cocproxy.nginx.conf
# symlinks += $(makefile_dir)/pt/.ptignore $(dest)/.ptignore
# symlinks += $(makefile_dir)/peco/config.json $(dest)/.peco/config.json
symlinks += $(makefile_dir)/proto/.prototools $(dest)/.prototools
# symlinks += $(makefile_dir)/ranger/commands.py $(dest)/.config/ranger/commands.py
# symlinks += $(makefile_dir)/ranger/rc.conf $(dest)/.config/ranger/rc.conf
# symlinks += $(makefile_dir)/ruby/.gemrc $(dest)/.gemrc
symlinks += $(makefile_dir)/screen/.screenrc $(dest)/.screenrc
# symlinks += $(makefile_dir)/slate/.slate $(dest)/.slate
symlinks += $(makefile_dir)/sshconfig/config $(dest)/.ssh/config
# symlinks += $(makefile_dir)/tern/.tern-project $(dest)/.tern-project
symlinks += $(makefile_dir)/tig/.tigrc $(dest)/.tigrc
symlinks += $(makefile_dir)/tmux/.tmux.conf $(dest)/.tmux.conf
symlinks += $(makefile_dir)/universal-ctags/main.ctags $(dest)/.ctags.d/main.ctags
symlinks += $(makefile_dir)/vifm/vifmrc $(dest)/.config/vifm/vifmrc
# symlinks += $(makefile_dir)/vim/.gvimrc $(dest)/.gvimrc
symlinks += $(makefile_dir)/vim/.vimrc $(dest)/.vimrc
symlinks += $(makefile_dir)/vim/.vimrc $(dest)/.config/nvim/init.vim
symlinks += $(makefile_dir)/wezterm/.wezterm.lua $(dest)/.wezterm.lua
symlinks += $(makefile_dir)/whipper/whipper.conf $(dest)/.config/whipper/whipper.conf

ifeq ($(os),macos)
symlinks += $(makefile_dir)/vscode/settings.json $(dest)/Library/Application+Support/Code/User/settings.json
endif

ifeq ($(os),linux)
symlinks += $(makefile_dir)/sway/config $(dest)/.config/sway/config
symlinks += $(makefile_dir)/vscode/settings.json $(dest)/.config/Code/User/settings.json
symlinks += $(makefile_dir)/xdg/user-dirs.dirs $(dest)/.config/user-dirs.dirs
symlinks += $(makefile_dir)/X11/.Xdefaults $(dest)/.Xdefaults
endif

symlinks := $(subst +,\\\ ,$(abspath $(strip $(symlinks))))

# }}}

# static files {{{

copy_targets :=
copy_targets += $(makefile_dir)/curl/.curlrc $(dest)/.curlrc
copy_targets += $(makefile_dir)/docker/config.json $(dest)/.docker/config.json
copy_targets += $(makefile_dir)/node.js/.npmrc $(dest)/.npmrc
# copy_targets += $(makefile_dir)/ruby/default-gems $(dest)/.rbenv/default-gems
copy_targets += $(makefile_dir)/vim/.vimrc.local $(dest)/.vimrc.local
copy_targets += $(makefile_dir)/wget/.wgetrc $(dest)/.wgetrc

copy_targets := $(abspath $(strip $(copy_targets)))

# }}}

# mode {{{

mode_targets :=
mode_targets += 700 $(dest)/.ssh
mode_targets += 700 $(dest)/.ssh/sockets

# }}}

#-------------------------------------------------------------------------------

define deploy_cp
  if [ -e "$$1" ] || [ -L "$$1" ]
  then
    :
  else
    cp -v "$$0" "$$1"
  fi
endef
export deploy_cp

define deploy_ln
  if [ "$$(readlink "$$1")" = "$$0" ]
  then
    :
  elif [ -e "$$1" ] || [ -L "$$1" ]
  then
    echo "already exists: $$1" >&2
  else
    ln -nsv "$$0" "$$1"
  fi
endef
export deploy_ln

define test_cp
  if [ ! -f "$$1" ]
  then
    echo "not found: $$1" >&2
    exit 1
  fi
endef
export test_cp

define test_mode
  if [ "$$(find "$$1" -prune -perm "$$0" -print)" != "$$1" ]
  then
    echo "incorrect permissions: $$1" >&2
    exit 1
  fi
endef
export test_mode

#-------------------------------------------------------------------------------

.PHONY: all
all: ## output targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(makefile) | awk 'BEGIN { FS = ":.*?## " }; { printf "\033[36m%-30s\033[0m %s\n", $$1, $$2 }'

.PHONY: debug
debug:
	@printf -- '%s\n' $(symlinks) | xargs -n 2 bash -c 'printf -- "src: <%s>\ndst: <%s>\n\n" "$$0" "$$1"'

.PHONY: deploy
deploy: ## deploy dotfiles
	-@printf -- '%s\n' $(dotfile_dirs) | xargs -n 1 bash -c 'mkdir -pv "$$0"'
	-@printf -- '%s\n' $(symlinks)     | xargs -n 2 bash -c "$$deploy_ln"
	-@printf -- '%s\n' $(copy_targets) | xargs -n 2 bash -c "$$deploy_cp"
	-@printf -- '%s\n' $(mode_targets) | xargs -n 2 bash -c 'chmod -v "$$0" "$$1"'
	@echo 'done.'

.PHONY: test
test: ## check deployed files
	@printf -- '%s\n' $(dotfile_dirs) | xargs -n 1 bash -c '[ -d "$$0" ] || echo "$$0 is not found" >&2'
	@printf -- '%s\n' $(symlinks)     | xargs -n 2 bash -c '[ -L "$$1" ] || echo "$$1 is not found" >&2'
	@printf -- '%s\n' $(copy_targets) | xargs -n 2 bash -c "$$test_cp"
	@printf -- '%s\n' $(mode_targets) | xargs -n 2 bash -c "$$test_mode"
	@echo 'done.'

.PHONY: vars
vars: ## print variables
	@$(MAKE) -f $(makefile) -prR | grep '^# makefile' -A 1
