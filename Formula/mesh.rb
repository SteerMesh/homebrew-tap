class Mesh < Formula
  desc "SteerMesh CLI — AI steering rules compiler and agent orchestration"
  homepage "https://github.com/SteerMesh/homebrew-tap"
  version "0.19.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.19.0/mesh-darwin-arm64.tar.gz"
      sha256 "b361ad507653e67dd94cce1b9c25aecdf1f411a11a7d762a4bef84b0ec3ab64b"
    else
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.19.0/mesh-darwin-amd64.tar.gz"
      sha256 "0676f58beb02f15622a59313f232def495e3c048535a81c17102901912b104e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.19.0/mesh-linux-arm64.tar.gz"
      sha256 "d47e7268cc580988bab8beb394112e1a7d5cb67bab009b139851788010c071a4"
    else
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.19.0/mesh-linux-amd64.tar.gz"
      sha256 "a769da7662cdbcddc6c9e22cccfe6b70248958ed22b7e9100591b84601fb0cfb"
    end
  end

  def install
    bin.install "mesh"
    bin.install "mesh-updater" if File.exist?("mesh-updater")
  end

  test do
    assert_match "mesh", shell_output("#{bin}/mesh version")
  end
end
