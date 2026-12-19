class Thand < Formula
  desc "Open-source agent for AI-ready privilege access management (PAM) and just-in-time access (JIT) to cloud infrastructure, SaaS applications and local systems."
  homepage "https://github.com/thand-io/agent"
  license "BSL-1.1"
  version "v0.7.15"
  
  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/thand-io/agent/releases/download/v0.7.15/agent-darwin-amd64.tar.gz"
      sha256 "7445de10803fbc964bd7029980c101f40863856abdb0a22eeae0ced8807564ab"
    end
    if Hardware::CPU.arm?
      url "https://github.com/thand-io/agent/releases/download/v0.7.15/agent-darwin-arm64.tar.gz"
      sha256 "d56e4b8e586b3fe5cbae922e6ce7b87316811b17b9c812282ad14d4de7c6b05e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/thand-io/agent/releases/download/v0.7.15/agent-linux-amd64.tar.gz"
      sha256 "7fc966396bbfe06d2c87ec5e7bf9c453483d8d55b7328d5544142e178f8a20dc"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/thand-io/agent/releases/download/v0.7.15/agent-linux-arm64.tar.gz"
      sha256 "9d25e3754359b99bfa83d5aaf5a7f18edf1229eeb59ac12832c7dcc4e4f2f1d9"
    end
  end

  def install
    bin.install "agent" => "thand"
  end

  test do
    system "#{bin}/thand", "--help"
  end
end
