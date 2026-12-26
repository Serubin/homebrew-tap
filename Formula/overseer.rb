# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.34"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.34/sr-2026.12.34-aarch64-apple-darwin.tar.gz"
    sha256 "c7ee5699481a79e926086b4a6911a72144b566df72c56bc92b17881214cfcb42"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.34/sr-2026.12.34-x86_64-apple-darwin.tar.gz"
    sha256 "2b20a4532c6e1055ee08b259ca0ab20d5e244747e1131c0ab281e731444c7256"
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
