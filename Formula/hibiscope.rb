class Hibiscope < Formula
  desc "Desktop HTTP and HTTPS debugging proxy"
  homepage "https://github.com/devsepnine/hibiscope"
  url "https://github.com/devsepnine/hibiscope/releases/download/v0.1.0-beta.1/hibi_scope-macos-universal", using: :nounzip
  version "0.1.0-beta.1"
  sha256 "c5f3050d8252d75eb6e7977a159246adecaefb9c117f8e04a911ddcf1670fd1f"

  depends_on :macos

  resource "notices" do
    url "https://github.com/devsepnine/hibiscope/releases/download/v0.1.0-beta.1/THIRD-PARTY-NOTICES.txt", using: :nounzip
    sha256 "b99f63c144ec248b5b3b58ca3f14863ae1ff0b8fc5fa1b0f2353d8b01e114530"
  end

  def install
    # Homebrew may name an extensionless download after the release tag.
    binary = Dir["hibi_scope-macos-universal", "v#{version}"].fetch(0)
    bin.install binary => "hibiscope"
    chmod 0755, bin/"hibiscope"
    resource("notices").stage { pkgshare.install "THIRD-PARTY-NOTICES.txt" }
  end

  def caveats
    "Run hibiscope from Terminal. Quit the app before upgrading with Homebrew."
  end

  test do
    assert_path_exists bin/"hibiscope"
    assert_predicate bin/"hibiscope", :executable?
    assert_path_exists pkgshare/"THIRD-PARTY-NOTICES.txt"
  end
end
