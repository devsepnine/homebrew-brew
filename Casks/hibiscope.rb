cask "hibiscope" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0-beta.3"
  sha256 arm:   "16230c381248e006ff41b7eeb025f75fd99dc7d12f7a184f9527c97fcc023279",
         intel: "d57d1324c2259d939d3ebc302996715d64a3bd90a635413c9327d0b124220b4e"

  url "https://github.com/devsepnine/hibiscope/releases/download/v#{version}/HibiScope-#{arch}.pkg"
  name "HibiScope"
  desc "Desktop HTTP and HTTPS debugging proxy"
  homepage "https://github.com/devsepnine/hibiscope"

  depends_on macos: :ventura

  pkg "HibiScope-#{arch}.pkg"
  binary "/Applications/HibiScope.app/Contents/MacOS/HibiScope", target: "hibiscope"

  uninstall early_script: {
              executable: "/bin/sh",
              args:       ["-c", <<~'SH', "hibiscope", Dir.home],
                #!/bin/sh
                set -eu
                # Without the helper, capture uses a per-user journal outside the daemon directory.
                if /usr/bin/pgrep -ix 'hibiscope|hibi_scope' >/dev/null; then
                    echo "Stop capture and quit HibiScope before replacing or removing it." >&2
                    exit 1
                elif [ "$?" -ne 1 ]; then
                    echo "Cannot determine whether HibiScope is running." >&2
                    exit 1
                fi
                if [ -e /private/var/db/io.hibi.proxy.helper/system-proxy.json ]; then
                    echo "Restore the system proxy before replacing or removing HibiScope." >&2
                    exit 1
                fi
                # Cask removes the recovery client first. Direct installation can restore a missing client.
                if [ "$#" -gt 0 ]; then
                    for home in "$1" /Users/*; do
                        if [ -e "$home/Library/Application Support/hibi-proxy/system-proxy/system-proxy.json" ]; then
                            echo "Reopen HibiScope as the user who started capture to restore the system proxy, then quit and retry." >&2
                            exit 1
                        fi
                    done
                fi
              SH
              sudo:       true,
            },
            launchctl:    "io.hibi.proxy.helper",
            pkgutil:      "^io\\.hibi\\.proxy\\.local$"

  caveats <<~EOS
    Stop capture, restore the system proxy and quit HibiScope before upgrading or uninstalling.
    This package installs a privileged helper and is not notarized by Apple.
  EOS
end
