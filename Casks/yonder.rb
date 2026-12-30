cask "yonder" do
  version "0.2.0-alpha.1"
  sha256 "bc46afcd7aa5df9af73db2c38707c0bafa1ab8c448e21f64290e704042fbe5fe"

  url "https://github.com/Shrishesha4/yonder/releases/download/v#{version}/yonder-#{version}-macos-arm64.zip"
  name "Yonder"
  desc "File explorer for this computer and your servers"
  homepage "https://github.com/Shrishesha4/yonder"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z]+\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map { |release| release["tag_name"]&.[](regex, 1) unless release["draft"] }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "yonder-#{version}-macos-arm64/Yonder.app"
  binary "#{appdir}/Yonder.app/Contents/MacOS/yonder"

  uninstall quit: "fyi.shesha.yonder"

  zap trash: [
    "~/Library/Application Support/yonder",
    "~/Library/Caches/yonder",
  ]

  caveats <<~EOS
    Yonder isn't notarized by Apple, so macOS stops it the first time you open it.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
