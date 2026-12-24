# Release manifest SHA-256: c918e4fbc92a51507e47b922d4e93af836d707996d820ad67de1fbd9cbba3f2d
class RexImSelect < Formula
  desc "Switch input sources for Vim, Neovim and shells locally or over Rex"
  homepage "https://github.com/nshcr/rex-im-select"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/nshcr/rex-im-select/releases/download/v#{version}/rex-im-select-macos-universal.tar.gz"
    sha256 "95ab419dd688e6fc26e8a0fe2526342d8a40d6b6a941f54de058199a23f0f8dc"
  end

  on_linux do
    on_arm do
      url "https://github.com/nshcr/rex-im-select/releases/download/v#{version}/rex-im-select-linux-aarch64.tar.gz"
      sha256 "9e4d6d1b9566d4407b5b3aeb28b2c684651e17e5c3a888ac90141dad76ed6ee5"
    end
    on_intel do
      url "https://github.com/nshcr/rex-im-select/releases/download/v#{version}/rex-im-select-linux-x86_64.tar.gz"
      sha256 "86aa52711ca4a057d82370ead6dc1eba262f13882527b9061f12a53060bf7740"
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
