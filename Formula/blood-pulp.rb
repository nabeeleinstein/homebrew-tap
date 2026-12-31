class BloodPulp < Formula
  desc "Glass tomato focus timer for Mac written in Blood"
  homepage "https://github.com/nabeeleinstein/pulp"
  url "https://github.com/nabeeleinstein/pulp/releases/download/v1.3.4/Pulp-1.3.4.tar.gz"
  sha256 "8b5ea00fcd285453a58cb147d4811cfb3c838ccfd1257b9fe457ff1b89bafe85"

  depends_on "anomalyco/tap/blood" => :build
  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    ENV["XDG_CACHE_HOME"] = ENV.fetch("TMPDIR")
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
