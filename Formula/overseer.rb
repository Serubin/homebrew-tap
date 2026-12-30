# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.44"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.44/sr-2026.12.44-aarch64-apple-darwin.tar.gz"
    sha256 "fa7b0831f40aa1d3e7ca7c22cefe1382a35a836b763a46ee055000fabe96c584"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.44/sr-2026.12.44-x86_64-apple-darwin.tar.gz"
    sha256 "8c7b19e806bd1b6fc38e902a3a635ab02f266bbaf3dfe4232434783080e76724"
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
