# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.32"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.32/sr-2026.12.32-aarch64-apple-darwin.tar.gz"
    sha256 "22939d985a732894141420c66922b0c888bfc14083bd1a53572471833bc4d150"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.32/sr-2026.12.32-x86_64-apple-darwin.tar.gz"
    sha256 "8db6aded0105e3e9449f6480c37b3cbde450ab214a8f4382f7bac6d11b58ba83"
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
