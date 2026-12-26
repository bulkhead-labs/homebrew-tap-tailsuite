class Tailsuite < Formula
  desc "Prove what your tailnet allows, with real traffic in a local lab"
  homepage "https://github.com/bulkhead-labs/tailsuite"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.1.0/tailsuite_0.1.0_darwin_arm64.tar.gz"
      sha256 "2cd1747c593ef130d9b6e1f443936dafb8efdb702501ac137d146c0cecdd6386"
    end
    on_intel do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.1.0/tailsuite_0.1.0_darwin_amd64.tar.gz"
      sha256 "077d779d58f4821c51e9ce5791b5b917bc93752de59d1e7c1065ee35af3bb7d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.1.0/tailsuite_0.1.0_linux_arm64.tar.gz"
      sha256 "90cac794543feb316dc5e72b8b546282cfc06d456dd2c73abe9babf01ff5a0bc"
    end
    on_intel do
      url "https://github.com/bulkhead-labs/tailsuite/releases/download/v0.1.0/tailsuite_0.1.0_linux_amd64.tar.gz"
      sha256 "b872fb953444d76e29007ececaba923fc2dec8cd38d56960c7dd7921174fd368"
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
