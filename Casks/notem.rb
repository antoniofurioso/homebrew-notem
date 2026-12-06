cask "notem" do
  version "0.7.0"
  sha256 "1c00ed179be4d483d30875ded92325b1eb8e86b538402d8f25c2a0064f6f1e3b"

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
