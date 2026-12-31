# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.47"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.47/sr-2026.12.47-aarch64-apple-darwin.tar.gz"
    sha256 "52c802d3fcd52d5d614b27291da3b6e5943b8987b8ad51df6de1dbc70ddf42be"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.47/sr-2026.12.47-x86_64-apple-darwin.tar.gz"
    sha256 "64b4ec8f42bdb766de17edb0df090db0c63dcb09504c6756f5e1e74e88e2e705"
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
