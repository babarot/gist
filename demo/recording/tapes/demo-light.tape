# demo.tape in gist's light theme, for the README on a light page.
#
# Run with: mise run demo demo-light

Output demo-light.mp4

# The colors of gist's latte theme
Set Theme { "name": "gist-latte", "black": "#5c5f77", "red": "#d20f39", "green": "#40a02b", "yellow": "#df8e1d", "blue": "#1e66f5", "magenta": "#8839ef", "cyan": "#179299", "white": "#bcc0cc", "brightBlack": "#9ca0b0", "brightRed": "#d20f39", "brightGreen": "#40a02b", "brightYellow": "#df8e1d", "brightBlue": "#1e66f5", "brightMagenta": "#8839ef", "brightCyan": "#179299", "brightWhite": "#ccd0da", "background": "#eff1f5", "foreground": "#4c4f69", "selection": "#ccd0da", "cursor": "#4c4f69" }

Set Shell "bash"
Set FontSize 16
Set Width 1400
Set Height 760
Set Padding 20
Set TypingSpeed 60ms
Set Framerate 30

Env DEMO_THEME "latte"
Source steps/demo.tape
