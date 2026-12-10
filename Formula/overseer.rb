# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.5"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.5/sr-2026.12.5-aarch64-apple-darwin.tar.gz"
    sha256 "de1615628cc4536b3a98fceb2b3bb301767ec0e84006f2e604adb82635c676f8"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.5/sr-2026.12.5-x86_64-apple-darwin.tar.gz"
    sha256 "b46fcbfb1acc813d1282a3397487eefa7a9fb39ec39cb31ec8c8fb1261f8c995"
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
