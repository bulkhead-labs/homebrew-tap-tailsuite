class Tailsuite < Formula
  desc "Prove what your tailnet allows, with real traffic in a local lab"
  homepage "https://github.com/bulkhead-labs/tailsuite"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.2.1/tailsuite_0.2.1_darwin_arm64.tar.gz"
      sha256 "0761a661d42f0f567f19e970d3eedcbeed5515a65b464c82b4efd431a4edd1fe"
    end
    on_intel do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.2.1/tailsuite_0.2.1_darwin_amd64.tar.gz"
      sha256 "e85921cdb266a79cb120162ae115d3ebbb4871ed116a040ea7edd0f9167ee87a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.2.1/tailsuite_0.2.1_linux_arm64.tar.gz"
      sha256 "5743fc94d049740002614a7b8272308b3ba8663d7f32b2f4509af1dad5bbf026"
    end
    on_intel do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.2.1/tailsuite_0.2.1_linux_amd64.tar.gz"
      sha256 "cad55cc04ea74ea5a62aec9ad45311d17f67293e51f628e378589754a7b5213f"
    end
  end

  def install
    bin.install "tailsuite"
  end

  test do
    output = shell_output("#{bin}/tailsuite version")
    assert_match "tailsuite v#{version} ", output
    assert_match "node agent: linux/amd64, linux/arm64", output
  end
end
