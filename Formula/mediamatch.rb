class Mediamatch < Formula
  desc "Match metadata and organize media files"
  homepage "https://github.com/swigerb/MediaMatch"

  if OS.mac?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.1.2/MediaMatch-CLI-1.1.2-osx-arm64.tar.gz"
    sha256 "d1cf033fc4c614c84c7fe0eecfcc5fab2be7cf13732ab549290bed9678bd846d"
  elsif OS.linux?
    url "https://github.com/swigerb/MediaMatch/releases/download/v1.1.2/MediaMatch-CLI-1.1.2-linux-x64.tar.gz"
    sha256 "e8dbcf9fb8588459283bd95548c67db4a81b921bea996252a4339d6c7625a4c3"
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
