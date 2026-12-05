class Mesh < Formula
  desc "SteerMesh CLI — AI steering rules compiler and agent orchestration"
  homepage "https://github.com/SteerMesh/homebrew-tap"
  version "0.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.18.0/mesh-darwin-arm64.tar.gz"
      sha256 "6f00eb4aed183c5dbe35cc6172e5c1c628a06eb5950e2cda96b785307b9cc516"
    else
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.18.0/mesh-darwin-amd64.tar.gz"
      sha256 "6d6a5a267c8abe446c176288af5dac82e48ba09fd8e1fe7be208e91d33c4426a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.18.0/mesh-linux-arm64.tar.gz"
      sha256 "c9154edb6817d6fd6da46aab4004fe7b3bb3e5c0c0b10242c80c7a60f74bdc86"
    else
      url "https://github.com/SteerMesh/homebrew-tap/releases/download/mesh-v0.18.0/mesh-linux-amd64.tar.gz"
      sha256 "05c3c48093bf918b04a8632b119d4dba31812f1e9a87fee5dc6aed131f9fae49"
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
