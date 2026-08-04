if status is-interactive
    # Commands to run in interactive sessions can go here
    starship init fish | source

    alias ls='lsd'
    alias ll='lsd -alF'
    alias icat="kitty +kitten icat"
end

# Tool-auto-injected init (uv, conda/mamba, etc.) lives in conf.d/, see .chezmoiignore.
