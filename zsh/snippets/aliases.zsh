# =============================================================================
# Modern CLI Tools (Assumes tools are installed via Aqua)                  {{{1
# =============================================================================
# Use 'bat' instead of 'cat' for syntax highlighting
if command -v bat >/dev/null 2>&1; then
    alias cat="bat"
fi

# Use 'eza' (or 'exa') instead of 'ls' for better visuals
if command -v eza >/dev/null 2>&1; then
    alias ls="eza --icons=auto"
    alias ll="eza -alF --icons=auto"
    alias la="eza -a --icons=auto"
    alias l="eza -F --icons=auto"
else
    # Fallback to standard ls if eza is not installed
    alias ls="ls --color=auto"
    alias ll="ls -alF"
    alias la="ls -A"
    alias l="ls -CF"
fi
