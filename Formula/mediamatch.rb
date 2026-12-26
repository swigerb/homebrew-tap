class Mediamatch < Formula
  desc "Match metadata and organize media files"
  homepage "https://github.com/swigerb/MediaMatch"

  if OS.mac?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.1.3/MediaMatch-CLI-1.1.3-osx-arm64.tar.gz"
    sha256 "e850d15f83a9b2dd330229420d3d4ff92d7d78658075f5010122c3911cbd7cd2"
  elsif OS.linux?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.1.3/MediaMatch-CLI-1.1.3-linux-x64.tar.gz"
    sha256 "8fb772806a3702035620f794d55764b239a52b6b8ee9f48d7f501c8f544a956b"
  end

  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "mediamatch"
    doc.install "LICENSE.txt", "THIRD_PARTY_NOTICES.md", "THIRD_PARTY_LICENSES"
  end

  test do
    ENV["MEDIAMATCH_SETTINGS_DIR"] = testpath/"settings"
    ENV["MEDIAMATCH_LOG_DIR"] = testpath/"logs"
    assert_match version.to_s, shell_output("#{bin}/mediamatch --version")
  end
end
