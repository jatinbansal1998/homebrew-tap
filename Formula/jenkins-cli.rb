class JenkinsCli < Formula
  desc "Minimal Jenkins CLI for listing jobs, triggering builds, and checking status"
  homepage "https://github.com/jatinbansal1998/jenkins-cli-ts"

  on_macos do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.0.0/jenkins-cli-darwin-arm64.tar.gz"
      sha256 "a1f9069a2395cb612b7a0b2575d939e1f8f00f04d0f1e6a15dc6609d47887867"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.0.0/jenkins-cli-darwin-x64.tar.gz"
      sha256 "5df8bba2266cc280a44e7b21837b892954a1025dfa30dfe2e77cc9abbb620e1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.0.0/jenkins-cli-linux-arm64.tar.gz"
      sha256 "9b25ed6d7001920dedde908af96513649187221d12270493248e91f498f7a430"
    end

    on_intel do
      url "https://github.com/jatinbansal1998/jenkins-cli-ts/releases/download/v1.0.0/jenkins-cli-linux-x64.tar.gz"
      sha256 "14d02be8d2415cda90c3216c51f9e9c0e0cc688eff84cd4cd9dae3bd55bb45b9"
    end
  end

  def install
    bin.install "jenkins-cli"
  end

  test do
    assert_match "Usage: jenkins-cli", shell_output("#{bin}/jenkins-cli --help")
  end
end
