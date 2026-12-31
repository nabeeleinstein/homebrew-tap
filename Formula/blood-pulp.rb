class BloodPulp < Formula
  desc "Glass tomato focus timer for Mac written in Blood"
  homepage "https://github.com/nabeeleinstein/pulp"
  url "https://github.com/nabeeleinstein/pulp/archive/refs/tags/v1.3.4.tar.gz"
  sha256 "3ac729bd28bd147de2ee082fb8d4d94c5e37fa4cf70fc6bcb60ebf58e5468193"

  depends_on "anomalyco/tap/blood" => :build
  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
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
