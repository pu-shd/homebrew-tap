class Sjobs < Formula
  desc "Manage Slurm and standalone research jobs"
  homepage "https://github.com/pu-shd/sjobs"
  url "https://github.com/pu-shd/sjobs/releases/download/v0.1.2/sjobs.pyz", using: :nounzip
  version "0.1.2"
  sha256 "3356a08e39ac0dc272a892841b5ffba0f6834af2b87dcca4a9f23da91ace7b47"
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
