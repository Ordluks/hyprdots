pwdir=$(pwd)
conf_dir=$( if [ $XDG_CONFIG_HOME ]; then echo $XDG_CONFIG_HOME; else echo "$HOME/.config"; fi )

function log() {
  echo -e "\033[1m$1\033[0m"
}

function installSome() {
  log "Installing $1..."
  local target=$conf_dir/$1
  mkdir -p $1
  ln -sf $pwdir/$1/* $target
}

log ""
log "Installation begin"
log "Config home is $conf_dir"

installSome waybar
installSome wofi
installSome mako
installSome kitty
installSome hypr

log "Done"
log ""