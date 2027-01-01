# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2027.1.49"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2027.1.49/sr-2027.1.49-aarch64-apple-darwin.tar.gz"
    sha256 "b4343918b1040b36b4b18a082622bd70cc6310b86f86dd1d83178a5b738ed37b"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2027.1.49/sr-2027.1.49-x86_64-apple-darwin.tar.gz"
    sha256 "16062f498e391af84b6e045113b851d1b6811da4ef39b9b65c98e76324f4bf8f"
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
