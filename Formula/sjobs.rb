class Sjobs < Formula
  desc "Manage Slurm and standalone research jobs"
  homepage "https://github.com/pu-shd/sjobs"
  url "https://github.com/pu-shd/sjobs/releases/download/v0.1.0/sjobs.pyz", using: :nounzip
  version "0.1.0"
  sha256 "f42f48d0b14be2dc9080dc6af77ed0a002465fffa733a0d8f490370aef340ecb"
  license "MIT"
  depends_on "python@3.14"

  def install
    libexec.install "sjobs.pyz"
    (libexec/"HOME_BREW").write full_name
    (bin/"sjobs").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.14"].opt_bin}/python3.14" -I "#{libexec}/sjobs.pyz" "$@"
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sjobs --version").strip
    system bin/"sjobs", "init", "demo", "--host", "local", "--mode", "direct", "--policy", "generic"
    assert_match "demo", shell_output("#{bin}/sjobs targets --json")
  end
end
