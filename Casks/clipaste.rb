cask "clipaste" do
  version "2.2.30-dk.1"
  sha256 "46e75d9fc3b6a8cd17da980b42a9f7b887e907a1fa7dbbdf430a7a4cb4254029"

  url "https://github.com/DoshideDK/Clipaste/releases/download/v#{version}/Clipaste-v#{version}.dmg"
  name "Clipaste"
  desc "Native macOS clipboard manager (personal fork build)"
  homepage "https://github.com/DoshideDK/Clipaste"

  depends_on macos: ">= :sonoma"

  app "Clipaste.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Clipaste.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Clipaste",
    "~/Library/Caches/com.gangz1o.clipaste",
    "~/Library/Preferences/com.gangz1o.clipaste.plist",
  ]
end
