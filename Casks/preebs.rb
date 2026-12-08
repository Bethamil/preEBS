cask "preebs" do
  version "2.1.0"

  name "PreEBS"
  desc "Monday–Friday hours, exported for the EBS browser extensions"
  homepage "https://github.com/Bethamil/preEBS"

  on_arm do
    sha256 "3ee2887e054cffca8d7c706ff60fb166b69da8697aa20351bab0f38005ea65de"
    url "https://github.com/Bethamil/preEBS/releases/download/v#{version}/PreEBS_#{version}_aarch64.dmg"
  end
  on_intel do
    sha256 "3f0ff119d7d0d0ae596198a6d58e4a573bd4d2692c9a6071b4991807636855f1"
    url "https://github.com/Bethamil/preEBS/releases/download/v#{version}/PreEBS_#{version}_x64.dmg"
  end

  depends_on macos: ">= :big_sur"

  app "PreEBS.app"
  binary "#{appdir}/PreEBS.app/Contents/MacOS/preebs-cli", target: "preebs"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/PreEBS.app"]
  end

  zap trash: [
    "~/Library/Application Support/PreEBS",
  ]
end
