cask "meeting-recorder" do
  version "1.6.1"
  sha256 "9f2499b67c3ad573cc57f901efd5c83b5257a6e29b057c815931961793afb2f0"

  url "https://github.com/K-YUTAA/homebrew-tap/releases/download/v1.6.1/pairwave-macos.zip"
  name "Pairwave"
  desc "Menu bar controller for microphone and desktop audio recording with OBS"
  homepage "https://github.com/K-YUTAA/homebrew-tap"

  depends_on cask: "obs"
  depends_on formula: "ffmpeg"
  depends_on macos: :sonoma

  app "Pairwave.app"
  binary "#{appdir}/Pairwave.app/Contents/Resources/pairwave"

  caveats <<~EOS
    Open Pairwave once in Finder and complete macOS initial app approval
    before using the pairwave command. This trial build is not notarized.

    Open OBS once to complete its initial setup, then quit it before the
    first recording. Grant OBS microphone and system audio recording access
    when macOS asks. The app creates its dedicated OBS recording profile.

    The default audio folder is ~/Music/Pairwave. Recordings are retained
    when this cask is uninstalled.

    This release is an ad-hoc-signed trial build and is not notarized.
  EOS
end
