cask "p3sig" do
  version "0.4.0"

  on_arm do
    sha256 "d002120c8a044456ce43277472e02fcc0be1a4f4e347efe2ea15d53f317c078b"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.4.0/p3sig-darwin-arm64.zip"
  end
  on_intel do
    sha256 "258211d15562529398ad88ebcf3d33e2f346115aa3a4f0c4389a5019838d6854"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.4.0/p3sig-darwin-amd64.zip"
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
