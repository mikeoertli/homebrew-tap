class ShellCharmProgress < Formula
  desc "Display terminal progress from shell scripts"
  homepage "https://github.com/mikeoertli/shell-charm-progress"
  url "https://github.com/mikeoertli/shell-charm-progress/archive/9bb0bb2dc2242c4436f60fe5d2e490683e6b5b36.tar.gz"
  version "1.2.0"
  sha256 "5ae083d0d27ee2b67bb9d9e2a5fe55dc9db9ad6928b374339b1df23297dcad21"
  head "https://github.com/mikeoertli/shell-charm-progress.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
  end

  def caveats
    <<~EOS
      Load the shell helper in scripts that use the progress functions:
        eval "$(shell-charm-progress init)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shell-charm-progress --version") unless build.head?
    assert_match "progress", shell_output("#{bin}/shell-charm-progress init")
  end
end
