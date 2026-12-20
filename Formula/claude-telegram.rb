class ClaudeTelegram < Formula
  desc "Use Claude Code from Telegram: live terminal, keypad, activity feed, images"
  homepage "https://github.com/hamed-elfayome/claude-telegram"
  url "https://github.com/hamed-elfayome/claude-telegram/releases/download/v1.0.0-beta.1/claude-telegram-1.0.0-beta.1.tar.gz"
  sha256 "cefaa0f75a5e015f952ac2017c0c1f1c01ec8e0a5ff539a3a0affbad3ebc980f"
  license "Apache-2.0"

  depends_on :macos
  depends_on "python@3.14"
  depends_on "tmux"
  depends_on "imagemagick" => :recommended

  def install
    libexec.install Dir["src/*"]
    python = Formula["python@3.14"].opt_bin/"python3.14"
    (bin/"ctg").write <<~SH
      #!/bin/bash
      export CTG_CODE="#{opt_libexec}"
      export CTG_PYTHON="#{python}"
      exec "#{python}" -I "#{opt_libexec}/ctg.py" "$@"
    SH
  end

  def caveats
    <<~EOS
      Finish with:  ctg setup
      (creates nothing until you run it: bot token, pairing, background service, `ct` shortcut)
      Images need Google Chrome (or Chromium/Edge/Brave).
      Remove everything later with:  ctg uninstall --purge
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctg version")
  end
end
