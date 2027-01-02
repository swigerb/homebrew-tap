class Mediamatch < Formula
  desc "Match metadata and organize media files"
  homepage "https://github.com/swigerb/MediaMatch"

  if OS.mac?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.4.0/MediaMatch-CLI-1.4.0-osx-arm64.tar.gz"
    sha256 "feab5e429c4067e96dfbdc9d5feb12e0c0f053be67b99a7814d6cc12388d3fc1"
  elsif OS.linux?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.4.0/MediaMatch-CLI-1.4.0-linux-x64.tar.gz"
    sha256 "3f461ceba54682dd8933ec20719a77f8269d4f0a540e5495bf8e0faef1ab53fa"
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
