# What demo.tape and demo-light.tape both do. It is in a directory of its own so that
# it is not recorded by itself. VHS ignores Set in a tape read with Source, so the
# settings are in both tapes: keep them the same.

Hide
Type "export COLORTERM=truecolor PS1='$ ' EDITOR=/data/edit.sh; gist() { /data/.gist-demo /data/.CHANGELOG.md $DEMO_THEME; }; clear"
Enter
Sleep 500ms
Show

Sleep 500ms
Type "gist"
Sleep 400ms
Enter
Sleep 2.5s

# Look over the gists, and the files of one
Type "j"
Sleep 1s
Type "c"
Sleep 2s
Type "c"
Sleep 500ms
Type "j"
Sleep 1.2s
Type "l"
Sleep 900ms
Type "l"
Sleep 1.2s
Type "J"
Sleep 300ms
Type "J"
Sleep 1s

# Narrow the list down, with tab filling in the key and its values
Type "/"
Sleep 1s
Type "vi"
Sleep 800ms
Tab
Sleep 900ms
Tab
Sleep 1.2s
Tab
Sleep 1.5s
Enter
Sleep 900ms
Escape
Sleep 800ms

# The gists starred, with whose they are
Type "2"
Sleep 1.2s
Type "j"
Sleep 900ms
Type "1"
Sleep 800ms

# Edit one, and read the diff before it goes
Type "g"
Sleep 900ms
Enter
Sleep 2.5s
Type "y"
Sleep 2.5s

# The keys, and what is new
Type "?"
Sleep 2s
Type "w"
Sleep 2.5s
Escape
Sleep 500ms
Escape
Sleep 500ms
Type "q"
Sleep 1s
