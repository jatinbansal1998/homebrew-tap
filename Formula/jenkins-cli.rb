class JenkinsCli < Formula
  desc "Agent-ready Jenkins CLI for builds, logs, and job management"
  homepage "https://github.com/jatinbansal1998/jenkins-cli"

  on_macos do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.1.0/jenkins-cli-darwin-arm64.tar.gz"
      sha256 "7595abc9df5edac4cbd9f79fdfafb2224baa17e0e7ed86bf89e855194a1c6f47"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.1.0/jenkins-cli-darwin-x64.tar.gz"
      sha256 "9fd0aaf39deca553b079f2b4bcfcd2ef9e52d7e2403c60c034aa0aedb139397b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.1.0/jenkins-cli-linux-arm64.tar.gz"
      sha256 "3f9933574c28843a8d12aa737e3aaa612cc9456ad3d0495b6af3895b126a59a1"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli/releases/download/v3.1.0/jenkins-cli-linux-x64.tar.gz"
      sha256 "42375b0cf08a113892e8eb4eced4eb48a644bd870386d44e58f366afe61ab610"
    end
  end

  def install
    bin.install "jenkins-cli"
  end

  test do
    assert_match "Usage: jenkins-cli", shell_output("#{bin}/jenkins-cli --help")
  end
end
