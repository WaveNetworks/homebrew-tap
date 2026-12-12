cask "p3sig" do
  version "0.6.1"

  on_arm do
    sha256 "760c7fc0cc50d38cb074c20265e1ecc2f6fde552abc42b6a900abcaec7f55f9e"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.6.1/p3sig-darwin-arm64.zip"
  end
  on_intel do
    sha256 "11b45f3fccddcc5ebaced27d61f73b67cc8943674a4b80e0b9d783cf73639306"
    url "https://github.com/WaveNetworks/p3sig-keyserver/releases/download/v0.6.1/p3sig-darwin-amd64.zip"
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
