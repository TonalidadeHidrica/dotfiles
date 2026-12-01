set LOCAL_FISH (dirname (status --current-filename))/local.fish
if [ -e $LOCAL_FISH ]
  source $LOCAL_FISH
end

# pipenv の補完
# eval (pipenv --completion)

# ssh-agent の環境変数を固定する
set SSH_AUTH_SOCK ~/.ssh/ssh-agent-socket
export SSH_AUTH_SOCK  # ←この行がないと肝心の ssh-agent に環境変数が行かないよ！
# SSH_AGENT_PID は諦めです

# tree コマンドを必ず色付け(-C)、日本語表示可能に(-N: show character as-is)
alias tree="tree -CN"
# less コマンドを必ずas-isで表示(色付け出力とかを色がついた状態で受け取る)(-X)
alias less="less -R"

# Escキー（正確にはMetaキー）が押されたあと、それが「Esc」と解釈されるまでのミリ秒数
# Meta+Something は一生使わないと仮定して、 0ms に……しようかとおもったらできないらしいんで、 10ms にする
set fish_escape_delay_ms 10

# さよならvim、こんにちはneovim
if type -q nvim
  alias vim=nvim
  alias ovim='\\vim'
end

if [ -e $HOME/.opam/opam-init/init.fish ]
  # opam configuration
  source $HOME/.opam/opam-init/init.fish > /dev/null 2> /dev/null; or true
end

# # Homebrew Command Not Found
# #https://github.com/Homebrew/homebrew-command-not-found
# # Mac 環境で、存在しないコマンドを打ったときにコマンドの所在を教える (to use this command, install ...)
# # 遅すぎるので無効化
# if type -q brew
#    set HB_CNF_HANDLER (brew --repository)"/Library/Taps/homebrew/homebrew-command-not-found/handler.fish"
#    if test -f $HB_CNF_HANDLER
#       source $HB_CNF_HANDLER
#    end
# end

# PHPBrew
# https://github.com/phpbrew/phpbrew/blob/master/README.ja.md
if [ -e /Users/seasellsheshell/.phpbrew/phpbrew.fish ]
	source /Users/seasellsheshell/.phpbrew/phpbrew.fish
end

set -x N_PREFIX "$HOME/n"; contains "$N_PREFIX/bin" $PATH; or set -a PATH "$N_PREFIX/bin"  # Added by n-install (see http://git.io/n-install-repo).

# Pyenv
if type -q pyenv
	pyenv init - | source
end

if type -q win32yank.exe
	alias pbcopy="xsel -i -b"
	alias pbpaste='xsel -o -b | sed \'s/\r$//\''
end

# if type -q jenv
# 	jenv init - | source
# 	jenv enable-plugin export
# end

# pnpm
set -gx PNPM_HOME '/home/ryuhohide/.local/share/pnpm'
if test "$PATH[1]" != "$PNPM_HOME/bin"
  set -gx PATH "$PNPM_HOME/bin" $PATH
end
# pnpm end
