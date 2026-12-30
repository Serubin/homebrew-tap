# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.42"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.42/sr-2026.12.42-aarch64-apple-darwin.tar.gz"
    sha256 "f5e6eba16969a6a430f9c95916fd368121cadb077e301e7f58d5aee4a7e9435d"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.42/sr-2026.12.42-x86_64-apple-darwin.tar.gz"
    sha256 "86d500fd2cb46208921f416eee1248dd8ef5e6a7933bb5ad3fb627480100c84a"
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
