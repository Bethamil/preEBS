cask "preebs" do
  version "2.1.1"

  on_arm do
    sha256 "3a69cc17d606234a11065c99a5603aa5780d6932e04fb1d7592e10d947499cde"

    url "https://github.com/Bethamil/preEBS/releases/download/v#{version}/PreEBS_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "d09922b44620416e1895e615bdf1b1dc36319ac1e9422f8f3f67a6f81b9f3080"

    url "https://github.com/Bethamil/preEBS/releases/download/v#{version}/PreEBS_#{version}_x64.dmg"
  end

  name "PreEBS"
  desc "Monday–Friday hours, exported for the EBS browser extensions"
  homepage "https://github.com/Bethamil/preEBS"

  depends_on :macos

  app "PreEBS.app"
  binary "#{appdir}/PreEBS.app/Contents/MacOS/preebs-cli", target: "preebs"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/PreEBS.app"]
  end

  zap trash: "~/Library/Application Support/PreEBS"
end
