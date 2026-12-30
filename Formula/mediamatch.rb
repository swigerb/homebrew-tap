class Mediamatch < Formula
  desc "Match metadata and organize media files"
  homepage "https://github.com/swigerb/MediaMatch"

  if OS.mac?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.3.0/MediaMatch-CLI-1.3.0-osx-arm64.tar.gz"
    sha256 "f2e34f8cb4fa467768bedda5e388cb26fa2e82617e60196de0b3d0aa0975c2a5"
  elsif OS.linux?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.3.0/MediaMatch-CLI-1.3.0-linux-x64.tar.gz"
    sha256 "354d05f5190e7096f4e609c87dc2c9a3cb962751f4d7d73c0a2b63ef2acace69"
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
