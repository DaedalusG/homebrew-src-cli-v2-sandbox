# typed: false
# frozen_string_literal: true

# Written by the src CLI release pipeline in the Sourcegraph monorepo
# (cmd/src/release). Do not edit.
class SrcCli < Formula
  desc "Sourcegraph CLI"
  homepage "https://sourcegraph.com/docs/cli"
  # Homebrew cannot read an image tag version from the URLs.
  version "414400_2026-12-03_8.2-3cb05022aeb8"

  on_macos do
    on_arm do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414400_2026-12-03_8.2-3cb05022aeb8/src_darwin_arm64"
      sha256 "cc1f3cdc1d2032c0436f5b84779c0fe170b11724cc6c55c5164292a9b15b1306"
    end
    on_intel do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414400_2026-12-03_8.2-3cb05022aeb8/src_darwin_amd64"
      sha256 "7fb4cda80e91826112587cfd609d994d33e5a21a595e7ad9453afd37d43b5c3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414400_2026-12-03_8.2-3cb05022aeb8/src_linux_arm64"
      sha256 "4c149d96efdb22b919af669fad1b3fd468db085a8c480761f0b4059da407b268"
    end
    on_intel do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414400_2026-12-03_8.2-3cb05022aeb8/src_linux_amd64"
      sha256 "e9b3df961104c039a3e63d773319ea45ee3d52220804dd107eea3cc41de95378"
    end
  end

  def install
    # Each platform downloads one binary, named src_<os>_<arch>.
    bin.install Dir["src_*"].first => "src"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/src version")
  end
end
