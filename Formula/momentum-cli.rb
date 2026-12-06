# Rendered by build-aux/release.py homebrew for the dan-hart/homebrew-tap repository.
# Installs the prebuilt `mo` from the GitHub Release, so no Rust toolchain or LibreSync
# checkout is needed: brew install dan-hart/tap/momentum-cli
#
# The universal Mac archive is the default; Linux selects its native architecture.
# The `momentum` cask installs the same `mo`, so install one or the other.
class MomentumCli < Formula
  desc "Command-line companion for Momentum: add, list, complete and sync tasks"
  homepage "https://github.com/dan-hart/momentum"
  url "https://github.com/dan-hart/momentum/releases/download/v0.5.0/mo-v0.5.0-macos-universal.tar.gz"
  sha256 "f62f634a7134e1be21f4b85c8b980e479fbd821e735c736117f1278f4865a066"
  license "GPL-3.0-or-later"

  on_linux do
    on_intel do
      url "https://github.com/dan-hart/momentum/releases/download/v0.5.0/mo-v0.5.0-linux-x86_64.tar.gz"
      sha256 "97418916ee4e0a32e936c86e849a78d0a575353bfac76eded41930692543e954"
    end
    on_arm do
      url "https://github.com/dan-hart/momentum/releases/download/v0.5.0/mo-v0.5.0-linux-aarch64.tar.gz"
      sha256 "01a818491aafbbf57490d3d1fa636409ccba92d65f1fb1187a89222a27948de2"
    end
  end

  def install
    bin.install "mo"
  end

  def caveats
    return unless OS.linux?

    <<~EOS
      mo keeps sync passwords in the Secret Service keyring over libdbus-1, which
      every desktop distribution ships. The Momentum app itself is a Flatpak:
        flatpak install --user https://dan-hart.github.io/momentum/momentum.flatpakref
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mo --version")
  end
end
