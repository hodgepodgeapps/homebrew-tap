class BezelItBeta < Formula
  desc "Add bezels to Apple device screenshots and videos"
  homepage "https://www.bezel-it.com"
  url "https://github.com/hodgepodgeapps/bezel-it-cli/releases/download/v3.0.0-beta.4/bezelit-macos.zip"
  sha256 "e2a93a04833d60bf1e20871adbbcf8f81299c2b994187072fa8588feecf84311"
  version "3.0.0-beta.4"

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
