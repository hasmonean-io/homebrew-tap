class Stateofmind < Formula
  desc "Floating Claude Code visualizer in Windows Media Player-style skins"
  homepage "https://github.com/hasmonean-io/homebrew-tap"
  url "https://github.com/hasmonean-io/homebrew-tap/releases/download/v1.0.0/StateOfMind.zip"
  sha256 "e1ae9c3a657c5272858ea1ddc5593b8257a61f270549c0a347e53ee47fc45204"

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
      APP="#{opt_prefix}/stateofmind.app"
      case "$1" in
        setup|help|--help|-h|--version|-v) exec "$APP/Contents/MacOS/stateofmind" "$@" ;;
      esac
      exec open "$APP" "$@"
    SH
  end

  def caveats
    <<~EOS
      Finish with:  stateofmind setup
      This connects Claude Code and adds stateofmind to Applications,
      so after that you can open it from Spotlight or Launchpad.
    EOS
  end

  test do
    assert_predicate prefix/"stateofmind.app/Contents/MacOS/stateofmind", :executable?
  end
end
