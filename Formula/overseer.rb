# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.45"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.45/sr-2026.12.45-aarch64-apple-darwin.tar.gz"
    sha256 "2f436f528e094f2d295c688c867ce1030ea822a04a655f37782931711ac5fe29"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.45/sr-2026.12.45-x86_64-apple-darwin.tar.gz"
    sha256 "044ee8fcdf98e56a78a62ded03e951c230121deaeafa17f27e19ad0f83cbeca7"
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
