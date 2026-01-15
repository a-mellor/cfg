# ansible
alias avv='ansible-vault view'
alias ave='ansible-vault edit'

# vim
alias v='vim'
alias n='nvim'

alias tree='tree -C'

# nav
alias c='cd'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias code='cd ~/Documents/code/'

# docker
alias dcu="docker compose up -d"
alias dcd="docker compose down"

# git
alias g='git'
alias ga='git add .; and git status'
alias gap='git add . -p; and git status'
alias gbr='git branch'
alias gca='git commit --amend --no-edit'
alias gcm='git commit -m'
alias gco='git checkout'
alias gd='git diff'
alias gfa='git fetch --all'
alias gfu='git commit --fixup'
alias glo='git log --oneline --decorate -10'
alias gpl='fact && git pull --rebase'
alias gph='git push'
alias gphu='git push -u origin'
alias gphf='git push -f'
alias grbc='git rebase --continue'
alias gri='git rebase --interactive --autosquash origin/main'
alias grm='git rebase -i origin/main'
alias gs='git status'
alias gresest=' git reset HEAD~1 --soft'
alias grsta='git restore --staged'
alias gus='git reset HEAD~'
alias main='git checkout main'
alias wip="git add .; git commit -m 'wip'"
alias wup='wip'
alias stash='git stash'
alias spp='git stash pop'
alias main='gco main'

# facts
alias fact="elinks -dump randomfunfacts.com | sed -n '/^| /p' | tr -d \|"

# bundle exec shortcuts
alias be='bundle exec'
alias ber='bundle exec rspec'
alias bi='bundle install'
alias bes='bin/rails server'
alias bec='bin/rails console'
alias cop='bundle exec rubocop'
alias copa='bundle exec rubocop -A'
alias binr='bin/rspec'
alias kiq='bundle exec sidekiq'

# lint
alias lint='bin/rials dev:lint'
alias lintfix='bin/rails dev:autofix'

# list
alias l='ls'
alias ll='ls -lh'
alias la='ls -a'
alias lla='ls -lah'

# utils
alias speed='curl -s https://raw.githubusercontent.com/sivel/speedtest-cli/master/speedtest.py | python -'
alias config='/usr/bin/git --git-dir=/Users/alexmellor/.cfg/ --work-tree=/Users/alexmellor'

# kube
alias kc='kubectl'
a
