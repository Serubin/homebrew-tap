# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.46"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.46/sr-2026.12.46-aarch64-apple-darwin.tar.gz"
    sha256 "df45b8ab7e93647610746c89197a3a84fc17b172222981c3fcceb61b2540e370"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.46/sr-2026.12.46-x86_64-apple-darwin.tar.gz"
    sha256 "ddc678037001d6d7f3c7bab5d72c8666d75c6ca19a907b1844688b81de1616e8"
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
