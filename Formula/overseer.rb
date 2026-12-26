# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.35"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.35/sr-2026.12.35-aarch64-apple-darwin.tar.gz"
    sha256 "c3dd01b7a3c30edc12130e102dfa129051fb7001f46a6ce7a3bb9babc1788cda"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.35/sr-2026.12.35-x86_64-apple-darwin.tar.gz"
    sha256 "d2fae71443c7743bd3093eaadea995d695d1f499c307032b26a7a8b18ea31656"
  end

  head do
    url "https://github.com/Serubin/overseer.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on :macos

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "sr"
    end
  end

  test do
    output = shell_output("#{bin}/sr --version").strip
    if head?
      assert_equal "sr 0.0.0-dev", output
    else
      assert_match(/^sr \d{4}\.(?:[1-9]|1[0-2])\.[1-9]\d*$/, output)
      assert_equal "sr #{version}", output
    end
  end
end
