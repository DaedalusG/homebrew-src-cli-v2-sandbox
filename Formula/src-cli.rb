# typed: false
# frozen_string_literal: true

# Written by the src CLI release pipeline in the Sourcegraph monorepo
# (cmd/src/release). Do not edit.
class SrcCli < Formula
  desc "Sourcegraph CLI"
  homepage "https://sourcegraph.com/docs/cli"
  # Homebrew cannot read an image tag version from the URLs.
  version "414500_2026-12-04_8.2-44351c885aca"

  on_macos do
    on_arm do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414500_2026-12-04_8.2-44351c885aca/src_darwin_arm64"
      sha256 "dbc7b6909c1b1894488287078a427b2c9bb5b622552da0d89f59d4675fc91f17"
    end
    on_intel do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414500_2026-12-04_8.2-44351c885aca/src_darwin_amd64"
      sha256 "f8a02548b41a9a9038bae5242c8c6e5beac7c81448b3eb7bbf6a5e8082695512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414500_2026-12-04_8.2-44351c885aca/src_linux_arm64"
      sha256 "a0353e7b9850f754a7b9b902219185f5bc489115ad6677c6158566008a8d1094"
    end
    on_intel do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414500_2026-12-04_8.2-44351c885aca/src_linux_amd64"
      sha256 "524177052c7129b4297eb7cd7803c4c0e9aa5d390d91a2e54ed9c9373bf6ff53"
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
