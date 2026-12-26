class JenkinsCli < Formula
  desc "Agent-ready Jenkins CLI for builds, logs, and job management"
  homepage "https://github.com/jatinbansal1998/jenkins-cli"

  on_macos do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.0.0/jenkins-cli-darwin-arm64.tar.gz"
      sha256 "ba5bf4ccf3b5c4cd666c030192f7d4cf9881c21a87c57f1b63d19b8c1e3e6e41"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.0.0/jenkins-cli-darwin-x64.tar.gz"
      sha256 "94bde0b47cbd48ae084f76c0a78549313407f37f106bc81626f6f5f4972f406c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.0.0/jenkins-cli-linux-arm64.tar.gz"
      sha256 "7cbf8ae0f4f5556e7c545855adab471bc487b34a9b193eb2c7dfd15f10345528"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.0.0/jenkins-cli-linux-x64.tar.gz"
      sha256 "0e6e6fc538c79e1b7c270b55d7d9d24633673ef72a14bd5b5b318ec3f06ba7b4"
    end
  end

  def install
    bin.install "jenkins-cli"
  end

  test do
    assert_match "Usage: jenkins-cli", shell_output("#{bin}/jenkins-cli --help")
  end
end
