class Tokenmiser < Formula
  desc "Local LLM proxy that routes, caches, and tracks spend to cut your API bill"
  homepage "https://github.com/openintelligence-labs/tokenmiser"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/openintelligence-labs/tokenmiser/releases/download/v#{version}/tokenmiser-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b9d4d8c6e268fafaf3dc542041a020702fd78a93ac3ab2d4c97748bd843cf3c9"
    end
    # No Intel macOS bottle: the embedding runtime (`ort`) ships no prebuilt
    # ONNX Runtime for x86_64-apple-darwin, so that target must build from
    # source via `cargo install tokenmiser`.
  end

  on_linux do
    on_arm do
      url "https://github.com/openintelligence-labs/tokenmiser/releases/download/v#{version}/tokenmiser-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "37874618d481f4191d4da546c11d154dc97d49ab973af0e3cca630115275d3b4"
    end
    on_intel do
      url "https://github.com/openintelligence-labs/tokenmiser/releases/download/v#{version}/tokenmiser-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21cc86d5093cb155219bd39852649ad941555e9c87fb83051eab061663d9b865"
    end
  end

  def install
    bin.install "tokenmiser"
  end

  test do
    output = shell_output("#{bin}/tokenmiser --version")
    assert_match "tokenmiser #{version}", output
  end
end
