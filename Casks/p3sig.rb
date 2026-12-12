cask "p3sig" do
  version "0.7.0"

  on_arm do
    sha256 "41bbd4783645d02108b16d4bdcd90a30b669d5be4ba75342ddf78973e5511d6a"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.7.0/p3sig-darwin-arm64.zip"
  end
  on_intel do
    sha256 "47cf53d132b11028192369c52014876903575bf2e80e74fbe869d934098294aa"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.7.0/p3sig-darwin-amd64.zip"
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
