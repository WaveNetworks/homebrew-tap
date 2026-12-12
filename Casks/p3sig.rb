cask "p3sig" do
  version "0.7.1"

  on_arm do
    sha256 "a68c134fdaef496cd4b1f0c25588486943eb523b3483175213e51d665f25a700"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.7.1/p3sig-darwin-arm64.zip"
  end
  on_intel do
    sha256 "decf2fdea61b9bb9b816985cf8542e168ab0d31b6b81b0c958c706b58229d5dc"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.7.1/p3sig-darwin-amd64.zip"
  end

  name "p3sig"
  desc "Zero-knowledge secrets vault client and SSH certificate authority agent"
  homepage "https://p3sig.com"

  # Ship the signed .app — its embedded provisioning profile authorizes the
  # Secure Enclave keychain-access-group. The `binary` stanza SYMLINKS the
  # in-bundle executable onto PATH (a symlink keeps it next to the profile, so
  # AMFI is happy; copying the bare binary out would get it SIGKILLed).
  app "p3sig.app"
  binary "#{appdir}/p3sig.app/Contents/MacOS/p3sig"

  zap trash: [
    "~/.config/p3sig",
  ]
end
