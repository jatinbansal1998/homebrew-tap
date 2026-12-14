class JenkinsCli < Formula
  desc "Agent-ready Jenkins CLI for builds, logs, and job management"
  homepage "https://github.com/jatinbansal1998/jenkins-cli"

  on_macos do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.1/jenkins-cli-darwin-arm64.tar.gz"
      sha256 "f002b509a39ee27ee363445fbc28052611c093a28ef191049ee8000f2530f2cf"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.1/jenkins-cli-darwin-x64.tar.gz"
      sha256 "3cee1e61ac44d74c231b449b80370dddc733e08ed543d8da950e850d66b757b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.1/jenkins-cli-linux-arm64.tar.gz"
      sha256 "b88a2c66ad6de42d5f999e0c02be27cf6b134b6cfd79e7270dd1edb692fd6f63"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.1/jenkins-cli-linux-x64.tar.gz"
      sha256 "5548f0dcc6ee1db12415b30d28c4476a0746c364b0d1544c898d9ad979eced5e"
    end
  end

  def install
    bin.install "jenkins-cli"
  end

  test do
    assert_match "Usage: jenkins-cli", shell_output("#{bin}/jenkins-cli --help")
  end
end
