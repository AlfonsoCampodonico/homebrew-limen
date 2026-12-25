class Limq < Formula
  desc "Filter language of jq over JSON and YAML"
  homepage "https://github.com/AlfonsoCampodonico/limq"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/AlfonsoCampodonico/limq/releases/download/v0.1.0/limq-0.1.0-macos-arm64.tar.gz"
    sha256 "ece4337f4b832da29d1c62006eac21c6ccfbcd7e7f39ce24772247fed68c23c6"
  end

  on_linux do
    on_arm do
      url "https://github.com/AlfonsoCampodonico/limq/releases/download/v0.1.0/limq-0.1.0-linux-arm64.tar.gz"
      sha256 "fa27315131c9e91910249cf53ed5089b0ffdb0b5a6629c5cee062127ba89c20b"
    end
    on_intel do
      url "https://github.com/AlfonsoCampodonico/limq/releases/download/v0.1.0/limq-0.1.0-linux-amd64.tar.gz"
      sha256 "cd11314ea8071ddcfc503f5b14f5d11697c43f2130f6c1286ddd49c235a0236e"
    end
  end

  def install
    bin.install "limq"
    doc.install "README.md", "THIRD-PARTY.txt"
  end

  test do
    (testpath/"pod.yaml").write "metadata:\n  name: web # kept\n"
    assert_equal "metadata:\n  name: api # kept\n",
                 shell_output("#{bin}/limq -p yaml '.metadata.name = \"api\"' pod.yaml")
  end
end
