import { writeFileSync } from 'node:fs'

export function render(tag, hash) {
  if (!/^v(0|[1-9]\d*)(\.(0|[1-9]\d*)){2}$/.test(tag) || !/^[a-f0-9]{64}$/.test(hash)) {
    throw new Error('Invalid release metadata')
  }
  return `cask "spanwall" do
  version "${tag.slice(1)}"
  sha256 "${hash}"

  url "https://github.com/blue-idea/SpanWall/releases/download/v#{version}/SpanWall.dmg"
  name "SpanWall"
  desc "Multi-monitor wallpaper manager"
  homepage "https://github.com/blue-idea/SpanWall"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "SpanWall.app"
end
`
}

if (import.meta.main) {
  const [tag, hash] = process.argv.slice(2)
  writeFileSync('Casks/spanwall.rb', render(tag, hash))
}
