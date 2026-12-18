class Aibus < Formula
  desc "Status board on disk for tools that run next to AI agents"
  homepage "https://github.com/dor1a/aibus"
  url "https://github.com/dor1a/aibus/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "c4d508b5cd21e677c936f9c3a4b63f60acafa8886b1b3e96a03bcb57a486a680"
  license "MIT"

  uses_from_macos "python"

  def install
    bin.install "aibus"
  end

  test do
    ENV["AIBUS_HOME"] = testpath/"aibus"
    assert_match version.to_s, shell_output("#{bin}/aibus --version")
    system bin/"aibus", "put", "test", "one", "--now", "hello"
    assert_match "hello", shell_output("#{bin}/aibus ls")
  end
end
