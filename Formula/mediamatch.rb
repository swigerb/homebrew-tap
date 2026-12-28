class Mediamatch < Formula
  desc "Match metadata and organize media files"
  homepage "https://github.com/swigerb/MediaMatch"

  if OS.mac?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.2.0/MediaMatch-CLI-1.2.0-osx-arm64.tar.gz"
    sha256 "f7c3ee40cf588a81c8a761e2621637f27d33153070bbf5f0e58607c4210c6c68"
  elsif OS.linux?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.2.0/MediaMatch-CLI-1.2.0-linux-x64.tar.gz"
    sha256 "2a89354708b86b86c67c77b4550cea24e8b6d626179c75e5493aff40a4e79678"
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
