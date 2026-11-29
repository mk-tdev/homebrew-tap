cask "nori" do
  version "0.8.0"
  sha256 "c225d354069e2528dfd1a47116fa9d626b200e8df5b0da31a44afdc33cd9474c"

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
