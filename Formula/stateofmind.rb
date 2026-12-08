class Stateofmind < Formula
  desc "Floating Claude Code usage visualiser in the style of Windows Media Player skins"
  homepage "https://github.com/hasmonean-io/homebrew-tap"
  url "https://github.com/hasmonean-io/homebrew-tap/releases/download/v0.1/StateOfMind.zip"
  version "0.1"
  sha256 "237c54f2c857d43eb4a00a030e0cefc7a0b4442dc419effa5d437a764ceaf9c1"

  depends_on macos: :ventura

  def install
    # Homebrew unpacks into the zip's single folder, which is the app bundle itself
    app = prefix/"stateofmind.app"
    if File.directory?("Contents") then app.install Dir["*"] else prefix.install "stateofmind.app" end
    (bin/"stateofmind").write <<~SH
      #!/bin/bash
      exec open "#{opt_prefix}/stateofmind.app" "$@"
    SH
  end

  def caveats
    <<~EOS
      Start it with:  stateofmind
      Then click "Add to Claude" in the window that opens.

      To show it in Spotlight and Launchpad:
        mkdir -p ~/Applications && ln -sf "#{opt_prefix}/stateofmind.app" ~/Applications/
    EOS
  end

  test do
    assert_predicate prefix/"stateofmind.app/Contents/MacOS/stateofmind", :executable?
  end
end
