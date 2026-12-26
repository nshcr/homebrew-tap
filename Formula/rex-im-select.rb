# Release manifest SHA-256: 9455b00d37ddd8c65ff40591ece52701329d6f167d84dc3550103d3e6db13d3d
class RexImSelect < Formula
  desc "Switch input sources for Vim, Neovim and shells locally or over Rex"
  homepage "https://github.com/nshcr/rex-im-select"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/nshcr/rex-im-select/releases/download/v#{version}/rex-im-select-macos-universal.tar.gz"
    sha256 "74999035b2539787d047a6daa1024cc771d47ab39b02e80121a906f04de8b0ae"
  end

  on_linux do
    on_arm do
      url "https://github.com/nshcr/rex-im-select/releases/download/v#{version}/rex-im-select-linux-aarch64.tar.gz"
      sha256 "c9f2f4f280774112881d2a75bd14441ed1772326fbf85270ed4a698c4634b9c1"
    end
    on_intel do
      url "https://github.com/nshcr/rex-im-select/releases/download/v#{version}/rex-im-select-linux-x86_64.tar.gz"
      sha256 "0f6891f4a0badb721732685bcf65c6dbc4bf68713f3d8e3293268bb535dccd81"
    end
  end

  def install
    bin.install "rex-im-select"
    doc.install "NOTICES.txt"
  end

  test do
    assert_equal "rex-im-select #{version}", shell_output("#{bin}/rex-im-select --version").strip
  end
end
