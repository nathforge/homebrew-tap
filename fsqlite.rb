# typed: false
# frozen_string_literal: true

# This file is generated automatically. DO NOT EDIT.
class Fsqlite < Formula
  desc "Mount a SQLite database as a read-only filesystem"
  homepage "https://github.com/nathforge/fsqlite"
  version "0.1.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nathforge/fsqlite/releases/download/v0.1.5/fsqlite_darwin_arm64.tar.gz"
      sha256 "875c3197a50860831ecff423f8669a917848df72c49ef56b2ebc4541e7d8d71a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nathforge/fsqlite/releases/download/v0.1.5/fsqlite_darwin_amd64.tar.gz"
      sha256 "35ec74853a5ab40474db77754db346668e610f2f9644716ed5c17e26605fedf0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nathforge/fsqlite/releases/download/v0.1.5/fsqlite_linux_arm64.tar.gz"
      sha256 "89171c7cb7a97caf06ca19f297f2384d191a358fae619ef9e11573f53c4d5059"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nathforge/fsqlite/releases/download/v0.1.5/fsqlite_linux_amd64.tar.gz"
      sha256 "078f6de7cacb82f57f6704fd9a3fd37b020f111c8bece6258e9945ad93a5485e"
    end
  end

  def install
    bin.install "fsqlite"
  end

  def caveats
    <<~EOS
      fsqlite needs a FUSE implementation:
        macOS: brew install --cask macfuse
        Linux: install fuse3 from your package manager
    EOS
  end
end
