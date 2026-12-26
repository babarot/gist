# The demo in the README: read the gists, filter them, edit one and check the diff
# before it is pushed.
#
# Run with: mise run demo
# gist runs for real against a made-up GitHub (demo/internal/recording), whose
# releases are the newest of CHANGELOG.md.

Output demo.mp4

# The colors of gist's default theme
Set Theme { "name": "gist", "black": "#1e1e2e", "red": "#f5a3b5", "green": "#b5f0b0", "yellow": "#ffe5a0", "blue": "#96bfff", "magenta": "#d4b0ff", "cyan": "#94e2d5", "white": "#d0d6e8", "brightBlack": "#706f87", "brightRed": "#f5a3b5", "brightGreen": "#b5f0b0", "brightYellow": "#ffe5a0", "brightBlue": "#96bfff", "brightMagenta": "#d4b0ff", "brightCyan": "#94e2d5", "brightWhite": "#e0e4f0", "background": "#1e1e2e", "foreground": "#e0e4f0", "selection": "#3b3b52", "cursor": "#e0e4f0" }

Set Shell "bash"
Set FontSize 16
Set Width 1400
Set Height 760
Set Padding 20
Set TypingSpeed 60ms
Set Framerate 30

Env DEMO_THEME "default"
Source steps/demo.tape
