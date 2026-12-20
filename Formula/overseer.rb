# typed: false
# frozen_string_literal: true

class Overseer < Formula
  desc "Coordinate Claude workers on top of Orca"
  homepage "https://github.com/Serubin/overseer"
  version "2026.12.22"
  license "GPL-3.0-or-later"

  on_arm do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.22/sr-2026.12.22-aarch64-apple-darwin.tar.gz"
    sha256 "e4b444e11b862db3340c94a202a0ca10febbe9c55ba27c1ad1f85fba1712e63d"
  end
  on_intel do
    url "https://github.com/Serubin/overseer/releases/download/v2026.12.22/sr-2026.12.22-x86_64-apple-darwin.tar.gz"
    sha256 "ca8fa076333be9aebb9c5e26d5b0537d9ce2d2989a25290a345c86031076ce16"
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
