class HiVoiceTools < Formula
  desc "Native macOS audio toolbox for configuring USB recorder badges"
  homepage "https://github.com/zouchengli/hi-voice-tools"
  url "https://github.com/zouchengli/hi-voice-tools/releases/download/v1.0.1/hi-voice-tools-1.0.1.tar.gz"
  sha256 "e9119205e05d2eb09cc0277484cbb1ba07b8b6d30e307af62952ec580e6d3347"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "./build.sh"
    libexec.install "Build/Hi Voice Tools.app"
    (bin/"hi-voice-tools").write <<~EOS
      #!/bin/bash
      set -eu
      app="#{opt_libexec}/Hi Voice Tools.app"
      case "$#" in
        0) exec /usr/bin/open "$app" ;;
        1) case "$1" in
             --path) echo "$app" ;;
             --version) echo "Hi Voice Tools #{version}" ;;
             -h|--help) echo "Usage: hi-voice-tools [--path|--version]" ;;
             *) echo "Unknown option. Use --help." >&2; exit 2 ;;
           esac ;;
        *) echo "Usage: hi-voice-tools [--path|--version]" >&2; exit 2 ;;
      esac
    EOS
  end

  def caveats
    <<~EOS
      Run hi-voice-tools to open the app or hi-voice-tools --path to locate it.
      Start demo uses two virtual USB drives. No physical badge is required.
    EOS
  end

  test do
    app = libexec/"Hi Voice Tools.app"
    assert_path_exists app/"Contents/MacOS/HiVoiceTools"
    %w[en zh-Hans zh-Hant ja ko].each do |locale|
      assert_path_exists app/"Contents/Resources/#{locale}.lproj/Localizable.strings"
    end
    assert_match version.to_s, shell_output("#{bin}/hi-voice-tools --version")
    assert_equal app.realpath, Pathname(shell_output("#{bin}/hi-voice-tools --path").strip).realpath
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
  end
end
