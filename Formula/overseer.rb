# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.41"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.41/sr-2026.12.41-aarch64-apple-darwin.tar.gz"
    sha256 "c4e9a520c885a46469049755fd7318b7c363c92ba6963b7dc6430ebcdccd5624"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.41/sr-2026.12.41-x86_64-apple-darwin.tar.gz"
    sha256 "3b0b4143357a746a64e89ab630c1d4b82485c7ffa594d20f93f2d8ebf0a9bf91"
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
