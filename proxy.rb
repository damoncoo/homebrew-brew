class Proxy < Formula
  desc "Configurable HTTP and HTTPS proxy for local development"
  homepage "https://github.com/damoncoo/others#proxy"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/damoncoo/others/releases/download/proxy-v0.2.2/proxy_darwin_arm64.tar.gz"
      sha256 "e17ebb3474449cc0a5540a71e3dbcbee10fafce26d85a46e780ad6071bd7c88b"
    end
    on_intel do
      url "https://github.com/damoncoo/others/releases/download/proxy-v0.2.2/proxy_darwin_amd64.tar.gz"
      sha256 "96b4bf63fe358753389520e240b30f949c9af4d29c426d1757b61a6241753811"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/damoncoo/others/releases/download/proxy-v0.2.2/proxy_linux_arm64.tar.gz"
      sha256 "0f048658353410a5869a9071c9734cdbf8395b665af906227dec6e80f2e9dc1c"
    end
    on_intel do
      url "https://github.com/damoncoo/others/releases/download/proxy-v0.2.2/proxy_linux_amd64.tar.gz"
      sha256 "ec1849aefbe4f1565902d6898641885070bdda5700f9259d92709bba85c7a7cc"
    end
  end

  def install
    bin.install "proxy"
  end

  def caveats
    <<~EOS
      Create local rules and a CA before starting proxy:
      https://github.com/damoncoo/homebrew-brew#proxy
    EOS
  end

  test do
    assert_match "rule file for mapping", shell_output("#{bin}/proxy -h 2>&1")
  end
end
