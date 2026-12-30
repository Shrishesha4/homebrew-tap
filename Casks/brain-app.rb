cask "brain-app" do
  version "0.1.0-alpha.1"
  sha256 "4d75720cb55aa5326b33b871e78f7e58bcfceaa243d78ed51347b8babd8ab855"

  url "https://github.com/Shrishesha4/brain/releases/download/v#{version}/brain-#{version}-macos-arm64.zip"
  name "Brain"
  desc "Shared memory for all your coding agents"
  homepage "https://github.com/Shrishesha4/brain"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z]+\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map { |release| release["tag_name"]&.[](regex, 1) unless release["draft"] }
    end
  end

  depends_on arch: :arm64
  depends_on formula: "shrishesha4/tap/brain"
  depends_on macos: :ventura

  app "brain-#{version}-macos-arm64/Brain.app"

  uninstall quit: "fyi.shesha.brain"

  zap trash: [
    "~/Library/Application Support/brain",
    "~/Library/Caches/fyi.shesha.brain",
    "~/Library/Preferences/fyi.shesha.brain.plist",
    "~/Library/WebKit/fyi.shesha.brain",
  ]

  caveats <<~EOS
    Start the service, now and at every login:
      brew services start shrishesha4/tap/brain

    Brain isn't notarized by Apple. If macOS stops the app the first time you open it, allow it in
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
