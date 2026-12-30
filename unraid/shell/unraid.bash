# Lives at /boot/config/shell/unraid.bash, sourced from /root/.bash_profile
alias ll='ls -la --color=auto'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dlog='docker logs -f --tail 100'
alias appdata='cd /mnt/user/appdata'

# Neovim: program, config, plugins and undo history all live on the SSD
N=/mnt/user/appdata/nvim
alias nvim="PATH=$N/tools:\$PATH XDG_CONFIG_HOME=$N/config XDG_DATA_HOME=$N/data XDG_STATE_HOME=$N/state $N/bin/nvim"
alias vim='nvim'
alias vi='nvim'
