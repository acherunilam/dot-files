#!/usr/bin/env bash

set -euo pipefail

################################################################################
# Config before.
################################################################################

if ! sudo grep -q "^$USER ALL=(ALL) NOPASSWD: ALL" /etc/sudoers; then
	echo "$USER ALL=(ALL) NOPASSWD: ALL" | sudo EDITOR='tee -a' visudo
fi

################################################################################
# CLI.
################################################################################

TAPS=(
	domt4/autoupdate
)
for tap in "${TAPS[@]}"; do
	brew tap "$tap"
done
brew trust --command domt4/autoupdate/autoupdate

CLI_APPS=(
	aircrack-ng
	amass
	ansible
	ansible-lint
	apktool
	aria2
	bash
	bash-completion@2
	bat
	bettercap
	bind
	binutils
	binwalk
	blueutil
	brightness
	cabextract
	cliclick
	cmake
	composer
	coreutils
	crunch
	curl
	datamash
	diffutils
	dnsperf
	dos2unix
	e2fsprogs
	exiftool
	expect
	fd
	ffmpeg
	ffms2
	findomain
	findutils
	flac
	fzf
	gawk
	gbevin/tools/receivemidi
	gbevin/tools/sendmidi
	gcalcli
	gcc
	gdown
	gdrive
	gh
	ghidra
	git
	git-extras
	gnu-sed
	gnu-tar
	gnumeric
	go
	handbrake
	hivemq/mqtt-cli/mqtt-cli
	htmlq
	htop
	hydra
	hyper-mcp-rs/tap/hyper-mcp-remote
	icoutils
	icu4c
	iftop
	imagemagick
	img2pdf
	innoextract
	iodine
	iperf3
	ipinfo-cli
	jfarcand/tap/mirroir-mcp
	john-jumbo
	jq
	kuna
	launchctl-completion
	lynis
	mariadb
	mas
	media-info
	midicsv
	miller
	MisterTea/et/et
	mkvtoolnix
	mpv
	mtr
	ncdu
	nethogs
	netmask
	newt
	ngrep
	nmap
	node
	oath-toolkit
	open-completion
	openclaw/tap/peekaboo
	openjdk
	openssh
	opus-tools
	pandoc
	parallel
	pdfgrep
	pdftk-java
	php
	pip-completion
	pipx
	pnpm
	poppler
	pv
	pwgen
	python
	qrencode
	rclone
	rename
	restic
	ripgrep
	rizin
	rsync
	rustup
	sevenzip
	shellcheck
	shfmt
	smartmontools
	socat
	sox
	speedtest-cli
	sponge
	subliminal
	supervisor
	switchaudio-osx
	tcpdump
	telnet
	terminal-notifier
	tesseract
	thefuck
	tmux
	tor
	torsocks
	translate-shell
	trash
	tree
	u-boot-tools
	uni
	util-linux
	uv
	vapoursynth
	vapoursynth-mvtools
	vim
	wabt
	wakeonlan
	watch
	wget
	whois
	winetricks
	xq
	xz
	yara
	ykman
	yq
	yt-dlp
	zbar
	zoxide
	zsh
	zsh-completions
)
brew install "${CLI_APPS[@]}"

################################################################################
# GUI.
################################################################################

GUI_APPS=(
	1password
	1password-cli
	adobe-creative-cloud
	alfred
	android-platform-tools
	appcleaner
	arturia-software-center
	audio-hijack
	balenaetcher
	bartender
	betterdisplay
	bettertouchtool
	bit-slicer
	bricklink-studio
	burp-suite
	calibre
	charles
	chrome-remote-desktop-host
	claude
	cleanshot
	contexts
	copilot-money
	cutter
	daisydisk
	discord
	docker-desktop
	elgato-control-center
	elgato-stream-deck
	fabfilter-pro-c
	fabfilter-pro-q
	fabfilter-pro-r
	fantastical
	firefox
	fluidvoice
	garmin-basecamp
	garmin-express
	gcloud-cli
	google-chrome
	handbrake-app
	ilok-license-manager
	imaging-edge
	inkscape
	insta360-link-controller
	istat-menus
	iterm2
	izotope-product-portal
	keycastr
	logitech-g-hub
	loopback
	macpacker
	meta
	mitmproxy
	monodraw
	musescore
	native-access
	notion
	obs
	pixelsnap
	qflipper
	quicklook-video
	rectangle-pro
	sf-symbols
	signal
	spitfire-audio
	spotify
	steam
	steinberg-download-assistant
	synthesia
	sysex-librarian
	tailscale-app
	telegram
	textual
	tor-browser
	visual-studio-code
	vlc
	waves-central
	whatsapp
	wifi-explorer-pro
	wifispoof
	wireshark-app
	yacreader
	yubico-authenticator
	zoom
)
brew install --cask "${GUI_APPS[@]}"

APP_STORE_APPS="$(awk '{print $1}' <<<"
    1365531024      # 1Blocker
    1569813296      # 1Password for Safari
    937984704       # Amphetamine
    996933579       # AirTurn Manager
    1511935951      # BetterJSON
    424390742       # Compressor
    424389933       # Final Cut Pro
    363738376       # forScore
    1444383602      # Goodnotes
    1481302432      # Instapaper Save
    409035833       # iReal Pro
    409183694       # Keynote
    302584613       # Kindle
    634148309       # Logic Pro
    634159523       # MainStage
    1274495053      # Microsoft To Do
    434290957       # Motion
    409203825       # Numbers
    1451552749      # Open In Webmail
    409201541       # Pages
    639968404       # Parcel
    1529448980      # Reeder
    6471380298      # StopTheMadness Pro
    1482490089      # Tampermonkey
    497799835       # Xcode
")"
# shellcheck disable=SC2086
mas install $APP_STORE_APPS

################################################################################
# Languages.
################################################################################

for lang in golang node python rust; do
	bash "$(dirname "$0")/lib/$lang.sh"
done

################################################################################
# Config after.
################################################################################

# Homebrew
if ! brew autoupdate status 2>/dev/null | grep -q 'installed and running'; then
	mkdir -p ~/Library/LaunchAgents && brew autoupdate start --upgrade
fi
# Services
BREW_SERVICES=(
	supervisor
	tor
)
for service in "${BREW_SERVICES[@]}"; do
	brew services start "$service"
done
# Finder: don't write .DS_Store files on network shares (NFS, SMB, AFP)
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
