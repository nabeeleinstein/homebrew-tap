class BloodPulp < Formula
  desc "Glass tomato focus timer for Mac written in Blood"
  homepage "https://github.com/nabeeleinstein/pulp"
  url "https://github.com/nabeeleinstein/pulp/archive/refs/tags/v1.3.4.tar.gz"
  sha256 "3ac729bd28bd147de2ee082fb8d4d94c5e37fa4cf70fc6bcb60ebf58e5468193"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  resource "blood" do
    url "https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-macos-arm64.tar.gz"
    sha256 "67037f4b13d6e8eacfd9f320dac2a02f9f6fe393263bed06d02ba281db2d9ee1"
  end

  def install
    ENV["XDG_CACHE_HOME"] = buildpath.parent/"pulp-cache-#{Process.pid}"
    compiler = buildpath/".toolchain"
    resource("blood").stage do
      compiler.install Dir["*"]
    end
    ENV.prepend_path "PATH", compiler
    system compiler/"blood", "--version"
    system "./build.sh"
    prefix.install "Pulp.app"
    (bin/"pulp").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{prefix}/Pulp.app" "$@"
    SH
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"Pulp.app"
    assert_path_exists prefix/"Pulp.app/Contents/Resources/Brown.m4a"
    assert_path_exists prefix/"Pulp.app/Contents/MacOS/Pulp"
  end
end
