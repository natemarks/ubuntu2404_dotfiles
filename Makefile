.DEFAULT_GOAL := help
.PHONY: gitconfig vim powerline neovim bin gh tailscale uv zoom slack tmux_plugins sesh install_sesh config_tmux treesitter_cli neovim_config reset_neovim_config delete_neovim gnome-terminal nerdfonts ptyxis whisper whisper-clean bin/whisper-stream-bin
DEFAULT_BRANCH := main
SHELL := /bin/bash
PRJ := $(PWD)
COMMIT := $(shell git rev-parse HEAD)
BIN = $(HOME)/bin
BASHRCD = $(HOME)/bashrc.d
HOMETMP = $(HOME)/tmp
POWERLINE = $(HOME)/.config/powerline
# OS = 'Darwin' or 'Linux'
OS = $(shell uname -s)
# get epoch seconds at the start of the make run
EPOCH = $(shell date +%s)
MKDIR = mkdir -p
LN = ln -vs
LNF = ln -vsf
TERMINAL_FONT = UbuntuSansMono Nerd Font Mono 11


help: ## Show this help.
	@fgrep -h "##" $(MAKEFILE_LIST) | fgrep -v fgrep | sed -e 's/\\$$//' | sed -e 's/##//'

configure_npm: ## configure npm to use a different bin and cache directory
	$(MKDIR) $(HOME)/.npm-global
	npm config set cache $(HOME)/.npm-global
	npm config set prefix '~/.npm-global'

nodejs: ## Install NodeJS
	curl -sL https://deb.nodesource.com/setup_22.x | sudo bash -;
	sudo apt -y install nodejs

spotify: ## Install spotify repo and package
	curl -sS https://download.spotify.com/debian/pubkey_5E3C45D7B312C643.gpg | sudo apt-key add - ;
	echo "deb http://repository.spotify.com stable non-free" | sudo tee /etc/apt/sources.list.d/spotify.list;
	sudo apt-get update && sudo apt-get install -y spotify-client

aws_cdk: nodejs configure_npm ## Install AWS CDK
	sudo npm install -g aws-cdk

pyenv: ## install pyenv
	-git clone https://github.com/pyenv/pyenv.git ~/.pyenv

awscli_v2: ## download and install awscliv2
	bash scripts/install_awscli_v2.sh
	$(MKDIR) $(HOME)/.aws
	-rm -f $(HOME)/.aws/config
	$(LN) $(PRJ)/awscli/config  $(HOME)/.aws/config

docker: ## install docker
	bash scripts/install_docker.sh

golang: ## install golang
	bash scripts/install_go.sh

packer: ## install docker/home/natepm/.config/powerline/themes/shell/default_leftonly.json

bin: bin/whisper-stream-bin ## create and configure $HOME/bin
	$(MKDIR) $(HOME)/bin
	-rm -f $(HOME)/bin/encrypt
	$(LN) $(PRJ)/bin/encrypt $(HOME)/bin/encrypt
	-rm -f $(HOME)/bin/decrypt
	$(LN) $(PRJ)/bin/decrypt $(HOME)/bin/decrypt
	-rm -f $(HOME)/bin/search_zsh_history
	$(LN) $(PRJ)/bin/search_zsh_history $(HOME)/bin/search_zsh_history
	-rm -f $(HOME)/bin/symm_encrypt
	$(LN) $(PRJ)/bin/symm_encrypt.sh $(HOME)/bin/symm_encrypt
	-rm -f $(HOME)/bin/symm_decrypt
	$(LN) $(PRJ)/bin/symm_decrypt.sh $(HOME)/bin/symm_decrypt
	-rm -f $(HOME)/bin/aws_instance_id_from_private_ip.sh
	$(LN) $(PRJ)/bin/aws_instance_id_from_private_ip.sh $(HOME)/bin/aws_instance_id_from_private_ip.sh
	-rm -f $(HOME)/bin/tm-governance.sh
	$(LN) $(PRJ)/bin/tm-governance.sh $(HOME)/bin/tm-governance.sh
	-rm -f $(HOME)/bin/prune_grep.sh
	$(LN) $(PRJ)/bin/prune_grep.sh $(HOME)/bin/prune_grep.sh
	-rm -f $(HOME)/bin/delete_chars.sh
	$(LN) $(PRJ)/bin/delete_chars.sh $(HOME)/bin/delete_chars.sh
	-rm -f $(HOME)/bin/safe_git_pull.sh
	$(LN) $(PRJ)/bin/safe_git_pull.sh $(HOME)/bin/safe_git_pull.sh
	-rm -f $(HOME)/bin/tmux-dev-setup
	$(LN) $(PRJ)/bin/tmux-dev-setup $(HOME)/bin/tmux-dev-setup
	-rm -f $(HOME)/bin/keyboard-setup
	$(LN) $(PRJ)/bin/keyboard-setup $(HOME)/bin/keyboard-setup
	-rm -f $(HOME)/bin/t-kill
	$(LN) $(PRJ)/bin/t-kill $(HOME)/bin/t-kill
	-rm -f $(HOME)/bin/nv-switch
	$(LN) $(PRJ)/bin/nv-switch $(HOME)/bin/nv-switch
	-rm -f $(HOME)/bin/ec2_session.sh
	$(LN) $(PRJ)/bin/ec2_session.sh $(HOME)/bin/ec2_session.sh
	-rm -f $(HOME)/bin/admin_merge_pr.sh
	$(LN) $(PRJ)/bin/admin_merge_pr.sh $(HOME)/bin/admin_merge_pr.sh
	@if [ -f $(PRJ)/bin/whisper-stream-wrapper.sh ]; then \
		rm -f $(HOME)/bin/whisper-stream; \
		$(LN) $(PRJ)/bin/whisper-stream-wrapper.sh $(HOME)/bin/whisper-stream; \
	fi
	@if [ -d $(PRJ)/bin/models ]; then \
		rm -rf $(HOME)/bin/models; \
		$(LN) $(PRJ)/bin/models $(HOME)/bin/models; \
	fi

$(HOME)/tmp: ## make sure $HOME/tmp
	$(MKDIR) $(HOME)/tmp

$(HOME)/projects: ## make sure $HOME/tmp
	$(MKDIR) $(HOME)/projects

keyboard-autostart: ## configure keyboard setup to run on login
	$(MKDIR) $(HOME)/.config/autostart
	-rm -f $(HOME)/.config/autostart/keyboard-setup.desktop
	$(LN) $(PRJ)/autostart/keyboard-setup.desktop $(HOME)/.config/autostart/keyboard-setup.desktop

home: bin $(HOME)/tmp $(HOME)/projects ## configure home directory

powerline: ## install and configure powerline
	$(MKDIR) $(POWERLINE)
	cp -R $(PRJ)/powerline/themes $(POWERLINE)
	cp -R $(PRJ)/powerline/colorschemes $(POWERLINE)

bash: ## configure bash environment
	$(MKDIR) $(BASHRCD)
	$(MKDIR) $(HOMETMP)
	# some desc
	$(LN) $(PRJ)/bashrc.d/add_home_bin_to_path.sh  $(BASHRCD)/add_home_bin_to_path.sh
	$(LN) $(PRJ)/bashrc.d/rustup_path.sh  $(BASHRCD)/rustup_path.sh
	$(LN) $(PRJ)/bashrc.d/neovim.sh  $(BASHRCD)/neovim.sh
	$(LN) $(PRJ)/bashrc.d/aliases.sh  $(BASHRCD)/aliases.sh
	$(LN) $(PRJ)/bashrc.d/aws_functions.sh $(BASHRCD)/aws_functions.sh
	$(LN) $(PRJ)/bashrc.d/bash_functions.sh $(BASHRCD)/bash_functions.sh
	$(LN) $(PRJ)/bashrc.d/bash_powerline.sh $(BASHRCD)/bash_powerline.sh
	$(LN) $(PRJ)/bashrc.d/bash_settings.sh $(BASHRCD)/bash_settings.sh
	$(LN) $(PRJ)/bashrc.d/editor.sh  $(BASHRCD)/editor.sh
	$(LN) $(PRJ)/bashrc.d/fzf.sh  $(BASHRCD)/fzf.sh
	$(LN) $(PRJ)/bashrc.d/git_aliases.sh $(BASHRCD)/git_aliases.sh
	$(LN) $(PRJ)/bashrc.d/git_functions.sh $(BASHRCD)/git_functions.sh
	$(LN) $(PRJ)/bashrc.d/go.sh $(BASHRCD)/go.sh
	$(LN) $(PRJ)/bashrc.d/npm.sh $(BASHRCD)/npm.sh
	$(LN) $(PRJ)/bashrc.d/ohmyzsh_git_aliases.sh  $(BASHRCD)/ohmyzsh_git_aliases.sh
	$(LN) $(PRJ)/bashrc.d/packer.sh $(BASHRCD)/packer.sh
	$(LN) $(PRJ)/bashrc.d/ssh_aliases.sh $(BASHRCD)/ssh_aliases.sh
	$(LN) $(PRJ)/bashrc.d/temp_aliases.sh  $(BASHRCD)/temp_aliases.sh
	$(LN) $(PRJ)/bashrc.d/terragrunt_aliases.sh  $(BASHRCD)/terragrunt_aliases.sh
	$(LN) $(PRJ)/bashrc.d/zoxide.sh $(BASHRCD)/zoxide.sh
	$(LN) $(PRJ)/bashrc.d/tmux_aliases.sh $(BASHRCD)/tmux_aliases.sh
	$(LN) $(PRJ)/bashrc.d/flatpak.sh $(BASHRCD)/flatpak.sh
	$(LN) $(PRJ)/bashrc.d/docker.sh $(BASHRCD)/docker.sh
	$(LN) $(PRJ)/bashrc.d/kubectl_autocomplete.sh $(BASHRCD)/kubectl_autocomplete.sh
	$(LN) $(PRJ)/bashrc.d/pyenv.sh $(BASHRCD)/pyenv.sh
	$(LN) $(PRJ)/bashrc.d/claude.sh $(BASHRCD)/claude.sh
	$(LN) $(PRJ)/bashrc.d/ollama.sh $(BASHRCD)/ollama.sh
	$(LN) $(PRJ)/bashrc.d/tailscale_aliases.sh $(BASHRCD)/tailscale_aliases.sh
	$(LN) $(PRJ)/bashrc.d/timer_functions.sh $(BASHRCD)/timer_functions.sh
	sed -i.$(EPOCH) '/\.bashrc\.local/d' $(HOME)/.bashrc
	echo '. $(HOME)/.bashrc.local' >> $(HOME)/.bashrc
	$(LN) $(PRJ)/bashrc.local $(HOME)/.bashrc.local

# a real ~/.gitconfig (e.g. written by `git config --global`) holds machine-specific settings:
# keep it as ~/.gitconfig.local, which the repo gitconfig includes, or back it up if that exists
gitconfig: ## symlink ~/.gitconfig; an existing real file is kept as ~/.gitconfig.local
	@if [[ -f $(HOME)/.gitconfig && ! -L $(HOME)/.gitconfig ]]; then \
		if [[ -e $(HOME)/.gitconfig.local ]]; then \
			mv -v $(HOME)/.gitconfig $(HOME)/.gitconfig.$(EPOCH).backup; \
		else \
			mv -v $(HOME)/.gitconfig $(HOME)/.gitconfig.local; \
		fi; \
	fi
	-rm -f $(HOME)/.gitconfig
	$(LN) $(PRJ)/gitconfig $(HOME)/.gitconfig

kubectl: ## install kubectl
	bash scripts/install_kubectl.sh

gh: ## install github cli
	bash scripts/install_gh_cli.sh

azure_cli: ## install or upgrade azure cli to the latest version
	bash scripts/install_azure_cli.sh

tailscale: ## install or upgrade tailscale to the latest version
	bash scripts/install_tailscale.sh

uv: ## install or upgrade uv to the latest version
	bash scripts/install_uv.sh

zoom: ## install or upgrade zoom to the latest version
	bash scripts/install_zoom.sh

slack: ## install or upgrade slack to the latest version
	bash scripts/install_slack.sh

chrome: ## install or upgrade google chrome from Google's apt repo
	bash scripts/install_chrome.sh

glow: ## install glow (markdown renderer)
	bash scripts/install_glow.sh

ollama: ## install ollama (pinned) and run it as a user service with OLLAMA_MODELS=~/ollama-models
	bash scripts/install_ollama.sh

stayback: ## configure stayback
	$(MKDIR) $(HOME)/.stayback
	$(HOME)/bin/decrypt $(PWD)/stayback.json.gpg
	$(LN) $(PRJ)/stayback.json  $(HOME)/.stayback.json

vim: ## configure vim
	$(LN) $(PRJ)/vim/vimrc  $(HOME)/.vimrc

shellcheck: ## shellcheck project files. skip ohmyzsh_git_aliases.sh file
	find . -type f -name "*.sh" ! -name 'ohmyzsh_git_aliases.sh' -exec "shellcheck" "--format=gcc" {} \;
	shellcheck --format=gcc bin/encrypt
	shellcheck --format=gcc bin/decrypt
	shellcheck --format=gcc bin/nv-switch

packages: ## install required packages
	sudo add-apt-repository -y ppa:git-core/ppa;
	sudo apt-get -y update;
	sudo apt-get install -y \
	usb-creator-gtk \
	curl \
	git \
	tree \
	feh \
	age \
	pre-commit \
	libimage-exiftool-perl \
	fd-find \
	make \
	wget \
	zip \
	vlc \
	gnome-clocks \
	pipewire-bin \
	flatpak \
	unzip \
	nautilus-admin \
	fzf \
	zoxide \
	hugo \
	ripgrep \
	silversearcher-ag \
	jq \
	fonts-powerline \
	dconf-cli \
	uuid-runtime \
	tmux \
	shellcheck \
	shfmt \
	hunspell \
	build-essential \
	cmake \
	libsdl2-dev \
	libssl-dev \
	zlib1g-dev \
	libbz2-dev \
	libreadline-dev \
	libsqlite3-dev \
	llvm \
	libncurses-dev \
	xz-utils \
	tk-dev \
	libxml2-dev \
	libxmlsec1-dev \
	libffi-dev \
	liblzma-dev \
	apt-transport-https \
	ca-certificates \
	software-properties-common \
	gnupg \
	lsb-release \
	python3-venv \
	postgresql-client \
	xclip \
	wl-clipboard \
	xcape \
	bat \
	eza \
	heif-gdk-pixbuf \
	ffmpeg \
	7zip \
	7zip-rar \
	poppler-utils \
	fd-find \
	sshfs \
	imagemagick \
	pulseaudio-utils \
	sound-theme-freedesktop \
	powerline \
	python3-pip \
	python3-powerline \
	python3-powerline-gitstatus; \
	ARCH=$$(uname -m); \
	if [[ "$$ARCH" == "x86_64" ]]; then \
		sudo apt-get install -y qemu-system-x86 ovmf virtiofsd; \
	elif [[ "$$ARCH" == "aarch64" ]]; then \
		sudo apt-get install -y qemu-system-arm qemu-efi-aarch64 virtiofsd; \
	fi

rm-sesh: ## remove sesh config before replacing
	-rm -rf $(HOME)/.config/sesh

install_sesh: ## install or upgrade sesh to the latest release (pin with VERSION=x.y.z)
	bash scripts/install_sesh.sh

sesh: install_sesh $(HOME)/.config/sesh/sesh.toml ## install sesh and configure it

$(HOME)/.config/sesh/sesh.toml:
	$(MKDIR) $(HOME)/.config/sesh
	-rm -f $(HOME)/.config/sesh/sesh.toml
	$(LN) $(PRJ)/sesh/sesh.toml  $(HOME)/.config/sesh/sesh.toml

nerdfonts: ## install Nerd Fonts (powerline + icon glyphs) to ~/.fonts
	bash scripts/install_nerdfonts.sh UbuntuSans

# UbuntuSansMono matches the stock Ubuntu terminal spacing; JetBrains Mono is noticeably wider
ptyxis: nerdfonts ## configure ptyxis (Ubuntu 25.10+ default terminal) to use a Nerd Font
	gsettings set org.gnome.Ptyxis use-system-font false
	gsettings set org.gnome.Ptyxis font-name '$(TERMINAL_FONT)'
	@echo "Done! Fully quit ptyxis (menu > Quit, or: pkill -f 'ptyxis --gapplication-service') and reopen it;"
	@echo "a running ptyxis does not see newly installed fonts."

gnome-terminal: nerdfonts ## configure gnome-terminal to use Nerd Font for icon support
	@echo "Configuring gnome-terminal to use $(TERMINAL_FONT)..."
	@PROFILE=$$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d \'); \
	gsettings set org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$$PROFILE/ use-system-font false; \
	gsettings set org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$$PROFILE/ font '$(TERMINAL_FONT)'
	@echo "Done! Open a new gnome-terminal window to see the changes."

claude_config: ## symlink Claude Code settings from repo (backs up an existing regular file)
	$(MKDIR) $(HOME)/.claude
	@if [ -f $(HOME)/.claude/settings.json ] && [ ! -L $(HOME)/.claude/settings.json ]; then \
		cp -p $(HOME)/.claude/settings.json $(HOME)/.claude/settings.json.bak.$$(date +%Y%m%d%H%M%S); \
		echo "backed up existing ~/.claude/settings.json"; \
	fi
	-rm -f $(HOME)/.claude/settings.json
	$(LN) $(PRJ)/claude/settings.json $(HOME)/.claude/settings.json

# Repoint ~/.claude/settings.json at claude/$(1); backs up a regular file first.
define link_claude_settings
	$(MKDIR) $(HOME)/.claude
	@if [ -f $(HOME)/.claude/settings.json ] && [ ! -L $(HOME)/.claude/settings.json ]; then \
		cp -p $(HOME)/.claude/settings.json $(HOME)/.claude/settings.json.bak.$$(date +%Y%m%d%H%M%S); \
		echo "backed up existing ~/.claude/settings.json"; \
	fi
	-rm -f $(HOME)/.claude/settings.json
	$(LN) $(PRJ)/claude/$(1) $(HOME)/.claude/settings.json
endef

claude_anthropic_settings: ## point ~/.claude/settings.json at claude/anthropic_settings.json (Anthropic API)
	$(call link_claude_settings,anthropic_settings.json)

claude_bedrock_settings: ## point ~/.claude/settings.json at claude/bedrock_settings.json (AWS Bedrock)
	$(call link_claude_settings,bedrock_settings.json)

claude_login: ## sign in to Anthropic if signed out (usage: make claude_login EMAIL=you@example.com)
	@if claude auth status --json 2>/dev/null | python3 -c 'import json,sys; sys.exit(0 if json.load(sys.stdin).get("loggedIn") else 1)' 2>/dev/null; then \
		echo "already signed in to Anthropic"; \
	elif [ -z "$(EMAIL)" ]; then \
		echo "signed out: run 'make claude_login EMAIL=you@example.com'" >&2; exit 1; \
	else \
		claude auth login --email "$(EMAIL)"; \
	fi

claude_plugins: ## install Claude Code plugins (AWS agent toolkit, mattpocock-skills)
	bash $(PRJ)/scripts/install_claude_plugins.sh

claude: nodejs configure_npm ## install claude cli
	npm install -g @anthropic/claude-cli

vscode: ## install vscode
	bash scripts/install_vscode.

$(HOME)/.tmux/plugins/tpm: ## clone tmux-plugins
	git clone https://github.com/tmux-plugins/tpm $(HOME)/.tmux/plugins/tpm


# order-only (|): plugin updates touch the tpm dir's mtime, which would otherwise force a re-link
$(HOME)/.tmux.conf: | $(HOME)/.tmux/plugins/tpm ## configure tmux
	-rm -f $(HOME)/.tmux.conf
	$(LN) $(PRJ)/tmux/tmux.conf $(HOME)/.tmux.conf

# tpm reads the plugin list from ~/.tmux.conf, so it must be linked first
tmux_plugins: $(HOME)/.tmux.conf ## install or update tmux plugins
	@echo "Installing tmux plugins..."
	$(HOME)/.tmux/plugins/tpm/bin/install_plugins
	$(HOME)/.tmux/plugins/tpm/bin/update_plugins all

config_tmux: $(HOME)/.tmux.conf tmux_plugins ## link tmux.conf, install tpm and tmux plugins

delete_neovim: ## delete neovim config
	-rm -rf $(HOME)/.config/nvim
	-rm -rf $(HOME)/.local/share/nvim

neovim_config: ## clone kickstart.nvim into ~/.config/nvim (skipped if it already exists)
	@if [[ -d $(HOME)/.config/nvim ]]; then \
		echo "$(HOME)/.config/nvim exists; use 'make reset_neovim_config' to replace it"; \
	else \
		bash scripts/nvim-clone.sh; \
	fi

reset_neovim_config: $(HOME)/.tmux.conf delete_neovim ## delete the neovim config + plugin data and re-clone kickstart.nvim
	@$(MAKE) neovim_config

treesitter_cli: ## install or upgrade the tree-sitter CLI to the latest release (pin with TREESITTER_VERSION=x.y.z)
	bash scripts/treesitter-cli.sh

# mason installs pyright with npm; the nodejs target re-adds the apt repo with sudo, so only run it when node is missing
neovim: $(HOME)/.tmux.conf treesitter_cli ## install neovim, tree-sitter, node (if missing) and the kickstart.nvim config
	@command -v node >/dev/null || $(MAKE) nodejs
	bash scripts/install_neovim.sh
	@$(MAKE) neovim_config

uninstall_neovim: ## uninstall neovim version (make uninstall_neovim VERSION=0.12.3 or VERSION=all)
	@if [ -z "$(VERSION)" ]; then \
		echo "Error: VERSION is required. Usage: make uninstall_neovim VERSION=0.12.3"; \
		echo "Use VERSION=all to remove all versions"; \
		exit 1; \
	fi
	bash scripts/uninstall_neovim.sh $(VERSION)

lazygit: ## install or overwrite lazygit with the latest release (pin with VERSION=x.y.z)
	bash scripts/install_lazygit.sh

stylua: ## install or overwrite stylua with the latest release (pin with VERSION=x.y.z)
	bash scripts/install_stylua.sh

betterleaks: ## install or overwrite betterleaks with the latest release (pin with VERSION=x.y.z)
	bash scripts/install_betterleaks.sh

aws_emulator: ## install or overwrite aws-emulator in ~/bin from AWS's signed .deb (no sudo, ~1 GB download)
	bash scripts/install_aws_emulator.sh

cfn_lint: uv ## install or upgrade cfn-lint to the latest release in ~/bin (pin with VERSION=x.y.z)
	bash scripts/install_cfn_lint.sh

cfn_validate: ## install or overwrite cfn-validate with the latest release (pin with VERSION=x.y.z)
	bash scripts/install_cfn_validate.sh

cfn_guard: ## install or overwrite cfn-guard with the latest release (pin with VERSION=x.y.z)
	bash scripts/install_cfn_guard.sh

aws_dev_tools: aws_emulator cfn_lint cfn_validate cfn_guard ## install aws-emulator, cfn-lint, cfn-validate and cfn-guard in ~/bin

rustup: ## install or upgrade rustup and the default toolchain to the latest release
	bash scripts/install_rustup.sh

cargo_tools: rustup ## install or upgrade standard cargo tools (cargo-audit, cargo-deny)
	bash scripts/install_cargo_tools.sh

rust: cargo_tools ## install rustup, toolchain components, and standard cargo tools

ec2list: ## install ec2list
	bash scripts/install_ec2list.sh

hali: ## install or overwrite hali in ~/bin from the newest tarball in ~/projects/hali/dist (override with HALI_DIST_DIR=)
	bash scripts/install_hali.sh

hybrid_utils: ## install or overwrite hybrid_utils (ecs-tasks, task-images, ...) with the latest release (pin with VERSION=vX.Y.Z)
	bash scripts/install_hybrid_utils.sh

bin/whisper-stream-bin: ## install whisper.cpp (whisper-stream for voice transcription)
	bash scripts/install_whisper.sh

whisper: bin/whisper-stream-bin ## convenience target for whisper installation

whisper-clean: ## remove whisper.cpp installation
	bash scripts/install_whisper.sh delete
	-rm -f bin/whisper-stream-bin
	-rm -f bin/whisper-stream-wrapper.sh
	-rm -f $(HOME)/bin/whisper-stream

ssh-config: ## ssh config
	$(LN) $(PRJ)/ssh/config  $(HOME)/.ssh/config

rm-bash: ## remove bashrc config before replacing
	-rm -rf $(BASHRCD)
	-rm -f $(HOME)/.bashrc.local

rm-gpg: ## cleanup gpg scripts before replacing
	-rm -f $(BIN)/encrypt
	-rm -f $(BIN)/decrypt

rm-powerline: ## remove the powerline files before replacing
	-rm -f $(POWERLINE)/colorschemes/default.json
	-rm -f $(POWERLINE)/themes/shell/default.json

rm-ssh-config: ## remove gitconfig before replacing
	-rm -f $(HOME)/.ssh/config

rm-gitconfig: ## remove gitconfig before replacing
	-rm -f $(HOME)/.gitconfig

undo_edits: ## the build process has to edit files. run this to put things back
	git reset HEAD --hard
	git clean -f

remove-all: rm-bash rm-gpg rm-powerline rm-ssh-config rm-gitconfig ## destroy everything you love

all: packages bin powerline bash gitconfig ssh-config kubectl pyenv lazygit golang docker nodejs sesh config_tmux nerdfonts ## configure everything
