cask "queue-focus" do
  version "0.7.4"
  sha256 "c12a4b3e40fe33652390395b7b6b0d6eec7b77c3856ed4dd4d03c5f479911f7f"

  url "https://github.com/michalito/queue-focus/releases/download/v#{version}/QueueFocus-#{version}.dmg"
  name "Queue Focus"
  desc "Task queue in the menu bar that keeps one task in view"
  homepage "https://github.com/michalito/queue-focus"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Queue Focus.app"
  # The sync setup utility lives in the bundle.
  binary "#{appdir}/Queue Focus.app/Contents/Helpers/qf-sync"

  # The build has an ad hoc signature rather than a Developer ID and is not
  # notarised by Apple, so Gatekeeper would refuse the quarantined download.
  # Clear the flag Homebrew set; the sha256 above shows the download is the
  # one published.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Queue Focus.app"]
  end

  uninstall quit: "org.queuefocus.QueueFocus"

  zap trash: [
    "~/Library/Application Support/queue-focus",
    "~/Library/Preferences/org.queuefocus.QueueFocus.plist",
  ]
end
