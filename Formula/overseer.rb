# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.33"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.33/sr-2026.12.33-aarch64-apple-darwin.tar.gz"
    sha256 "5d6493519ea6acd97d3bb3df199817cec65af5f6a53eda4280054880241e8cdf"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.33/sr-2026.12.33-x86_64-apple-darwin.tar.gz"
    sha256 "fd0bed14bd882a6145229b29461af1b4b8f80e932ce121b0ea34028f4aebdd08"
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
