cask "jhentai" do
  version "8.0.18+341"
  sha256 "868b4b21733f95518dcc46e6f51a20f7309964e574d2033b6a6493087192690a"

  url "https://github.com/jiangtian616/JHenTai/releases/download/v8.0.18/JHenTai-8.0.18%2B341.dmg"
  name "JHenTai"
  desc "Cross-platform E-Hentai/ExHentai client built with Flutter"
  homepage "https://github.com/jiangtian616/JHenTai"

  depends_on macos: ">= :catalina"

  app "jhentai.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/jhentai.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/top.jtmonster.jhentai",
    "~/Library/Caches/top.jtmonster.jhentai",
    "~/Library/Containers/top.jtmonster.jhentai",
    "~/Library/Preferences/top.jtmonster.jhentai.plist",
  ]
end
