class JenkinsCli < Formula
  desc "Minimal Jenkins CLI for listing jobs, triggering builds, and checking status"
  homepage "https://github.com/jatinbansal1998/jenkins-cli-ts"

  on_macos do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.1/jenkins-cli-darwin-arm64.tar.gz"
      sha256 "6c1a790e40b02a6c0662e0d09d144e96169d26a58a69e5b6af383202dafa9f39"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.1/jenkins-cli-darwin-x64.tar.gz"
      sha256 "7c8150fc4c7a75343da1cc6ca44f6dfd32a2ad455e09727ad2438eadbb5975d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.1/jenkins-cli-linux-arm64.tar.gz"
      sha256 "18d0fac9346c2eb4ec124c3176e3937423fad294e14dda19fde45bc3aa8216be"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.1.1/jenkins-cli-linux-x64.tar.gz"
      sha256 "76f37e38d349599f881334c82dae81ad4a5b938f6d6e0f60b7a6cecd54dc988c"
    end
  end

  def install
    bin.install "jenkins-cli"
  end

  test do
    assert_match "Usage: jenkins-cli", shell_output("#{bin}/jenkins-cli --help")
  end
end
