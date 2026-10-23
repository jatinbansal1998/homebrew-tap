class JenkinsCli < Formula
  desc "Minimal Jenkins CLI for listing jobs, triggering builds, and checking status"
  homepage "https://github.com/jatinbansal1998/jenkins-cli-ts"

  on_macos do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.0/jenkins-cli-darwin-arm64.tar.gz"
      sha256 "75834e119248aa77ab123949294523308807c0bf7279697ee9334c462ee73041"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.0/jenkins-cli-darwin-x64.tar.gz"
      sha256 "18ab7ec5759724c41c8adbd70d3c185881e1a26122d32133b5482bc8dc5d7ad4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.0/jenkins-cli-linux-arm64.tar.gz"
      sha256 "e2977c4a60d2ee65df452b56974aab225e12591e85085defe675bfae7723572b"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.0/jenkins-cli-linux-x64.tar.gz"
      sha256 "3d19022a15e79a8cffc4e8705dcf9cb6ae8547269726b9c85277c7f6897026b0"
    end
  end

  def install
    bin.install "jenkins-cli"
  end

  test do
    assert_match "Usage: jenkins-cli", shell_output("#{bin}/jenkins-cli --help")
  end
end
