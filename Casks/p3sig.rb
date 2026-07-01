cask "p3sig" do
  version "0.5.0"

  on_arm do
    sha256 "60d7593496876982e185539b169d3aebf150df3028e059da6911889aa2f8cb93"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.5.0/p3sig-darwin-arm64.zip"
  end
  on_intel do
    sha256 "4ab428b535ee6640b10fbacfb29689c76f0d4c38a20fc27817c190e0b6cb7aa8"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.5.0/p3sig-darwin-amd64.zip"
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
