cask "hi-voice-tools" do
  version "1.0.2"
  sha256 "0b7c3af07cb5a7de3e23cb65dc04682ca3db1f81c2b41a88ee52144ad87f0117"

  url "https://github.com/zouchengli/hi-voice-tools/releases/download/v#{version}/Hi-Voice-Tools-#{version}-universal.zip"
  name "Hi Voice Tools"
  desc "Audio toolbox for configuring USB recording badges"
  homepage "https://github.com/zouchengli/hi-voice-tools"

  depends_on macos: ">= :sonoma"

  app "Hi Voice Tools.app"
  binary "#{appdir}/Hi Voice Tools.app/Contents/Resources/hi-voice-tools"

  caveats <<~EOS
    The app is ad-hoc signed and has not been notarized by Apple.
    See https://github.com/zouchengli/hi-voice-tools#install for first-launch guidance.
  EOS
end
