class Thand < Formula
  desc "Open-source agent for AI-ready privilege access management (PAM) and just-in-time access (JIT) to cloud infrastructure, SaaS applications and local systems."
  homepage "https://github.com/thand-io/agent"
  license "BSL-1.1"
  version "v0.7.13"
  
  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/thand-io/agent/releases/download/v0.7.13/agent-darwin-amd64.tar.gz"
      sha256 "1d6cca342c095a137c958163c97fbb5924920f73bfaa4cca6eea587333304876"
    end
    if Hardware::CPU.arm?
      url "https://github.com/thand-io/agent/releases/download/v0.7.13/agent-darwin-arm64.tar.gz"
      sha256 "7f1e29ea8878daad3c8aacc0070cc71389ce4e3caf18b7361bf07f29bba18f38"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/thand-io/agent/releases/download/v0.7.13/agent-linux-amd64.tar.gz"
      sha256 "fb0a7a1d5a745544826c18abf4edab189cc626aa590e2507dfdf1bb7a88e06f3"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/thand-io/agent/releases/download/v0.7.13/agent-linux-arm64.tar.gz"
      sha256 "c684a84e3990e5179b55f9d48437ea7d9d53a7dfd41a7dcc2b664000a126b28c"
    end
  end

  def install
    bin.install "agent" => "thand"
  end

  test do
    system "#{bin}/thand", "--help"
  end
end
