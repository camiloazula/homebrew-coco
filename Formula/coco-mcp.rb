class CocoMcp < Formula
  desc "Inspect and debug MCP servers in depth, from the command-line or a native window"
  homepage "https://github.com/camiloazula/coco-mcp"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  # New versions are the GitHub releases of the main repository; each one
  # carries the archives below, built by its release workflow from the tag.
  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/camiloazula/coco-mcp/releases/download/v0.8.0/coco-mcp-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "4cee42f1e75638b43f6fbc886b3ddefaa040d611d7793ac5502678f975f80167"
    end
    on_intel do
      url "https://github.com/camiloazula/coco-mcp/releases/download/v0.8.0/coco-mcp-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "716497cf5512def4c34a2e408714e463782f056e8b8f5ddb4b33c9420b1e34f5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/camiloazula/coco-mcp/releases/download/v0.8.0/coco-mcp-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9fb88f2c3d2c14aecb422b43e8376ea93b0183e87066cc6bc7cd9d3bfb704aa3"
    end

    # Shared libraries the window links at run time.
    depends_on "fontconfig"
    depends_on "freetype"
    depends_on "libxkbcommon"
    depends_on "vulkan-loader"
    depends_on "wayland"
  end

  # The one binary carries both modes, `coco-mcp --cli` and
  # `coco-mcp --desktop`; the archive holds it next to the licences.
  def install
    bin.install "coco-mcp"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coco-mcp --version")
    assert_match "snapshot", shell_output("#{bin}/coco-mcp --cli --help")
  end
end
