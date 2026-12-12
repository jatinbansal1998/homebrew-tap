class JenkinsCli < Formula
  desc "Minimal Jenkins CLI for listing jobs, triggering builds, and checking status"
  homepage "https://github.com/jatinbansal1998/jenkins-cli"

  on_macos do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.0/jenkins-cli-darwin-arm64.tar.gz"
      sha256 "2f1cc66854ca5470c63668888c48c6f7115a52dd117ffb7aa12bc14facce0a2f"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.0/jenkins-cli-darwin-x64.tar.gz"
      sha256 "ae8015765bb84dcea6310e1d7a7a09cc7b734efadaee07fbe29b9709429931fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.0/jenkins-cli-linux-arm64.tar.gz"
      sha256 "0e0fa20537a4b73d38f2095e9a30ab5a5b9c693befdc496e5e18865125e04cbe"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v2.0.0/jenkins-cli-linux-x64.tar.gz"
      sha256 "cb6592b780919350c10a4540ca167e28d4bc1e2d469ebac6bf233d131d86b4c9"
    end
  end

  def install
    bin.install "jenkins-cli"
  end

  test do
    assert_match "Usage: jenkins-cli", shell_output("#{bin}/jenkins-cli --help")
  end
end
