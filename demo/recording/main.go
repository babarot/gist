// recording runs gist against a made-up GitHub, for the recording in the README:
// mise run demo records it. It shows the version in internal/version. Its arguments
// are the CHANGELOG.md the notes of that version are read from, and the theme.
package main

import (
	"fmt"
	"os"

	"github.com/babarot/gist/v2/demo/internal/recording"
)

func main() {
	if len(os.Args) != 3 {
		fmt.Fprintln(os.Stderr, "usage: recording CHANGELOG.md THEME")
		os.Exit(2)
	}
	if err := recording.Run(os.Args[1], os.Args[2]); err != nil {
		fmt.Fprintln(os.Stderr, "recording:", err)
		os.Exit(1)
	}
}
