cask "sirius" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0-beta.3"
  sha256 arm:   "9248c599bb8730e2513bdc96745e910e5c6274e654950c64fd030a1f67c11f2f",
         intel: "71335329bca073f6c5fbe769cfc0cd6c081ddeefe45f43576d80c2787176118a"

  url "https://github.com/siriusagent/siriusagent/releases/download/cli-v#{version}/SiriusCLI-#{version}-macos-#{arch}.zip"
  name "Sirius CLI"
  desc "Run the Sirius agent in Terminal and scripts"
  homepage "https://github.com/siriusagent/siriusagent"

  on_arm do
    depends_on macos: :sonoma
  end
  on_intel do
    depends_on macos: :sequoia
  end

  container nested: "SiriusCLI/SiriusCLI.zip"

  binary "sirius"
end
