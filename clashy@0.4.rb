class ClashyAT04 < Formula
  desc "Clash for Mac"
  homepage "https://github.com/MetaCubeX/mihomo"
  url "https://github.com/MetaCubeX/mihomo/releases/download/v1.19.29/mihomo-darwin-arm64-go124-v1.19.29.gz"
  version "0.4"

  def install
    bin.install "mihomo-darwin-arm64-go124-v1.19.29" => "clashy"
  end

  service do
    run opt_bin/"clashy"
    keep_alive true
    error_log_path var/"log/clash.log"
    log_path var/"log/clash.log"
  end

  test do
    system "#{bin}/clash"
  end
end

