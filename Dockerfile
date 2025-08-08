FROM alpine

WORKDIR /root
RUN apk add curl python3-dev lua tmux zsh git neovim make gcc build-base 
RUN git clone https://github.com/yremmet/env.git && ln -s env/dotfiles/.config .config && rm -rf .config/nvim/lua/plugins/obsidian.lua
RUN nvim --headless "+Lazy! sync" +qa


