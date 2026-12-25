cask "heybe" do
  version "0.10.0"
  sha256 "6765de53b882eaeac5e93650f193476735cc3286cbea2927c67778e74629048b"

  url "https://github.com/esatakpunar/heybe/releases/download/v#{version}/Heybe-#{version}.dmg",
      verified: "github.com/esatakpunar/heybe/"
  name "Heybe"
  desc "Clipboard history in one searchable panel"
  homepage "https://esatakpunar.github.io/heybe/"

  livecheck do
    url "https://esatakpunar.github.io/heybe/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Heybe.app"

  uninstall quit: "io.github.esatakpunar.heybe"
end
