# typed: false
# frozen_string_literal: true

# Written by the src CLI release pipeline in the Sourcegraph monorepo
# (cmd/src/release). Do not edit.
class SrcCli < Formula
  desc "Sourcegraph CLI"
  homepage "https://sourcegraph.com/docs/cli"
  # Homebrew cannot read an image tag version from the URLs.
  version "414600_2026-12-04_8.2-44351c885aca"

  on_macos do
    on_arm do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414600_2026-12-04_8.2-44351c885aca/src_darwin_arm64"
      sha256 "7a92c9735b852c87feb57e2e525a02d1eb1f883544c1310b46d820bc9b4873e6"
    end
    on_intel do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414600_2026-12-04_8.2-44351c885aca/src_darwin_amd64"
      sha256 "a023fb681082f3f22df029ddbb555137a20590b053319121ac39c18bb1d32ddf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414600_2026-12-04_8.2-44351c885aca/src_linux_arm64"
      sha256 "a2924d87dc078fae21f9c210bddac715d227170f7d74b7ac7a2d4c13c244e411"
    end
    on_intel do
      url "https://github.com/DaedalusG/src-cli-v2-sandbox/releases/download/414600_2026-12-04_8.2-44351c885aca/src_linux_amd64"
      sha256 "d35ec9ac89c8fbdd790a0741face621260f0278091a36d50b531fb5a417dc47d"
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
