cask "headroom" do
  version "1.0.1"
  sha256 "b9b3c67c3fe82f6a3e6f3c40d58192895598af9f9cfed776902270cd321d24d4"

  url "https://github.com/padmk/homebrew-tap/releases/download/headroom-v#{version}/Headroom-#{version}.zip"
  name "Headroom"
  desc "Menu bar app that stops runaway command-line jobs before memory runs out"
  homepage "https://github.com/padmk/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Headroom.app"
  binary "#{appdir}/Headroom.app/Contents/Helpers/memory-guard"

  # The ad hoc signature has no Developer ID. Only the verified bundle is unquarantined.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Headroom.app"]
  end

  # Homebrew also runs this during upgrades. Only remove the service
  # when it points at the helper being removed.
  uninstall quit:   "local.memory-guard.app",
            script: {
              executable: "/bin/sh",
              args:       ["-ec", <<~SH, "sh", "#{appdir}/Headroom.app/Contents/Helpers/memory-guard"],
                plist="$HOME/Library/LaunchAgents/local.memory-guard.plist"
                [ -f "$plist" ] || exit 0
                bin=$(/usr/bin/plutil -extract ProgramArguments.0 raw "$plist")
                if [ "$bin" -ef "$1" ]; then
                  "$1" service uninstall
                fi
              SH
            }

  zap trash: [
    "~/.config/memory-guard",
    "~/.local/state/memory-guard",
  ]

  caveats <<~EOS
    Open Headroom and choose Start guard after installing or upgrading.
    You can also run memory-guard service install.
    Removing or upgrading the app stops its login service.
    This ad hoc signed build is not notarized. The cask removes the
    quarantine attribute from the app after checking its SHA-256.
  EOS
end
