class Critty < Formula
  desc "Terminal UI for reviewing code and documents with coding agents"
  homepage "https://github.com/crittylabs/critty"
  url "https://github.com/crittylabs/critty/archive/refs/tags/v4.1.0.tar.gz"
  sha256 "67dcbbd32bd80989bb6ba11261ab3b981e9efd072b88b565e53b11eba9711959"
  license "MIT"
  head "https://github.com/crittylabs/critty.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/crittylabs/critty/v4/internal/cli.version=v#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/critty"
    generate_completions_from_executable(bin/"critty", shell_parameter_format: :cobra)
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/critty --version")
    result = JSON.parse(shell_output("#{bin}/critty tmp create"))
    directory = Pathname(result.fetch("directory"))
    assert_predicate directory, :directory?
    assert_equal testpath/".critty/tmp", directory.parent
  end
end
