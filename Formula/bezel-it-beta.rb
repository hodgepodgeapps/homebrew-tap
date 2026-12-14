class BezelItBeta < Formula
  desc "Add bezels to Apple device screenshots and videos"
  homepage "https://www.bezel-it.com"
  url "https://github.com/hodgepodgeapps/bezel-it-cli/releases/download/v3.0.0-beta.3/bezelit-macos.zip"
  sha256 "2f185fa4b8af5b1d922e8e7bd795b0db0f4522af0d55578faa7dcb02a9d26ac4"
  version "3.0.0-beta.3"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "BezelItCommandLine" => "bezelit-beta"
  end

  def caveats
    <<~EOS
      The Bezel It CLI requires the Bezel It macOS app to be installed.
      Download it from the Mac App Store:
        https://apps.apple.com/us/app/bezel-it-frame-screenshots/id6444053674
    EOS
  end

  test do
    assert_match "bezelit", shell_output("#{bin}/bezelit-beta --help")
  end
end
