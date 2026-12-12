class Tunebrake < Formula
  desc "Closes Apple Music and iTunes when they launch"
  homepage "https://github.com/akash-masadi/homebrew-tap"
  url "https://github.com/akash-masadi/homebrew-tap/releases/download/tunebrake-v1.0/TuneBrake-1.0.tar.gz"
  sha256 "0346b7bfd4a1e1e62286612c4d8fd5b5b20e8a3452488e25f99c19ee59e04da7"
  license "MIT"

  depends_on :macos

  def install
    system "make", "test"
    prefix.install "build/TuneBrake.app"
  end

  def caveats
    <<~EOS
      Launch TuneBrake with:
        open "#{opt_prefix}/TuneBrake.app"
    EOS
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", "#{prefix}/TuneBrake.app"
    system "#{prefix}/TuneBrake.app/Contents/MacOS/TuneBrake", "--self-test"
  end
end
