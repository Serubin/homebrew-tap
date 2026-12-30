# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.43"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.43/sr-2026.12.43-aarch64-apple-darwin.tar.gz"
    sha256 "61a0f07bf5958aeb9939e67af24c0d2d3ccb5ed134aba4a99f37547826266a9f"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.43/sr-2026.12.43-x86_64-apple-darwin.tar.gz"
    sha256 "cf9b49c474a7744cdb068ec09979770296b57de0e6f8d18b9827cdab0c0c314a"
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
