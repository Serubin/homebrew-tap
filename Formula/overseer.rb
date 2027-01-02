# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2027.1.51"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2027.1.51/sr-2027.1.51-aarch64-apple-darwin.tar.gz"
    sha256 "194c3fd88d80373b39d2ae2dd4bb8be1ab12192db3ed8df9f91279675e0ab522"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2027.1.51/sr-2027.1.51-x86_64-apple-darwin.tar.gz"
    sha256 "9a78d2afb247eeba38a3c5192c63e3d0a65f2738516146b605c420458421a450"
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
