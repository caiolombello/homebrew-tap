class Bornage < Formula
  desc "Read-only AWS inventory for people and terminal agents"
  homepage "https://caiolombello.github.io/bornage/"
  url "https://github.com/caiolombello/bornage/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "b7b5bb34b3537364aea016902a5ffdc7b692db38bee38059a4274fdb23b4315a"
  license "Apache-2.0"
  head "https://github.com/caiolombello/bornage.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    ldflags = "-X github.com/caiolombello/bornage/internal/cli.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/bornage"
    generate_completions_from_executable(bin/"bornage", "completion")
    pkgshare.install "config.example.json", "skills"
  end

  def caveats
    <<~EOS
      bornage reads AWS through the AWS CLI v2, or through Steampipe for SQL.
      Neither is installed with it. For the AWS CLI:
        brew install awscli
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bornage --version")
    policy = JSON.parse(shell_output("#{bin}/bornage policy"))
    actions = policy["Statement"].flat_map { |s| s["Action"] }
    assert_includes actions, "ec2:DescribeInstances"
  end
end
