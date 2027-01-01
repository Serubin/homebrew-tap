# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2027.1.50"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2027.1.50/sr-2027.1.50-aarch64-apple-darwin.tar.gz"
    sha256 "635543a8e3046e7e7d3c858d3ee270f7073c0157fd1c89650b908bf65183f3be"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2027.1.50/sr-2027.1.50-x86_64-apple-darwin.tar.gz"
    sha256 "bcddf62a8b459c6764f7ad2f24f549bc3e0061dcce2218681ca8463b5d784c12"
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
