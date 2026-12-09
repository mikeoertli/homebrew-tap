class Krm < Formula
  desc "Monitor Kubernetes resource usage in the terminal"
  homepage "https://github.com/mikeoertli/kube-resource-monitor"
  url "https://github.com/mikeoertli/kube-resource-monitor/archive/610958b8e7f322abca9d4cbe45ad9e196bda4d34.tar.gz"
  version "1.6.0"
  sha256 "f5b17b9687e35a23a33bd5b7f4db351afdf542ed622e40b49a5e1508c2bbbf96"
  license "MIT"
  head "https://github.com/mikeoertli/kube-resource-monitor.git", branch: "main"

  depends_on "go" => :build

  def install
    module_name = File.read("go.mod")[/^module\s+(\S+)/, 1]
    ldflags = %W[
      -s -w
      -X #{module_name}/internal/buildinfo.version=v#{version}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/krm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/krm version --short")
    assert_match "Usage:", shell_output("#{bin}/krm --help")
  end
end
