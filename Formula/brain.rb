class Brain < Formula
  desc "Shared memory for all your coding agents"
  homepage "https://github.com/Shrishesha4/brain"
  url "https://github.com/Shrishesha4/brain/releases/download/v0.1.0-alpha.1/brain-0.1.0-alpha.1-macos-arm64.zip"
  sha256 "4d75720cb55aa5326b33b871e78f7e58bcfceaa243d78ed51347b8babd8ab855"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z]+\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map { |release| release["tag_name"]&.[](regex, 1) unless release["draft"] }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "brain"
    doc.install "THIRD-PARTY.txt"
  end

  # The same name as with install.sh, so that there is never a second one.
  service do
    name macos: "fyi.shesha.brain"
    run [opt_bin/"brain", "serve"]
    keep_alive successful_exit: false
    throttle_interval 30
    process_type :background
    error_log_path var/"log/brain.log"
  end

  def caveats
    <<~EOS
      Connect your agents, for example:
        claude mcp add --scope user brain -- #{opt_bin}/brain mcp
        codex mcp add brain -- #{opt_bin}/brain mcp

      If you installed Brain with install.sh before, take that off first:
        ./install.sh --remove
      Your notes and the search index stay.
    EOS
  end

  test do
    ENV["BRAIN_HOME"] = testpath
    assert_match version.to_s, shell_output("#{bin}/brain --version")
    assert_match "not running", shell_output("#{bin}/brain status")
  end
end
