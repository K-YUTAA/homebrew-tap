cask "meeting-recorder" do
  version "1.6.0"
  sha256 "52575fcf9c723e55debcaf3eb7d94483c85aba57dbfc67f49389cbdaa8ab3c47"

  url "https://github.com/K-YUTAA/homebrew-tap/releases/download/v1.6.0/pairwave-macos.zip"
  name "Pairwave"
  desc "Menu bar controller for microphone and desktop audio recording with OBS"
  homepage "https://github.com/K-YUTAA/homebrew-tap"

  depends_on cask: "obs"
  depends_on formula: "ffmpeg"
  depends_on macos: :sonoma

  app "Pairwave.app"
  binary "#{appdir}/Pairwave.app/Contents/MacOS/pairwave"

  caveats <<~EOS
    Open OBS once to complete its initial setup, then quit it before the
    first recording. Grant OBS microphone and system audio recording access
    when macOS asks. The app creates its dedicated OBS recording profile.

    The default audio folder is ~/Music/Pairwave. Recordings are retained
    when this cask is uninstalled.

    This release is an ad-hoc-signed trial build and is not notarized.
  EOS
end
