cask "hi-voice-tools" do
  version "1.1.0"
  sha256 "9e7f51f9483528504d1b0bd21563fdf290306a791789832e9f5cdf154b45a9a4"

  url "https://github.com/zouchengli/hi-voice-tools/releases/download/v#{version}/Hi-Voice-Tools-#{version}-universal.zip"
  name "Hi Voice Tools"
  desc "Audio toolbox for USB badge setup and local recording playback"
  homepage "https://github.com/zouchengli/hi-voice-tools"

  depends_on macos: :sonoma

  app "Hi Voice Tools.app"
  command_wrapper "hi-voice-tools", content: <<~EOS
    #!/bin/bash
    set -eu
    app="#{appdir}/Hi Voice Tools.app"
    usage="Usage: hi-voice-tools [--path|--version]"
    if [[ "$#" -eq 0 ]]; then exec /usr/bin/open "$app"; fi
    if [[ "$#" -ne 1 ]]; then echo "$usage" >&2; exit 2; fi
    case "$1" in
      --path) echo "$app" ;;
      --version) echo "Hi Voice Tools $(/usr/bin/plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist")" ;;
      -h|--help) echo "$usage" ;;
      *) echo "$usage" >&2; exit 2 ;;
    esac
  EOS

  caveats <<~EOS
    The app is ad-hoc signed and has not been notarized by Apple.
    See https://github.com/zouchengli/hi-voice-tools#install for first-launch guidance.
  EOS
end
