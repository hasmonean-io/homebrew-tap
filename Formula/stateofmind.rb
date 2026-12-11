class Stateofmind < Formula
  desc "Floating Claude Code visualizer in Windows Media Player-style skins"
  homepage "https://github.com/hasmonean-io/homebrew-tap"
  url "https://github.com/hasmonean-io/homebrew-tap/releases/download/v1.0.0/StateOfMind.zip"
  sha256 "b00a01bab2a1a8cedc9d0ef0c860b549b0e73c762282361b7826bb361353bfd4"

  depends_on macos: :ventura

  def install
    # Homebrew unpacks into the zip's single folder, which is the app bundle itself
    app = prefix/"stateofmind.app"
    if File.directory?("Contents")
      app.install Dir["*"]
    else
      prefix.install "stateofmind.app"
    end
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
