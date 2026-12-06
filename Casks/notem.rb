cask "notem" do
  version "0.8.0"
  sha256 "509fa23aef3ec952636dc1882efe5e36d8d4367a903509cfba4d67d50ab1f5b1"

  url "https://github.com/antoniofurioso/notem/releases/download/v#{version}/Notem_#{version}_universal.dmg"
  name "Notem"
  desc "Minimal Markdown notes app that writes like Notion"
  homepage "https://github.com/antoniofurioso/notem"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Notem updates itself (Notem → Check for Updates…)
  auto_updates true
  depends_on :macos

  app "Notem.app"

  zap trash: [
    "~/Library/Application Support/app.notem.desktop",
    "~/Library/Caches/app.notem.desktop",
    "~/Library/WebKit/app.notem.desktop",
  ]

  caveats <<~EOS
    Notem isn't signed with an Apple Developer ID yet, so macOS blocks the
    first launch. Either right-click Notem in Applications → Open, or run:

      xattr -dr com.apple.quarantine /Applications/Notem.app
  EOS
end
