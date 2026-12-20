cask "nori" do
  version "0.9.1"
  sha256 "58bb29bca948ba524dec2846500f41f12f4c84be75d5354d61ebbe922f8ad175"

  url "https://github.com/mk-tdev/nori/releases/download/v#{version}/Nori-#{version}-apple-silicon.zip"
  name "Nori"
  desc "Native dashboard for system and developer workload metrics"
  homepage "https://github.com/mk-tdev/nori"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nori.app"

  caveats <<~EOS
    Nori is distributed without Apple Developer ID notarization. If macOS
    blocks the first launch, try opening Nori once, then go to System Settings
    → Privacy & Security → Security, choose Open Anyway, and confirm Open.
  EOS
end
